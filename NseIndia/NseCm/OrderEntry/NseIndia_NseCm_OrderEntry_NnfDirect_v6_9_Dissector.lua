-----------------------------------------------------------------------
-- NseIndia NseCm OrderEntry NnfDirect v6.9 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 6.9
--   Publication: Friday, December 4, 2026
--   Model: NseIndia.NseCm.OrderEntry.NnfDirect.v6.9
--   Specification: TP_CM_Trimmed_NNF_PROTOCOL_6.9_20261204154806.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- NseIndia NseCm OrderEntry NnfDirect 6.9 Protocol
local omi_nseindia_nsecm_orderentry_nnfdirect_v6_9 = Proto("Omi.NseIndia.NseCm.OrderEntry.NnfDirect.v6.9", "NseIndia NseCm OrderEntry NnfDirect 6.9")

-- Protocol table
local nseindia_nsecm_orderentry_nnfdirect_v6_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCm OrderEntry NnfDirect 6.9 Fields
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.account_num = ProtoField.new("Account Num", "nseindia.nsecm.orderentry.nnfdirect.v6.9.accountnum", ftypes.STRING, nil, nil, nil, "This field contains the Account Number or Client code")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.account_number = ProtoField.new("Account Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.accountnumber", ftypes.STRING, nil, nil, nil, "If the order is entered on behalf of a trader, the trader account number should be specified in this field")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.action_code = ProtoField.new("Action Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.actioncode", ftypes.STRING, nil, nil, nil, "This field contains the action code to indicate the action taken")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_time_utc = ProtoField.new("Activity Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the time when the activity took place")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_time = ProtoField.new("Activity Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the time when the activity took place")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_type = ProtoField.new("Activity Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.activitytype", ftypes.STRING, nil, nil, nil, "This field contains the activity type")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.addtnl_order_flags_reserved = ProtoField.new("Addtnl Order Flags Reserved", "nseindia.nsecm.orderentry.nnfdirect.v6.9.addtnlorderflagsreserved", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.agm = ProtoField.new("Agm", "nseindia.nsecm.orderentry.nnfdirect.v6.9.agm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Annual general meeting")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.algo_id = ProtoField.new("Algo Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.algoid", ftypes.INT32, nil, nil, nil, "For Algo order this field shall contain the Algo ID issued by the exchange")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.alpha_char = ProtoField.new("Alpha Char", "nseindia.nsecm.orderentry.nnfdirect.v6.9.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.aon = ProtoField.new("Aon", "nseindia.nsecm.orderentry.nnfdirect.v6.9.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "All or none order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ato = ProtoField.new("Ato", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the open order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auctioin_price = ProtoField.new("Auctioin Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctioinprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction matched, in paise, which the document spells AuctioinPrice")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction = ProtoField.new("Auction", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auction", ftypes.INT16, nil, nil, nil, "Market ATO output, set if Market order, value of order price returned is ‘0’")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_market = ProtoField.new("Auction Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Broker is eligible to trade in the auction market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_market_status = ProtoField.new("Auction Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Auction Market status available at TWS")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_no = ProtoField.new("Auction No", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionno", ftypes.INT16, nil, nil, nil, "This field should contain the auction number")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_number = ProtoField.new("Auction Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionnumber", ftypes.INT16, nil, nil, nil, "Auction number is available when initiation of auction is broadcast (Auction Status Change Broadcast)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_quantity = ProtoField.new("Auction Quantity", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionquantity", ftypes.INT32, nil, nil, nil, "Quantity the auction matched")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_status = ProtoField.new("Auction Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctionstatus", ftypes.INT16, nil, nil, nil, "Status of the auction")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.best_buy_price = ProtoField.new("Best Buy Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bestbuyprice", ftypes.DOUBLE, nil, nil, nil, "Best buy price in the auction, in paise")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.best_sell_price = ProtoField.new("Best Sell Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bestsellprice", ftypes.DOUBLE, nil, nil, nil, "Best sell price in the auction, in paise")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nsecm.orderentry.nnfdirect.v6.9.boardlotquantity", ftypes.INT32, nil, nil, nil, "This field contains the board lot quantity")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.bonus = ProtoField.new("Bonus", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bonus", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date when the record books in the company for shareholder names ends")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date when the record books in the company for shareholder names ends")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date when the record books in the company for shareholder names starts")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date when the record books in the company for shareholder names starts")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_type = ProtoField.new("Book Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.booktype", ftypes.INT16, nil, nil, nil, "This field should contain the type of order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.books_merged = ProtoField.new("Books Merged", "nseindia.nsecm.orderentry.nnfdirect.v6.9.booksmerged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Books of the security are merged")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_id = ProtoField.new("Box Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.boxid", ftypes.INT16, nil, nil, nil, "Exchange provided Box ID to be used for this connection 165 SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166 Exchange provided Box ID used for this connection Exchange provided Box ID used for this connection 170")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch = ProtoField.new("Branch", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branch", ftypes.INT16, nil, nil, nil, "This field should contain the branch number for which limit to be set This field should contain the branch number of user for which limit to be set 7")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_buy_value_limit = ProtoField.new("Branch Buy Value Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Buy value limit set for the branch")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_id = ProtoField.new("Branch Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchid", ftypes.INT16, nil, nil, nil, "This field should contain the Branch ID to which the broker belongs")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_limit = ProtoField.new("Branch Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchlimit", ftypes.STRING, nil, nil, nil, "BRANCH_LIMIT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_sell_value_limit = ProtoField.new("Branch Sell Value Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchsellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Sell value limit set for the branch")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_per_market = ProtoField.new("Broker Eligibility Per Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokereligibilitypermarket", ftypes.STRING, nil, nil, nil, "Flags packed into 2 bytes")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_reserved_lower = ProtoField.new("Broker Eligibility Reserved Lower", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokereligibilityreservedlower", ftypes.UINT16, nil, base.DEC, 0x0300, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_reserved_upper = ProtoField.new("Broker Eligibility Reserved Upper", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokereligibilityreservedupper", ftypes.UINT16, nil, base.DEC, 0x00FE, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_id = ProtoField.new("Broker Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokerid", ftypes.STRING, nil, nil, nil, "This field should contain the trading member ID")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_name = ProtoField.new("Broker Name", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokername", ftypes.STRING, nil, nil, nil, "This field should be set to blank This field contains the broker’s name (trading member name)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_name_char_25 = ProtoField.new("Broker Name Char 25", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokernamechar25", ftypes.STRING, nil, nil, nil, "Name of the broker, set to blanks")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_status = ProtoField.new("Broker Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.brokerstatus", ftypes.STRING, nil, nil, nil, "This field should be set to blank")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_account_number = ProtoField.new("Buy Account Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.buyaccountnumber", ftypes.STRING, nil, nil, nil, "This field should contain the Account Number of the trade on Buy side")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_broker_id = ProtoField.new("Buy Broker Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.buybrokerid", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_pan = ProtoField.new("Buy Pan", "nseindia.nsecm.orderentry.nnfdirect.v6.9.buypan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_sell = ProtoField.new("Buy Sell", "nseindia.nsecm.orderentry.nnfdirect.v6.9.buysell", ftypes.INT16, nil, nil, nil, "This field should specify whether the order is a buy or sell")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1 = ProtoField.new("Call Auction 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction1", ftypes.INT16, nil, nil, nil, "11 Call auction1 market 219")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_flag = ProtoField.new("Call Auction 1 Flag", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction1flag", ftypes.INT16, nil, nil, nil, "Call Auction1 Flag")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_market = ProtoField.new("Call Auction 1 Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction1market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Broker is eligible to trade in the first call auction market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_market_status = ProtoField.new("Call Auction 1 Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction1marketstatus", ftypes.INT16, nil, nil, nil, "Call Auction1 Market Status")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2 = ProtoField.new("Call Auction 2", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction2", ftypes.INT16, nil, nil, nil, "12 Call auction2 market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2_market = ProtoField.new("Call Auction 2 Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction2market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Broker is eligible to trade in the second call auction market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2_market_status = ProtoField.new("Call Auction 2 Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.callauction2marketstatus", ftypes.INT16, nil, nil, nil, "Call Auction2 Market Status")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.checksum = ProtoField.new("Checksum", "nseindia.nsecm.orderentry.nnfdirect.v6.9.checksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the plain message data, or the Gcm authentication tag under the new encryption")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_full_message = ProtoField.new("Client Full Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientfullmessage", ftypes.STRING, nil, nil, nil, "A message the firm sends with a Message Header of its own, as every interactive message has")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_registration_packet = ProtoField.new("Client Registration Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Request, the firm's first packet on the connection, never encrypted")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_session_packet = ProtoField.new("Client Session Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientsessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the firm sends after its registration")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.closing_price = ProtoField.new("Closing Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.closingprice", ftypes.DOUBLE, nil, nil, nil, "Closing price of a security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.colo_user_bit = ProtoField.new("Colo User Bit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.colouserbit", ftypes.STRING, nil, nil, nil, "This field should contain user’s COL status to be set")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.competitor_period = ProtoField.new("Competitor Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.competitorperiod", ftypes.INT16, nil, nil, nil, "This field contains the default competitor period for auction")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.corporate_action_indicator = ProtoField.new("Corporate Action Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.corporateactionindicator", ftypes.STRING, nil, nil, nil, "Corporate Action")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nsecm.orderentry.nnfdirect.v6.9.creditrating", ftypes.STRING, nil, nil, nil, "This field contains daily price range of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_additional_key = ProtoField.new("Cryptographic Additional Key", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cryptographicadditionalkey", ftypes.STRING, nil, nil, nil, "Additional key the new encryption authenticates with")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_iv = ProtoField.new("Cryptographic Iv", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cryptographiciv", ftypes.STRING, nil, nil, nil, "Initialisation vector for encryption and decryption with the gateway")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_key = ProtoField.new("Cryptographic Key", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cryptographickey", ftypes.STRING, nil, nil, nil, "Cryptographic key for both the encryption and decryption of all messages between member application and allocated Gateway Server")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_tail = ProtoField.new("Cryptographic Tail", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cryptographictail", ftypes.STRING, nil, nil, nil, "Initialisation vectors, layout selected by Message Length")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.d_qto_cas = ProtoField.new("D Qto Cas", "nseindia.nsecm.orderentry.nnfdirect.v6.9.dqtocas", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "If set to 1, represents outstanding DQ order to be carried forward to CAS as fully disclosed limit orders during transition period")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.data_payload = ProtoField.new("Data Payload", "nseindia.nsecm.orderentry.nnfdirect.v6.9.datapayload", ftypes.BYTES, nil, nil, nil, "Record body, opaque until the master change structures are transcribed")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.day = ProtoField.new("Day", "nseindia.nsecm.orderentry.nnfdirect.v6.9.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Day order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.default_settlement_period = ProtoField.new("Default Settlement Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.defaultsettlementperiod", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nsecm.orderentry.nnfdirect.v6.9.deleteflag", ftypes.STRING, nil, nil, nil, "This field contains the status of the security, that is, whether the security is deleted or not")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_quantity_percent_allowed = ProtoField.new("Disclosed Quantity Percent Allowed", "nseindia.nsecm.orderentry.nnfdirect.v6.9.disclosedquantitypercentallowed", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_vol = ProtoField.new("Disclosed Vol", "nseindia.nsecm.orderentry.nnfdirect.v6.9.disclosedvol", ftypes.INT32, nil, nil, nil, "This field should specify the quantity that has to be disclosed to the market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_vol_remaining = ProtoField.new("Disclosed Vol Remaining", "nseindia.nsecm.orderentry.nnfdirect.v6.9.disclosedvolremaining", ftypes.INT32, nil, nil, nil, "This field contains the disclosed volume remaining from the original disclosed volume after trade(s)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.dividend = ProtoField.new("Dividend", "nseindia.nsecm.orderentry.nnfdirect.v6.9.dividend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.dynamic_cryptographic_iv = ProtoField.new("Dynamic Cryptographic Iv", "nseindia.nsecm.orderentry.nnfdirect.v6.9.dynamiccryptographiciv", ftypes.INT64, nil, nil, nil, "Dynamic half of the initialisation vector used by the new encryption")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.egm = ProtoField.new("Egm", "nseindia.nsecm.orderentry.nnfdirect.v6.9.egm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Extraordinary general meeting")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligibility = ProtoField.new("Eligibility", "nseindia.nsecm.orderentry.nnfdirect.v6.9.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is eligible to trade in this market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligibility_reserved = ProtoField.new("Eligibility Reserved", "nseindia.nsecm.orderentry.nnfdirect.v6.9.eligibilityreserved", ftypes.UINT8, nil, base.DEC, 0x1F, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligiblity_indicator = ProtoField.new("Eligiblity Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.eligiblityindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligiblity_indicators = ProtoField.new("Eligiblity Indicators", "nseindia.nsecm.orderentry.nnfdirect.v6.9.eligiblityindicators", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.end_time_utc = ProtoField.new("End Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.endtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the time the markets last closed and is sent as the number of seconds since midnight of January 1, 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.end_time = ProtoField.new("End Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.endtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the time the markets last closed and is sent as the number of seconds since midnight of January 1, 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field should be set to zero while sending the order entry request")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.entry_date_time = ProtoField.new("Entry Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field should be set to zero while sending the order entry request")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_code = ProtoField.new("Error Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.errorcode", ftypes.INT16, nil, nil, nil, "Type of error, zero while sending to the host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_message = ProtoField.new("Error Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.errormessage", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.exec_time_stamp_utc = ProtoField.new("Exec Time Stamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.exectimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field is used to store the time of writing to the order book")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.exec_time_stamp = ProtoField.new("Exec Time Stamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.exectimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field is used to store the time of writing to the order book")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.existing_encryption_tail = ProtoField.new("Existing Encryption Tail", "nseindia.nsecm.orderentry.nnfdirect.v6.9.existingencryptiontail", ftypes.STRING, nil, nil, nil, "Initialisation vector used by the existing encryption")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the last date of trading before any corporate action")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the last date of trading before any corporate action")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of expulsion")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of expulsion")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.face_value = ProtoField.new("Face Value", "nseindia.nsecm.orderentry.nnfdirect.v6.9.facevalue", ftypes.INT32, nil, nil, nil, "This field contains face value of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fifty_two_week_high = ProtoField.new("Fifty Two Week High", "nseindia.nsecm.orderentry.nnfdirect.v6.9.fiftytwoweekhigh", ftypes.DOUBLE, nil, nil, nil, "Highest trade price in the immediately previous 52 weeks")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fifty_two_week_low = ProtoField.new("Fifty Two Week Low", "nseindia.nsecm.orderentry.nnfdirect.v6.9.fiftytwoweeklow", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price in the immediately previous 52 weeks")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_number = ProtoField.new("Fill Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.fillnumber", ftypes.INT32, nil, nil, nil, "This field should contain the trade number of the trade to be modified")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.fillprice", ftypes.DOUBLE, nil, nil, nil, "This field should contain the price at which the trade took place")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_qty = ProtoField.new("Fill Qty", "nseindia.nsecm.orderentry.nnfdirect.v6.9.fillqty", ftypes.INT32, nil, nil, nil, "This field contains the traded volume")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.filler = ProtoField.new("Filler", "nseindia.nsecm.orderentry.nnfdirect.v6.9.filler", ftypes.BYTES)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.filler_9 = ProtoField.new("Filler 9", "nseindia.nsecm.orderentry.nnfdirect.v6.9.filler9", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.freeze_percent = ProtoField.new("Freeze Percent", "nseindia.nsecm.orderentry.nnfdirect.v6.9.freezepercent", ftypes.DOUBLE, nil, nil, nil, "This field contains the volume freeze percent w.r.t")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.frozen = ProtoField.new("Frozen", "nseindia.nsecm.orderentry.nnfdirect.v6.9.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has resulted in a freeze awaiting approval")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_date_seconds_utc = ProtoField.new("GoodTillDate", "nseindia.nsecm.orderentry.nnfdirect.v6.9.goodtilldateseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_date_seconds = ProtoField.new("GoodTillDate", "nseindia.nsecm.orderentry.nnfdirect.v6.9.goodtilldateseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_days = ProtoField.new("GoodTillDate", "nseindia.nsecm.orderentry.nnfdirect.v6.9.goodtilldays", ftypes.INT32, nil, nil, nil, "Good till date as a number of days, from two to the maximum days for GTC orders; zero when the order is not good till date")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gtc = ProtoField.new("Gtc", "nseindia.nsecm.orderentry.nnfdirect.v6.9.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Good till cancelled order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.header_timestamp = ProtoField.new("Header Timestamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.headertimestamp", ftypes.INT64, nil, nil, nil, "Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the transaction codes listed in the appendix")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.high_price = ProtoField.new("High Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest trade price")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ind_name = ProtoField.new("Ind Name", "nseindia.nsecm.orderentry.nnfdirect.v6.9.indname", ftypes.STRING, nil, nil, nil, "Name of the index being broadcast")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.initiator_type = ProtoField.new("Initiator Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.initiatortype", ftypes.INT16, nil, nil, nil, "Whether the auction was initiated by control or by a trader")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_alpha_char = ProtoField.new("Inner Alpha Char", "nseindia.nsecm.orderentry.nnfdirect.v6.9.inneralphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the record carries one")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_error_code = ProtoField.new("Inner Error Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innererrorcode", ftypes.INT16, nil, nil, nil, "Type of error")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_header = ProtoField.new("Inner Header", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innerheader", ftypes.STRING, nil, nil, nil, "Forty byte header prefacing each downloaded record")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_log_time_utc = ProtoField.new("Inner Log Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innerlogtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was logged")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_log_time = ProtoField.new("Inner Log Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innerlogtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was logged")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_message_length = ProtoField.new("Inner Message Length", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innermessagelength", ftypes.INT16, nil, nil, nil, "Length of the record including this header")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_1_utc = ProtoField.new("Inner Time Stamp 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertimestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrives at the trading system host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_1 = ProtoField.new("Inner Time Stamp 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertimestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrives at the trading system host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_2 = ProtoField.new("Inner Time Stamp 2", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertimestamp2", ftypes.UINT64, nil, nil, nil, "Reserved for the host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_timestamp_utc = ProtoField.new("Inner Timestamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamped at the trading system")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_timestamp = ProtoField.new("Inner Timestamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamped at the trading system")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_trader_id = ProtoField.new("Inner Trader Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertraderid", ftypes.INT32, nil, nil, nil, "User Id")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_transaction_code = ProtoField.new("Inner Transaction Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.innertransactioncode", ftypes.INT16, nil, nil, nil, "Transaction code naming the record carried")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inquirydata = ProtoField.new("Inquirydata", "nseindia.nsecm.orderentry.nnfdirect.v6.9.inquirydata", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.instrument_type = ProtoField.new("Instrument Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.instrumenttype", ftypes.INT16, nil, nil, nil, "This field contains the instrument type of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest = ProtoField.new("Interest", "nseindia.nsecm.orderentry.nnfdirect.v6.9.interest", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the interest payment date of the issue")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the interest payment date of the issue")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ioc = ProtoField.new("Ioc", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Immediate or cancel order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ip_address = ProtoField.new("Ip Address", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ipaddress", ftypes.STRING, nil, nil, nil, "IP address assigned by exchange IP address assigned by exchange")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.isin_number = ProtoField.new("Isin Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.isinnumber", ftypes.STRING, nil, nil, nil, "I S I N Number")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the maturity date")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the maturity date")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of issue of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of issue of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nsecm.orderentry.nnfdirect.v6.9.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "This field contains issue size of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastactivityreference", ftypes.INT64, nil, nil, nil, "This field should be set to zero while sending the order entry request")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_modified_utc = ProtoField.new("Last Modified", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "If the order has been modified, this field contains the time when the order was last modified")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_modified = ProtoField.new("Last Modified", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "If the order has been modified, this field contains the time when the order was last modified")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_utc = ProtoField.new("Last Password Change Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastpasswordchangedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date = ProtoField.new("Last Password Change Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastpasswordchangedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_time_utc = ProtoField.new("Last Password Change Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastpasswordchangedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_time = ProtoField.new("Last Password Change Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastpasswordchangedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_participant_time_utc = ProtoField.new("Last Update Participant Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastupdateparticipanttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_participant_time = ProtoField.new("Last Update Participant Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastupdateparticipanttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_security_time_utc = ProtoField.new("Last Update Security Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastupdatesecuritytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field should contain the time when the security information was last updated")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_security_time = ProtoField.new("Last Update Security Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lastupdatesecuritytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field should contain the time when the security information was last updated")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.listing_date_utc = ProtoField.new("Listing Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of listing")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of listing")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_database_data = ProtoField.new("Local Database Data", "nseindia.nsecm.orderentry.nnfdirect.v6.9.localdatabasedata", ftypes.STRING, nil, nil, nil, "Record body selected by Inner Transaction Code")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the local database update date and time")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the local database update date and time")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was logged, seconds from midnight January 1 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.log_time = ProtoField.new("Log Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was logged, seconds from midnight January 1 1980")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.low_price = ProtoField.new("Low Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index = ProtoField.new("Market Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketindex", ftypes.INT32, nil, nil, nil, "This field contains the current market index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index_body = ProtoField.new("Market Index Body", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketindexbody", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_data = ProtoField.new("Market Statistics Data", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketstatisticsdata", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_type = ProtoField.new("Market Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.markettype", ftypes.INT16, nil, nil, nil, "This field should contain the value to denote the type of market, • ‘1’ for Normal Market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.matched_ind = ProtoField.new("Matched Ind", "nseindia.nsecm.orderentry.nnfdirect.v6.9.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Order has been matched")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.maximum_gtc_days = ProtoField.new("Maximum Gtc Days", "nseindia.nsecm.orderentry.nnfdirect.v6.9.maximumgtcdays", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_length = ProtoField.new("Message Length", "nseindia.nsecm.orderentry.nnfdirect.v6.9.messagelength", ftypes.INT16, nil, nil, nil, "Length of the entire message")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_type = ProtoField.new("Message Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.messagetype", ftypes.STRING, nil, nil, nil, "Selects the header, report data or trailer record")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mf = ProtoField.new("Mf", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Minimum fill order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.min_fill_aon = ProtoField.new("Min Fill Aon", "nseindia.nsecm.orderentry.nnfdirect.v6.9.minfillaon", ftypes.INT32)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.minimum_fill = ProtoField.new("Minimum Fill", "nseindia.nsecm.orderentry.nnfdirect.v6.9.minimumfill", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Security is eligible for minimum fill orders")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt = ProtoField.new("Mkt", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mkt", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index = ProtoField.new("Mkt Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindex", ftypes.STRING, nil, nil, nil, "MKT_INDEX")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_closing = ProtoField.new("Mkt Index Closing", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexclosing", ftypes.INT32, nil, nil, nil, "Today's closing index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_high = ProtoField.new("Mkt Index High", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexhigh", ftypes.INT32, nil, nil, nil, "Today's high index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_low = ProtoField.new("Mkt Index Low", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexlow", ftypes.INT32, nil, nil, nil, "Today's low index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_opening = ProtoField.new("Mkt Index Opening", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexopening", ftypes.INT32, nil, nil, nil, "Today's opening index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_percent = ProtoField.new("Mkt Index Percent", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexpercent", ftypes.INT32, nil, nil, nil, "Percent change today")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_prev_close = ProtoField.new("Mkt Index Prev Close", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexprevclose", ftypes.INT32, nil, nil, nil, "Previous day's closing index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_start = ProtoField.new("Mkt Index Start", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexstart", ftypes.INT32, nil, nil, nil, "Index start value")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_yr_hi = ProtoField.new("Mkt Index Yr Hi", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexyrhi", ftypes.INT32, nil, nil, nil, "52-week high index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_yr_lo = ProtoField.new("Mkt Index Yr Lo", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexyrlo", ftypes.INT32, nil, nil, nil, "52-week low index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_maker_min_qty = ProtoField.new("Mkt Maker Min Qty", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktmakerminqty", ftypes.INT32, nil, nil, nil, "This field contains the Minimum quantity for the security, Used by Market maker user for market maker order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_maker_spread = ProtoField.new("Mkt Maker Spread", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktmakerspread", ftypes.INT32, nil, nil, nil, "This field contains spread value of the security, used by Market maker user to place two-way quotes")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mod_cxl_by = ProtoField.new("Mod Cxl By", "nseindia.nsecm.orderentry.nnfdirect.v6.9.modcxlby", ftypes.STRING, nil, nil, nil, "This field denotes which person has modified or cancelled a particular order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.modified = ProtoField.new("Modified", "nseindia.nsecm.orderentry.nnfdirect.v6.9.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has been modified")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.modified_cancelled_by = ProtoField.new("Modified Cancelled By", "nseindia.nsecm.orderentry.nnfdirect.v6.9.modifiedcancelledby", ftypes.STRING, nil, nil, nil, "Whether the order was modified or cancelled by the trader, the branch manager or the corporate manager")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg = ProtoField.new("Msg", "nseindia.nsecm.orderentry.nnfdirect.v6.9.msg", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg_length = ProtoField.new("Msg Length", "nseindia.nsecm.orderentry.nnfdirect.v6.9.msglength", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg_type = ProtoField.new("Msg Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.msgtype", ftypes.STRING, nil, nil, nil, "Selects the header, index report or trailer record")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.name = ProtoField.new("Name", "nseindia.nsecm.orderentry.nnfdirect.v6.9.name", ftypes.STRING, nil, nil, nil, "This field contains the security name")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_encryption_tail = ProtoField.new("New Encryption Tail", "nseindia.nsecm.orderentry.nnfdirect.v6.9.newencryptiontail", ftypes.STRING, nil, nil, nil, "Initialisation vectors used by the new authenticated encryption")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_password = ProtoField.new("New Password", "nseindia.nsecm.orderentry.nnfdirect.v6.9.newpassword", ftypes.STRING, nil, nil, nil, "This field should contain the new password entered by the user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_volume = ProtoField.new("New Volume", "nseindia.nsecm.orderentry.nnfdirect.v6.9.newvolume", ftypes.INT32, nil, nil, nil, "This field value should be same as that of FillQuantity")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.nnf_field = ProtoField.new("Nnf Field", "nseindia.nsecm.orderentry.nnfdirect.v6.9.nnffield", ftypes.DOUBLE, nil, nil, nil, "This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date from when physical delivery of share certificates starts after book closure")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date from when physical delivery of share certificates starts after book closure")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date from when physical delivery of share certificates is stopped for book closure")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date from when physical delivery of share certificates is stopped for book closure")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_of_index_recs = ProtoField.new("No Of Index Recs", "nseindia.nsecm.orderentry.nnfdirect.v6.9.noofindexrecs", ftypes.INT16, nil, nil, nil, "Number of index records in the packet")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal = ProtoField.new("Normal", "nseindia.nsecm.orderentry.nnfdirect.v6.9.normal", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal_market = ProtoField.new("Normal Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.normalmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Broker is eligible to trade in the normal market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal_market_status = ProtoField.new("Normal Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.normalmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Normal Market status available at TWS")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nsecm.orderentry.nnfdirect.v6.9.numberofrecords", ftypes.INT16, nil, nil, nil, "This field contains the number of markets for which Market Statistics is being sent")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.number_of_records_long_4 = ProtoField.new("Number Of Records Long 4", "nseindia.nsecm.orderentry.nnfdirect.v6.9.numberofrecordslong4", ftypes.INT32, nil, nil, nil, "Number of data packets sent in the bhav copy")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.odd_lot_market_status = ProtoField.new("Odd Lot Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.oddlotmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Odd Lot Market status available at TWS")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oddlot = ProtoField.new("Oddlot", "nseindia.nsecm.orderentry.nnfdirect.v6.9.oddlot", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oddlot_market = ProtoField.new("Oddlot Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.oddlotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Broker is eligible to trade in the odd lot market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oe_remarks = ProtoField.new("Oe Remarks", "nseindia.nsecm.orderentry.nnfdirect.v6.9.oeremarks", ftypes.STRING, nil, nil, nil, "This field may contain any remarks that the dealer can enter about the order in this field")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.on_stop = ProtoField.new("On Stop", "nseindia.nsecm.orderentry.nnfdirect.v6.9.onstop", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.op_broker_id = ProtoField.new("Op Broker Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.opbrokerid", ftypes.STRING, nil, nil, nil, "This field will always be blank")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.op_order_number = ProtoField.new("Op Order Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.opordernumber", ftypes.DOUBLE, nil, nil, nil, "This field will always be blank")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.open_price = ProtoField.new("Open Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.openprice", ftypes.DOUBLE, nil, nil, nil, "Open price of a security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_flags_reserved_one = ProtoField.new("Order Flags Reserved One", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderflagsreservedone", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_flags_reserved_three = ProtoField.new("Order Flags Reserved Three", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderflagsreservedthree", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_number = ProtoField.new("Order Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ordernumber", ftypes.DOUBLE, nil, nil, nil, "This field contains an Order Number assigned to the order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_qty_limit = ProtoField.new("Order Qty Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderqtylimit", ftypes.DOUBLE)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_val_limit = ProtoField.new("Order Val Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ordervallimit", ftypes.DOUBLE, nil, nil, nil, "This field should contain Order Limit to be Set in lakhs Valid values: 0 to 9999999.99 This is to be multiplied by (100000*100) before sending to the trading system host 178")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.original_vol = ProtoField.new("Original Vol", "nseindia.nsecm.orderentry.nnfdirect.v6.9.originalvol", ftypes.INT32, nil, nil, nil, "This field contains the Original traded volume")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.outage_status = ProtoField.new("Outage Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.outagestatus", ftypes.INT16, nil, nil, nil, "Whether the outage is starting or ending")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_length = ProtoField.new("Packet Length", "nseindia.nsecm.orderentry.nnfdirect.v6.9.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the entire packet including this field, capped at 1024 bytes")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Echoed back on responses to order related requests, zero on a non encrypting connection")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.page_indicator = ProtoField.new("Page Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.pageindicator", ftypes.STRING, nil, nil, nil, "This field is to help the user browse through various pages of information")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.pan = ProtoField.new("Pan", "nseindia.nsecm.orderentry.nnfdirect.v6.9.pan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.participant_type = ProtoField.new("Participant Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.participanttype", ftypes.STRING, nil, nil, nil, "Since only exchange can initiate the auction, this field should not be set to ‘I’ for initiator")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.participateinmarketindex", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security participates in the market index")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password = ProtoField.new("Password", "nseindia.nsecm.orderentry.nnfdirect.v6.9.password", ftypes.STRING, nil, nil, nil, "This field should contain the password entered by the user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nsecm.orderentry.nnfdirect.v6.9.permittedtotrade", ftypes.INT16, nil, nil, nil, "This field contains one of the following values: ‘0’ – Listed ‘1’ – Permitted to trade ‘2’ - BSE listed (BSE exclusive security will be available, however trading on the same will be allowed only in case of outage at BSE) • ‘0’ - Listed • ‘1’ - Permitted to trade • ‘2’ – BSE listed (BSE exclusive security will be available, however trading on the same will be allowed only in case of outage at BSE) This field can have any one of the following value: • ‘0’ - Listed 232")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.port = ProtoField.new("Port", "nseindia.nsecm.orderentry.nnfdirect.v6.9.port", ftypes.INT32, nil, nil, nil, "Port Number given by exchange Port Number given by exchange")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.preopen = ProtoField.new("Preopen", "nseindia.nsecm.orderentry.nnfdirect.v6.9.preopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order belongs to the pre open session")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.previous_close_price = ProtoField.new("Previous Close Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Previous day's closing price of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.price = ProtoField.new("Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.price", ftypes.DOUBLE, nil, nil, nil, "This field should contain the price at which the order is placed")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.pro_client = ProtoField.new("Pro Client", "nseindia.nsecm.orderentry.nnfdirect.v6.9.proclient", ftypes.INT16, nil, nil, nil, "This field should contain one of the following values based on the order entering is on behalf of the broker or a trader")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose = ProtoField.new("Purpose", "nseindia.nsecm.orderentry.nnfdirect.v6.9.purpose", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose_indicator = ProtoField.new("Purpose Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.purposeindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose_reserved = ProtoField.new("Purpose Reserved", "nseindia.nsecm.orderentry.nnfdirect.v6.9.purposereserved", ftypes.UINT8, nil, base.DEC, 0x03, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of readmission")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.re_admission_date = ProtoField.new("Re Admission Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of readmission")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reason_code = ProtoField.new("Reason Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reasoncode", ftypes.INT16, nil, nil, nil, "This field contains the reason code for a particular order request rejection or order being frozen")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.record_date_utc = ProtoField.new("Record Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of record changed")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.record_date = ProtoField.new("Record Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of record changed")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reference = ProtoField.new("Reference", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reference", ftypes.INT32, nil, nil, nil, "Echo of the value received in the filler or reference field of the order packet")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.registration_checksum = ProtoField.new("Registration Checksum", "nseindia.nsecm.orderentry.nnfdirect.v6.9.registrationchecksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the registration's message data, which is never encrypted")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.remaining_vol = ProtoField.new("Remaining Vol", "nseindia.nsecm.orderentry.nnfdirect.v6.9.remainingvol", ftypes.INT32, nil, nil, nil, "This field contains the volume remaining after trade(s)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.remark = ProtoField.new("Remark", "nseindia.nsecm.orderentry.nnfdirect.v6.9.remark", ftypes.STRING, nil, nil, nil, "This field contains remarks")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_date_utc = ProtoField.new("Report Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reportdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_date = ProtoField.new("Report Date", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reportdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_header_body = ProtoField.new("Report Header Body", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reportheaderbody", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_statistics_body = ProtoField.new("Report Statistics Body", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reportstatisticsbody", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_trailer_body = ProtoField.new("Report Trailer Body", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reporttrailerbody", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.request_for_open_orders = ProtoField.new("Request For Open Orders", "nseindia.nsecm.orderentry.nnfdirect.v6.9.requestforopenorders", ftypes.STRING, nil, nil, nil, "This field should be set to ‘G’ if GTC and GTD orders are to be downloaded")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.requested_by = ProtoField.new("Requested By", "nseindia.nsecm.orderentry.nnfdirect.v6.9.requestedby", ftypes.INT16, nil, nil, nil, "This field indicates which side (Buy/Sell) of the trade is to be modified/cancelled")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_10 = ProtoField.new("Reserved 10", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_14 = ProtoField.new("Reserved 14", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_16 = ProtoField.new("Reserved 16", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_19 = ProtoField.new("Reserved 19", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved19", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved2", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_200 = ProtoField.new("Reserved 200", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved200", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_24 = ProtoField.new("Reserved 24", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_25 = ProtoField.new("Reserved 25", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved25", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_26 = ProtoField.new("Reserved 26", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved26", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_4 = ProtoField.new("Reserved 4", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_5 = ProtoField.new("Reserved 5", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_50 = ProtoField.new("Reserved 50", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved50", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_51 = ProtoField.new("Reserved 51", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved51", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_52 = ProtoField.new("Reserved 52", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_56 = ProtoField.new("Reserved 56", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved56", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_6 = ProtoField.new("Reserved 6", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved6", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_60 = ProtoField.new("Reserved 60", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved60", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_7 = ProtoField.new("Reserved 7", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_8 = ProtoField.new("Reserved 8", "nseindia.nsecm.orderentry.nnfdirect.v6.9.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.response_order_number = ProtoField.new("Response Order Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.responseordernumber", ftypes.DOUBLE)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.rights = ProtoField.new("Rights", "nseindia.nsecm.orderentry.nnfdirect.v6.9.rights", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sec_info = ProtoField.new("Sec Info", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_default_settlement_period = ProtoField.new("Second Default Settlement Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.seconddefaultsettlementperiod", ftypes.INT16, nil, nil, nil, "Default Settlement Period")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_16 = ProtoField.new("Second Reserved 16", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secondreserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_user_id = ProtoField.new("Second User Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.seconduserid", ftypes.INT32, nil, nil, nil, "Id of the user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secuirity_eligibility_per_market = ProtoField.new("Secuirity Eligibility Per Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secuirityeligibilitypermarket", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligibility_indicator = ProtoField.new("Security Eligibility Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securityeligibilityindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligibility_reserved = ProtoField.new("Security Eligibility Reserved", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securityeligibilityreserved", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_indicator = ProtoField.new("Security Eligible Indicator", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securityeligibleindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_indicators = ProtoField.new("Security Eligible Indicators", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securityeligibleindicators", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_reserved = ProtoField.new("Security Eligible Reserved", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securityeligiblereserved", ftypes.UINT8, nil, base.DEC, 0x1F, "Reserved")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_per_market = ProtoField.new("Security Status Per Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securitystatuspermarket", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_account_number = ProtoField.new("Sell Account Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.sellaccountnumber", ftypes.STRING, nil, nil, nil, "This field should contain the Account Number of the trade on Sell side")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_broker_id = ProtoField.new("Sell Broker Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.sellbrokerid", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_pan = ProtoField.new("Sell Pan", "nseindia.nsecm.orderentry.nnfdirect.v6.9.sellpan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sequence_number = ProtoField.new("Sequence Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.sequencenumber", ftypes.DOUBLE, nil, nil, nil, "This field should be set to numerical zero while sending the request to host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.series = ProtoField.new("Series", "nseindia.nsecm.orderentry.nnfdirect.v6.9.series", ftypes.STRING, nil, nil, nil, "Series of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_full_message = ProtoField.new("Server Full Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.serverfullmessage", ftypes.STRING, nil, nil, nil, "A message the exchange sends with a Message Header of its own, as every interactive message has")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_registration_packet = ProtoField.new("Server Registration Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.serverregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Response, the exchange's first packet on the connection, never encrypted")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_session_packet = ProtoField.new("Server Session Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.serversessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the exchange sends after its registration response")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.session_key = ProtoField.new("Session Key", "nseindia.nsecm.orderentry.nnfdirect.v6.9.sessionkey", ftypes.STRING, nil, nil, nil, "Session key received in GR_RESPONSE(2401) MS_BOX_SIGN_ON_REQUEST_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlement_period = ProtoField.new("Settlement Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.settlementperiod", ftypes.INT16, nil, nil, nil, "Settlement period of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlement_type = ProtoField.new("Settlement Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.settlementtype", ftypes.INT16, nil, nil, nil, "This field contains the settlement type")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlor = ProtoField.new("Settlor", "nseindia.nsecm.orderentry.nnfdirect.v6.9.settlor", ftypes.STRING, nil, nil, nil, "This field contains the ID of the participants who are responsible for settling the trades through the custodians")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.show_index = ProtoField.new("Show Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.showindex", ftypes.STRING, nil, nil, nil, "‘T’ = to use Trimmed-NNF protocol with Total Traded Quantity and Value Data Type Change Note: Only Trimmed-NNF protocol is supported by Direct Interface 167 HEARTBEAT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.solicitor_period = ProtoField.new("Solicitor Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.solicitorperiod", ftypes.INT16, nil, nil, nil, "This field contains the default solicitor period for auction")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot = ProtoField.new("Spot", "nseindia.nsecm.orderentry.nnfdirect.v6.9.spot", ftypes.INT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot_market = ProtoField.new("Spot Market", "nseindia.nsecm.orderentry.nnfdirect.v6.9.spotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Broker is eligible to trade in the spot market")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot_market_status = ProtoField.new("Spot Market Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.spotmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Spot Market status available at TWS")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.st_addtnl_order_flags = ProtoField.new("St Addtnl Order Flags", "nseindia.nsecm.orderentry.nnfdirect.v6.9.staddtnlorderflags", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.st_order_flags = ProtoField.new("St Order Flags", "nseindia.nsecm.orderentry.nnfdirect.v6.9.storderflags", ftypes.STRING, nil, nil, nil, "Flags packed into 2 bytes")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.static_cryptographic_iv = ProtoField.new("Static Cryptographic Iv", "nseindia.nsecm.orderentry.nnfdirect.v6.9.staticcryptographiciv", ftypes.STRING, nil, nil, nil, "Static half of the initialisation vector used by the new encryption")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.status = ProtoField.new("Status", "nseindia.nsecm.orderentry.nnfdirect.v6.9.status", ftypes.INT16, nil, nil, nil, "Whether the outage is starting or ending")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.stpc = ProtoField.new("Stpc", "nseindia.nsecm.orderentry.nnfdirect.v6.9.stpc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Self trade prevention check")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.stream_number = ProtoField.new("Stream Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.streamnumber", ftypes.INT16, nil, nil, nil, "Impacted stream number, or 0 when all streams are impacted")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.surv_ind = ProtoField.new("Surv Ind", "nseindia.nsecm.orderentry.nnfdirect.v6.9.survind", ftypes.INT16, nil, nil, nil, "Indicator for security in Surveillance Measure Indicator for security in Surveillance Measure")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.suspended = ProtoField.new("Suspended", "nseindia.nsecm.orderentry.nnfdirect.v6.9.suspended", ftypes.STRING, nil, nil, nil, "This field specifies whether the security is suspended or not")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.symbol = ProtoField.new("Symbol", "nseindia.nsecm.orderentry.nnfdirect.v6.9.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the security")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.terminal_idle_time = ProtoField.new("Terminal Idle Time", "nseindia.nsecm.orderentry.nnfdirect.v6.9.terminalidletime", ftypes.INT16, nil, nil, nil, "This field contains the idle time of the TWS terminal")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_default_settlement_period = ProtoField.new("Third Default Settlement Period", "nseindia.nsecm.orderentry.nnfdirect.v6.9.thirddefaultsettlementperiod", ftypes.INT16, nil, nil, nil, "Default Settlement Period")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_reserved_1 = ProtoField.new("Third Reserved 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.thirdreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_reserved_16 = ProtoField.new("Third Reserved 16", "nseindia.nsecm.orderentry.nnfdirect.v6.9.thirdreserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use 172 173")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ticksize", ftypes.INT32, nil, nil, nil, "This field contains the Tick size")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1_utc = ProtoField.new("Time Stamp 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrives at the trading system host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1 = ProtoField.new("Time Stamp 1", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrives at the trading system host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1_char = ProtoField.new("Time Stamp 1 Char", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp1char", ftypes.STRING, nil, nil, nil, "Time the message arrives at the trading system host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp2", ftypes.UINT64, nil, nil, nil, "Set by the host: the number of the machine the packet comes from on an order entry connection, the stream number on a drop copy one; zero when sent to the host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp_utc = ProtoField.new("Timestamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamped at the matching engine, in nanoseconds from January 1 1980 for the transaction codes the appendix lists")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp = ProtoField.new("Timestamp", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamped at the matching engine, in nanoseconds from January 1 1980 for the transaction codes the appendix lists")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp_2_char = ProtoField.new("Timestamp 2 Char", "nseindia.nsecm.orderentry.nnfdirect.v6.9.timestamp2char", ftypes.STRING, nil, nil, nil, "Reserved for the host")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token = ProtoField.new("Token", "nseindia.nsecm.orderentry.nnfdirect.v6.9.token", ftypes.INT32, nil, nil, nil, "This field contains the token number of the security being updated")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tokenandeligibility", ftypes.STRING)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_buy = ProtoField.new("Total Buy", "nseindia.nsecm.orderentry.nnfdirect.v6.9.totalbuy", ftypes.INT32, nil, nil, nil, "Total buy quantity in the auction")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_quantity_traded = ProtoField.new("Total Quantity Traded", "nseindia.nsecm.orderentry.nnfdirect.v6.9.totalquantitytraded", ftypes.INT64, nil, nil, nil, "Total quantity of the security traded today")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_sell = ProtoField.new("Total Sell", "nseindia.nsecm.orderentry.nnfdirect.v6.9.totalsell", ftypes.INT32, nil, nil, nil, "Total sell quantity in the auction")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_value_traded = ProtoField.new("Total Value Traded", "nseindia.nsecm.orderentry.nnfdirect.v6.9.totalvaluetraded", ftypes.DOUBLE, nil, nil, nil, "Total value of the securities traded")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_vol_remaining = ProtoField.new("Total Vol Remaining", "nseindia.nsecm.orderentry.nnfdirect.v6.9.totalvolremaining", ftypes.INT32, nil, nil, nil, "This field specifies the total quantity remaining from the original quantity after trade(s)")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.traded = ProtoField.new("Traded", "nseindia.nsecm.orderentry.nnfdirect.v6.9.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has traded at least partly")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.traderid", ftypes.INT32, nil, nil, nil, "This field should contain the user ID")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_name = ProtoField.new("Trader Name", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradername", ftypes.STRING, nil, nil, nil, "This field when received from the host contains the user’s name")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_num = ProtoField.new("Trader Num", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradernum", ftypes.INT32, nil, nil, nil, "This field contains the trader’s or user ID")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_number = ProtoField.new("Trader Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradernumber", ftypes.INT16, nil, nil, nil, "Trader or user ID, set to zero")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nsecm.orderentry.nnfdirect.v6.9.transactioncode", ftypes.INT16, nil, nil, nil, "Type of message sent or received")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.transaction_id = ProtoField.new("Transaction Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.transactionid", ftypes.INT32, nil, nil, nil, "Transaction Id of the order")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trd_mod_cxl_bit = ProtoField.new("Trd Mod Cxl Bit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.trdmodcxlbit", ftypes.STRING, nil, nil, nil, "This field should contain user’s Trade Cancellation Status to be set")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trigger_price = ProtoField.new("Trigger Price", "nseindia.nsecm.orderentry.nnfdirect.v6.9.triggerprice", ftypes.DOUBLE, nil, nil, nil, "This field is applicable only for a Stop Loss order and should be a multiple of the tick size")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trimmed_message = ProtoField.new("Trimmed Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.trimmedmessage", ftypes.STRING, nil, nil, nil, "A trimmed structure: its transaction code, then its fields, with no Message Header")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_id = ProtoField.new("User Id", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userid", ftypes.INT32, nil, nil, nil, "This field should contain User ID of user/broker")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_limits = ProtoField.new("User Limits", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userlimits", ftypes.STRING, nil, nil, nil, "USER_LIMITS")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_buy_value_limit = ProtoField.new("User Order Buy Value Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userorderbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Buy value limit set for the user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_sell_value_limit = ProtoField.new("User Order Sell Value Limit", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userordersellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Sell value limit set for the user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_type = ProtoField.new("User Type", "nseindia.nsecm.orderentry.nnfdirect.v6.9.usertype", ftypes.INT16, nil, nil, nil, "This field indicates the type of user")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.version_number = ProtoField.new("Version Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.versionnumber", ftypes.INT32, nil, nil, nil, "This field should contain the version number of the trading system")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.vol_filled_today = ProtoField.new("Vol Filled Today", "nseindia.nsecm.orderentry.nnfdirect.v6.9.volfilledtoday", ftypes.INT32, nil, nil, nil, "This field contains the quantity traded today")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume = ProtoField.new("Volume", "nseindia.nsecm.orderentry.nnfdirect.v6.9.volume", ftypes.INT32, nil, nil, nil, "This field should specify the quantity of the order placed")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nseindia.nsecm.orderentry.nnfdirect.v6.9.volumefilledtoday", ftypes.INT32, nil, nil, nil, "This field contains the total quantity traded in a day")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume_freeze_percent = ProtoField.new("Volume Freeze Percent", "nseindia.nsecm.orderentry.nnfdirect.v6.9.volumefreezepercent", ftypes.INT16, nil, nil, nil, "This field contains the volume freeze percentage")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.warning_percent = ProtoField.new("Warning Percent", "nseindia.nsecm.orderentry.nnfdirect.v6.9.warningpercent", ftypes.INT16, nil, nil, nil, "This field contains the warning percentage")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.workstation_number = ProtoField.new("Workstation Number", "nseindia.nsecm.orderentry.nnfdirect.v6.9.workstationnumber", ftypes.STRING)

-- NseIndia NseCm OrderEntry NnfDirect 6.9 Framing
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_direct_packet = ProtoField.new("Client Direct Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the firm")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_packet = ProtoField.new("Client Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the firm")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_header = ProtoField.new("Message Header", "nseindia.nsecm.orderentry.nnfdirect.v6.9.messageheader", ftypes.STRING, nil, nil, nil, "MESSAGE_HEADER")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_header = ProtoField.new("Packet Header", "nseindia.nsecm.orderentry.nnfdirect.v6.9.packetheader", ftypes.STRING, nil, nil, nil, "Packet Length and Sequence number, the first six bytes of the direct interface's twenty two byte packet header; its last sixteen open each packet body branch")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_direct_packet = ProtoField.new("Server Direct Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.serverdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the exchange")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_packet = ProtoField.new("Server Packet", "nseindia.nsecm.orderentry.nnfdirect.v6.9.serverpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the exchange")

-- NseIndia NseCm OrderEntry 6.9 Application Messages
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_inquiry_request_message = ProtoField.new("Auction Inquiry Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctioninquiryrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as AUCTION_INQUIRY_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_inquiry_response_message = ProtoField.new("Auction Inquiry Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.auctioninquiryresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as AUCTION_INQUIRY_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_off_message = ProtoField.new("Box Sign Off Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.boxsignoffmessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_OFF")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_on_request_message = ProtoField.new("Box Sign On Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.boxsignonrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_ON_REQUEST_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_on_response_message = ProtoField.new("Box Sign On Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.boxsignonresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_ON_REQUEST_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_order_value_limit_update_in_message = ProtoField.new("Branch Order Value Limit Update In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchordervaluelimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as BRANCH_ORDER_LIMIT_UPDATE_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_order_value_limit_update_out_message = ProtoField.new("Branch Order Value Limit Update Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.branchordervaluelimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as BRANCH_ORDER_LIMIT_UPDATE_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cancel_on_logout_status_request_message = ProtoField.new("Cancel On Logout Status Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cancelonlogoutstatusrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as COL_USER_STATUS_CHANGE _IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cancel_on_logout_status_response_message = ProtoField.new("Cancel On Logout Status Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.cancelonlogoutstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as COL_USER_STATUS_CHANGE _OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.contingency_broadcast_message = ProtoField.new("Contingency Broadcast Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.contingencybroadcastmessage", ftypes.STRING, nil, nil, nil, "Signals the start or end of an outage on one or all matching engine streams")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.control_message_to_trader_message = ProtoField.new("Control Message To Trader Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.controlmessagetotradermessage", ftypes.STRING, nil, nil, nil, "Sent as CTRL_MSG_TO_TRADER")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_response_message = ProtoField.new("Error Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.errorresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as ERROR_RESPONSE_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gateway_router_request_message = ProtoField.new("Gateway Router Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.gatewayrouterrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as GR_REQUEST")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gateway_router_response_message = ProtoField.new("Gateway Router Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.gatewayrouterresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as GR_RESPONSE")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index_report_message = ProtoField.new("Market Index Report Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketindexreportmessage", ftypes.STRING, nil, nil, nil, "Index bhav copy header, index records or trailer")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_report_message = ProtoField.new("Market Statistics Report Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketstatisticsreportmessage", ftypes.STRING, nil, nil, nil, "Security bhav copy header, market statistics records or trailer")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_download_request_message = ProtoField.new("Message Download Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.messagedownloadrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as DOWNLOAD_REQUEST")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_in_message = ProtoField.new("Order Entry In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderentryinmessage", ftypes.STRING, nil, nil, nil, "Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_out_message = ProtoField.new("Order Entry Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderentryoutmessage", ftypes.STRING, nil, nil, nil, "Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_request_trimmed_message = ProtoField.new("Order Entry Request Trimmed Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderentryrequesttrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order entry request, and the same structure sent as an immediate acknowledgement request. Chapter 4 directs an order of book type 1, 11 or 12 to this structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000 or 20400")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_short_message = ProtoField.new("Order Entry Short Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderentryshortmessage", ftypes.STRING, nil, nil, nil, "Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_limit_update_in_message = ProtoField.new("Order Limit Update In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderlimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as DEALER_LIMIT_UPDATE_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_limit_update_out_message = ProtoField.new("Order Limit Update Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.orderlimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as DEALER_LIMIT_UPDATE_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_modify_cancel_request_trimmed_message = ProtoField.new("Order Modify Cancel Request Trimmed Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ordermodifycancelrequesttrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order modification and cancellation request, and the same structure sent as an immediate acknowledgement request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_modify_cancel_response_trimmed_message = ProtoField.new("Order Modify Cancel Response Trimmed Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.ordermodifycancelresponsetrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password_reset_in_message = ProtoField.new("Password Reset In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.passwordresetinmessage", ftypes.STRING, nil, nil, nil, "Sent as RESET_PASSWORD_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password_reset_out_message = ProtoField.new("Password Reset Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.passwordresetoutmessage", ftypes.STRING, nil, nil, nil, "Sent as RESET_PASSWORD_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.quick_acknowledgement_message = ProtoField.new("Quick Acknowledgement Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.quickacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Immediate acknowledgement of a trimmed order entry, modification or cancellation request, answered on the separate port of the gateway router server")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secure_box_registration_request_message = ProtoField.new("Secure Box Registration Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secureboxregistrationrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as SECURE_BOX_REGISTRATION_REQUE")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_master_change_message = ProtoField.new("Security Master Change Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securitymasterchangemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_MSTR_CHG")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_change_message = ProtoField.new("Security Status Change Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securitystatuschangemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_request_in_message = ProtoField.new("Sign On Request In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.signonrequestinmessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_request_out_message = ProtoField.new("Sign On Request Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.signonrequestoutmessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_OFF_TRADER_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_response_message = ProtoField.new("Sign On Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.signonresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_ON_REQUEST_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.system_information_message = ProtoField.new("System Information Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.systeminformationmessage", ftypes.STRING, nil, nil, nil, "Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_confirmation_message = ProtoField.new("Trade Confirmation Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradeconfirmationmessage", ftypes.STRING, nil, nil, nil, "Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_confirmation_trimmed_message = ProtoField.new("Trade Confirmation Trimmed Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradeconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed trade confirmation, sent when an order of a trimmed book type trades")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_inquiry_in_message = ProtoField.new("Trade Inquiry In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradeinquiryinmessage", ftypes.STRING, nil, nil, nil, "Sent as TRADE_CANCEL_IN, TRADE_MOD_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_inquiry_out_message = ProtoField.new("Trade Inquiry Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tradeinquiryoutmessage", ftypes.STRING, nil, nil, nil, "Sent as TRADE_ERROR, TRADE_CANCEL_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_modification_cancellation_status_request_message = ProtoField.new("Trade Modification Cancellation Status Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.trademodificationcancellationstatusrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as TRD_MOD_CXL_STATUS_CHANGE _IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_modification_cancellation_status_response_message = ProtoField.new("Trade Modification Cancellation Status Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.trademodificationcancellationstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as TRD_MOD_CXL_STATUS_CHANGE _OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_data_message = ProtoField.new("Update Local Database Data Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.updatelocaldatabasedatamessage", ftypes.STRING, nil, nil, nil, "Carries one local database record wrapped in an inner header")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_header_message = ProtoField.new("Update Local Database Header Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.updatelocaldatabaseheadermessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_HEADER")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_request_message = ProtoField.new("Update Local Database Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.updatelocaldatabaserequestmessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_trailer_message = ProtoField.new("Update Local Database Trailer Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.updatelocaldatabasetrailermessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_TRAILER")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_value_limit_update_in_message = ProtoField.new("User Order Value Limit Update In Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userordervaluelimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ORDER_LIMIT_UPDATE_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_value_limit_update_out_message = ProtoField.new("User Order Value Limit Update Out Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userordervaluelimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ORDER_LIMIT_UPDATE_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_approval_rejection_message = ProtoField.new("User Unlock Approval Rejection Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userunlockapprovalrejectionmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_APPROVE_OUT, USER_ADDR_UNLOCK_REJECT_OUT")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_request_message = ProtoField.new("User Unlock Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userunlockrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_IN")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_requested_response_message = ProtoField.new("User Unlock Requested Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.userunlockrequestedresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_OUT")

-- NseIndia NseCm OrderEntry 6.9 Session Messages
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.header_record_message = ProtoField.new("Header Record Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.headerrecordmessage", ftypes.BYTES, nil, nil, nil, "Opens the message download for a stream")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Keeps the interactive connection alive, carrying only the message header")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_record_message = ProtoField.new("Message Record Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.messagerecordmessage", ftypes.BYTES, nil, nil, nil, "One record of the message download, which carries no body of its own")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secure_box_registration_response_message = ProtoField.new("Secure Box Registration Response Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secureboxregistrationresponsemessage", ftypes.BYTES, nil, nil, nil, "The trading system answers a secure box registration")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_off_confirmation_message = ProtoField.new("Sign Off Confirmation Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.signoffconfirmationmessage", ftypes.BYTES, nil, nil, nil, "The trading system confirms the trader is signed off")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_off_request_message = ProtoField.new("Sign Off Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.signoffrequestmessage", ftypes.BYTES, nil, nil, nil, "A trader asks the trading system to sign off")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.system_information_request_message = ProtoField.new("System Information Request Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.systeminformationrequestmessage", ftypes.BYTES, nil, nil, nil, "A trader asks the trading system for its system information")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trailer_record_message = ProtoField.new("Trailer Record Message", "nseindia.nsecm.orderentry.nnfdirect.v6.9.trailerrecordmessage", ftypes.BYTES, nil, nil, nil, "Signals the message download is complete for a stream")

-- NseIndia NseCm OrderEntry NnfDirect 6.9 Generated Fields
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inquirydata_index = ProtoField.new("Inquirydata Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.inquirydataindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_data_index = ProtoField.new("Market Statistics Data Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.marketstatisticsdataindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_index = ProtoField.new("Mkt Index Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.mktindexindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secuirity_eligibility_per_market_index = ProtoField.new("Secuirity Eligibility Per Market Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.secuirityeligibilitypermarketindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_per_market_index = ProtoField.new("Security Status Per Market Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.securitystatuspermarketindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nseindia.nsecm.orderentry.nnfdirect.v6.9.tokenandeligibilityindex", ftypes.UINT16)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_message_data_encrypted = ProtoField.new("Encrypted Client Message Data", "nseindia.nsecm.orderentry.nnfdirect.v6.9.clientmessagedataencrypted", ftypes.BYTES, nil, nil, nil, "Client Message Data, not decrypted: the reader's Decrypt preference is off")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_message_data_encrypted = ProtoField.new("Encrypted Server Message Data", "nseindia.nsecm.orderentry.nnfdirect.v6.9.servermessagedataencrypted", ftypes.BYTES, nil, nil, nil, "Server Message Data, not decrypted: the reader's Decrypt preference is off")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded = ProtoExpert.new("nseindia.nsecm.orderentry.nnfdirect.v6.9.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes = ProtoExpert.new("nseindia.nsecm.orderentry.nnfdirect.v6.9.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.packet_length_too_small = ProtoExpert.new("nseindia.nsecm.orderentry.nnfdirect.v6.9.packetlengthtoosmall", "Packet Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.checksum_incorrect = ProtoExpert.new("nseindia.nsecm.orderentry.nnfdirect.v6.9.checksumincorrect", "Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.registration_checksum_incorrect = ProtoExpert.new("nseindia.nsecm.orderentry.nnfdirect.v6.9.registrationchecksumincorrect", "Registration Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- NseIndia NseCm OrderEntry NnfDirect 6.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset = 0

-- Checksums are verified only where the reader asks
nseindia_nsecm_orderentry_nnfdirect_v6_9.verify_checksums = false

-- The session is decrypted wherever the reader supplies its key, until the reader turns it off
nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt = true

-- The file holding the key that decrypts the session, until the reader names one
nseindia_nsecm_orderentry_nnfdirect_v6_9.key_file = ""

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

-- NseIndia NseCm OrderEntry NnfDirect 6.9 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register NseIndia NseCm OrderEntry NnfDirect 6.9 Show Options
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.decrypt = Pref.bool("Decrypt (Aes 256 Gcm Stream)", true, "Decrypt the session's message data with Aes 256 Gcm Stream: Aes 256 in Gcm mode, one cipher running on through each direction of the connection, as the existing encryption does, with the key and initialisation vector the key file below holds. On by default, so naming the file is enough; turned off, the data is read as it stands")
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.key_file = Pref.string("Key File", "", "Path of a text file holding the values that decrypt the session, one per line as name: value. Cryptographic Key: 64 hex digits, or the 32 characters themselves (key). Cryptographic Iv: 32 hex digits, or the 16 characters themselves (initialisation vector). Read as each capture is read; the values are neither shown here nor saved with the preferences")

-- Handle changed preferences
function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_application_messages
  end
  if show.headers ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_headers then
    show.headers = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_headers
  end
  if show.padding ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_padding then
    show.padding = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_structs then
    show.structs = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_indexes then
    show.indexes = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.show_indexes
  end
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.timestamp_format then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset = 0

  if hours then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset = -nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset
  end
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.verify_checksums ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.verify_checksums then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.verify_checksums = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.verify_checksums
  end
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.decrypt then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.decrypt
  end
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.key_file ~= omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.key_file then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.key_file = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.key_file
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
-- Aes 256 Gcm stream decryption: each direction's position, the position each range was given, and the key file's values
local aes256_gcm_streams = { next = {}, at = {}, secrets = {} }

-- A name in the key file or a field identifier, spaces and case aside
local function aes256_gcm_name(text)
  return (text:lower():gsub("[^%w]", ""))
end

-- The key file's values by name: a line per value as name: value
local function aes256_gcm_key_file(path)
  local secrets = {}
  if path == nil or path == "" then
    return secrets
  end
  local file = io.open(path, "r")
  if file == nil then
    return secrets
  end
  for line in file:lines() do
    local name, value = line:match("^%s*([^:=#]+)[:=]%s*(.-)\r?$")
    if name ~= nil then
      secrets[aes256_gcm_name(name)] = value
    end
  end
  file:close()
  return secrets
end

-- Forget every stream's positions and read the key file again, as a capture is read again
local function aes256_gcm_stream_reset(path)
  aes256_gcm_streams = { next = {}, at = {}, secrets = aes256_gcm_key_file(path) }
end

-- A key or vector from the key file: hex digits, or the characters themselves
local function aes256_gcm_secret(name, size)
  local text = aes256_gcm_streams.secrets[aes256_gcm_name(name)]
  if text == nil or text == "" then
    return nil
  end
  local digits = text:match("^%s*(%x+)%s*$")
  if digits ~= nil and #digits == size * 2 then
    return ByteArray.new(digits)
  end
  if #text == size then
    return ByteArray.new(text, true)
  end
  return nil
end

-- Aes 256 Gcm stream decryption of a range, from its position in its direction's stream
local function aes256_gcm_stream_decrypt(range, packet, enabled, key_name, iv_name)
  if not enabled then
    return nil
  end

  local key = aes256_gcm_secret(key_name, 32)
  local iv = aes256_gcm_secret(iv_name, 16)

  if key == nil or iv == nil or range:len() == 0 then
    return range:tvb()
  end

  local flow = tostring(packet.src)..":"..packet.src_port..">"..tostring(packet.dst)..":"..packet.dst_port
  local at = flow..":"..range:len()..":"..range(0, math.min(16, range:len())):bytes():tohex()
  local position = aes256_gcm_streams.at[at]

  if position == nil then
    position = aes256_gcm_streams.next[flow] or 0
    aes256_gcm_streams.at[at] = position
    aes256_gcm_streams.next[flow] = position + range:len()
  end

  local skip = position % 16
  local counter = ByteArray.new(iv:subset(0, 12):tohex()..string.format("%08X", (2 + position // 16) & 0xFFFFFFFF))

  local cipher = GcryptCipher.open(GCRY_CIPHER_AES256, GCRY_CIPHER_MODE_CTR, 0)
  cipher:setkey(key)
  cipher:setctr(counter, 16)

  local plain = cipher:decrypt(nil, ByteArray.new(string.rep("00", skip))..range:bytes())

  return plain:subset(skip, range:len()):tvb("Decrypted Aes 256 Gcm Stream")
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- NseIndia NseCm OrderEntry NnfDirect 6.9 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account Num: This field contains the Account Number or Client code

nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num = {}

-- Size: Account Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.size = 10

-- Display: Account Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.display = function(value)
  return "Account Num: "..value
end

-- Dissect: Account Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.account_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Number: If the order is entered on behalf of a trader, the trader account number should
-- be specified in this field

nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number = {}

-- Size: Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size = 10

-- Display: Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.display = function(value)
  return "Account Number: "..value
end

-- Dissect: Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Action Code: This field contains the action code to indicate the action taken

nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code = {}

-- Size: Action Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.size = 3

-- Display: Action Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.display = function(value)
  return "Action Code: "..value
end

-- Dissect: Action Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.action_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Time: This field contains the time when the activity took place

nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time = {}

-- Size: Activity Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.size = 4

-- Parse: Activity Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Type: This field contains the activity type

nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type = {}

-- Size: Activity Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.size = 2

-- Display: Activity Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.labels = {
  ["1"] = "Activity Type: Original Order (1)",
  ["2"] = "Activity Type: Activity Trade (2)",
  ["3"] = "Activity Type: Activity Order Cancel (3)",
  ["4"] = "Activity Type: Activity Order Modify (4)",
  ["5"] = "Activity Type: Activity Trade Mod (5)",
  ["6"] = "Activity Type: Activity Trade Cxl 1 (6)",
  ["7"] = "Activity Type: Activity Trade Cxl 2 (7)",
  ["8"] = "Activity Type: Activity Batch Order Cancel (8)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.labels[value] or "Activity Type: Unknown("..value..")"
end

-- Dissect: Activity Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.activity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Id: For Algo order this field shall contain the Algo ID issued by the exchange

nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id = {}

-- Size: Algo Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size = 4

-- Parse: Algo Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.parse = TvbRange.int

-- Display: Algo Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.algo_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alpha Char: First two characters of Symbol when the message carries one

nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char = {}

-- Size: Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.size = 2

-- Display: Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auctioin Price: Price at which the auction matched, in paise, which the document spells
-- AuctioinPrice

nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price = {}

-- Size: Auctioin Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.size = 4

-- Parse: Auctioin Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.parse = TvbRange.int

-- Display: Auctioin Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.display = function(value)
  return "Auctioin Price: "..value
end

-- Translate: Auctioin Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.translate = function(raw)
  return raw/100
end

-- Dissect: Auctioin Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auctioin_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction: Market ATO output, set if Market order, value of order price returned is ‘0’

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction = {}

-- Size: Auction
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.size = 2

-- Parse: Auction
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.parse = TvbRange.int

-- Display: Auction
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.display = function(value)
  return "Auction: "..value
end

-- Dissect: Auction
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Market Status: This field should contain the latest Auction Market status available at
-- TWS

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status = {}

-- Size: Auction Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.size = 2

-- Parse: Auction Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.parse = TvbRange.int

-- Display: Auction Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.display = function(value)
  return "Auction Market Status: "..value
end

-- Dissect: Auction Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction No: This field should contain the auction number

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no = {}

-- Size: Auction No
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.size = 2

-- Parse: Auction No
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.parse = TvbRange.int

-- Display: Auction No
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.display = function(value)
  return "Auction No: "..value
end

-- Dissect: Auction No
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Number: Auction number is available when initiation of auction is broadcast (Auction
-- Status Change Broadcast)

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number = {}

-- Size: Auction Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size = 2

-- Parse: Auction Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.parse = TvbRange.int

-- Display: Auction Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.display = function(value)
  return "Auction Number: "..value
end

-- Dissect: Auction Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Quantity: Quantity the auction matched

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity = {}

-- Size: Auction Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.size = 4

-- Parse: Auction Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.parse = TvbRange.int

-- Display: Auction Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Status of the auction

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status = {}

-- Size: Auction Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.size = 2

-- Parse: Auction Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.parse = TvbRange.int

-- Display: Auction Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.labels = {
  [1] = "Auction Status: Auction Pending Approval (1)",
  [2] = "Auction Status: Auction Pending (2)",
  [3] = "Auction Status: Open Competitor Period (3)",
  [4] = "Auction Status: Open Solicitor Period (4)",
  [5] = "Auction Status: Auction Matching (5)",
  [6] = "Auction Status: Auction Finished (6)",
  [7] = "Auction Status: Auction Cancelled (7)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Buy Price: Best buy price in the auction, in paise

nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price = {}

-- Size: Best Buy Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.size = 4

-- Parse: Best Buy Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.parse = TvbRange.int

-- Display: Best Buy Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.display = function(value)
  return "Best Buy Price: "..value
end

-- Translate: Best Buy Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Buy Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.best_buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Sell Price: Best sell price in the auction, in paise

nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price = {}

-- Size: Best Sell Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.size = 4

-- Parse: Best Sell Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.parse = TvbRange.int

-- Display: Best Sell Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.display = function(value)
  return "Best Sell Price: "..value
end

-- Translate: Best Sell Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Sell Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.best_sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Lot Quantity: This field contains the board lot quantity

nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity = {}

-- Size: Board Lot Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure End Date: This field contains the date when the record books in the company for
-- shareholder names ends

nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date = {}

-- Size: Book Closure End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_end_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure Start Date: This field contains the date when the record books in the company for
-- shareholder names starts

nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date = {}

-- Size: Book Closure Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_start_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: This field should contain the type of order

nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type = {}

-- Size: Book Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size = 2

-- Parse: Book Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Order (3)",
  [5] = "Book Type: Odd Lot Order (5)",
  [6] = "Book Type: Spot Order (6)",
  [7] = "Book Type: Auction Order (7)",
  [11] = "Book Type: Call Auction 1 (11)",
  [12] = "Book Type: Call Auction 2 (12)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Box Id: Exchange provided Box ID to be used for this connection 165
-- SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166
-- Exchange provided Box ID used for this connection Exchange provided Box ID used for this
-- connection 170

nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id = {}

-- Size: Box Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size = 2

-- Parse: Box Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.parse = TvbRange.int

-- Display: Box Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.display = function(value)
  return "Box Id: "..value
end

-- Dissect: Box Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch: This field should contain the branch number for which limit to be set This field should
-- contain the branch number of user for which limit to be set 7

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch = {}

-- Size: Branch
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size = 2

-- Parse: Branch
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.parse = TvbRange.int

-- Display: Branch
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.display = function(value)
  return "Branch: "..value
end

-- Dissect: Branch
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Buy Value Limit: Buy value limit set for the branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit = {}

-- Size: Branch Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.size = 8

-- Parse: Branch Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.parse = TvbRange.float

-- Display: Branch Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.display = function(value)
  return "Branch Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_buy_value_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Id: This field should contain the Branch ID to which the broker belongs

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id = {}

-- Size: Branch Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size = 2

-- Parse: Branch Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.parse = TvbRange.int

-- Display: Branch Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Sell Value Limit: Sell value limit set for the branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit = {}

-- Size: Branch Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.size = 8

-- Parse: Branch Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.parse = TvbRange.float

-- Display: Branch Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.display = function(value)
  return "Branch Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_sell_value_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: This field should contain the trading member ID

nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id = {}

-- Size: Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size = 5

-- Display: Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Id: No Value"
  end

  return "Broker Id: "..value
end

-- Dissect: Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Id: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Name: This field should be set to blank This field contains the broker’s name (trading
-- member name)

nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name = {}

-- Size: Broker Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.size = 26

-- Display: Broker Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Name: No Value"
  end

  return "Broker Name: "..value
end

-- Dissect: Broker Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Name: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Name Char 25: Name of the broker, set to blanks

nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25 = {}

-- Size: Broker Name Char 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.size = 25

-- Display: Broker Name Char 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Name Char 25: No Value"
  end

  return "Broker Name Char 25: "..value
end

-- Dissect: Broker Name Char 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Name Char 25: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_name_char_25, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Status: This field should be set to blank

nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status = {}

-- Size: Broker Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.size = 1

-- Display: Broker Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Broker Status: No Value"
  end

  return "Broker Status: "..value
end

-- Dissect: Broker Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Status: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Account Number: This field should contain the Account Number of the trade on Buy side

nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number = {}

-- Size: Buy Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.size = 10

-- Display: Buy Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.display = function(value)
  return "Buy Account Number: "..value
end

-- Dissect: Buy Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Broker Id

nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id = {}

-- Size: Buy Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.size = 5

-- Display: Buy Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.display = function(value)
  return "Buy Broker Id: "..value
end

-- Dissect: Buy Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Pan: This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)

nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan = {}

-- Size: Buy Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.size = 10

-- Display: Buy Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.display = function(value)
  return "Buy Pan: "..value
end

-- Dissect: Buy Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell: This field should specify whether the order is a buy or sell

nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell = {}

-- Size: Buy Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size = 2

-- Parse: Buy Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.parse = TvbRange.int

-- Display: Buy Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.display = function(value)
  return "Buy Sell: "..value
end

-- Dissect: Buy Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.buy_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Auction 1: 11 Call auction1 market 219

nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1 = {}

-- Size: Call Auction 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.size = 2

-- Parse: Call Auction 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.parse = TvbRange.int

-- Display: Call Auction 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.display = function(value)
  return "Call Auction 1: "..value
end

-- Dissect: Call Auction 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Auction 1 Flag

nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag = {}

-- Size: Call Auction 1 Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.size = 2

-- Parse: Call Auction 1 Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.parse = TvbRange.int

-- Display: Call Auction 1 Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.display = function(value)
  return "Call Auction 1 Flag: "..value
end

-- Dissect: Call Auction 1 Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Auction 1 Market Status

nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status = {}

-- Size: Call Auction 1 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.size = 2

-- Parse: Call Auction 1 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.parse = TvbRange.int

-- Display: Call Auction 1 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.display = function(value)
  return "Call Auction 1 Market Status: "..value
end

-- Dissect: Call Auction 1 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Auction 2: 12 Call auction2 market

nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2 = {}

-- Size: Call Auction 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.size = 2

-- Parse: Call Auction 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.parse = TvbRange.int

-- Display: Call Auction 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.display = function(value)
  return "Call Auction 2: "..value
end

-- Dissect: Call Auction 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Auction 2 Market Status

nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status = {}

-- Size: Call Auction 2 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.size = 2

-- Parse: Call Auction 2 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.parse = TvbRange.int

-- Display: Call Auction 2 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.display = function(value)
  return "Call Auction 2 Market Status: "..value
end

-- Dissect: Call Auction 2 Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Checksum: Md5 digest of the plain message data, or the Gcm authentication tag under the new
-- encryption

nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum = {}

-- Size: Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.size = 16

-- Parse: Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.parse = TvbRange.bytes

-- Display: Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.display = function(value)
  return "Checksum: "..value
end

-- Dissect: Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.verify_checksums then
    local plain = aes256_gcm_stream_decrypt(buffer(offset + length, buffer:len() - offset - length), packet, nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt, "cryptographickey", "cryptographiciv")
    local computed = plain and digest_md5(plain(), 0, 0, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.checksum_incorrect, "Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price: Closing price of a security

nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price = {}

-- Size: Closing Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.size = 4

-- Parse: Closing Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.parse = TvbRange.int

-- Display: Closing Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Closing Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Colo User Bit: This field should contain user’s COL status to be set

nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit = {}

-- Size: Colo User Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.size = 1

-- Parse: Colo User Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.parse = TvbRange.string

-- Display: Colo User Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.display = function(value)
  return "Colo User Bit: "..value
end

-- Dissect: Colo User Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.colo_user_bit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Competitor Period: This field contains the default competitor period for auction

nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period = {}

-- Size: Competitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size = 2

-- Parse: Competitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.parse = TvbRange.int

-- Display: Competitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.display = function(value)
  return "Competitor Period: "..value
end

-- Dissect: Competitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.competitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corporate Action Indicator: Corporate Action

nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator = {}

-- Size: Corporate Action Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.size = 4

-- Display: Corporate Action Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.display = function(value)
  return "Corporate Action Indicator: "..value
end

-- Dissect: Corporate Action Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.corporate_action_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Credit Rating: This field contains daily price range of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating = {}

-- Size: Credit Rating
nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.size = 19

-- Display: Credit Rating
nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.credit_rating, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cryptographic Additional Key: Additional key the new encryption authenticates with

nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key = {}

-- Size: Cryptographic Additional Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.size = 12

-- Display: Cryptographic Additional Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.display = function(value)
  return "Cryptographic Additional Key: "..value
end

-- Dissect: Cryptographic Additional Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_additional_key, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cryptographic Iv: Initialisation vector for encryption and decryption with the gateway

nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv = {}

-- Size: Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.size = 16

-- Display: Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.display = function(value)
  return "Cryptographic Iv: "..value
end

-- Dissect: Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_iv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cryptographic Key: Cryptographic key for both the encryption and decryption of all messages
-- between member application and allocated Gateway Server

nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key = {}

-- Size: Cryptographic Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.size = 32

-- Display: Cryptographic Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.display = function(value)
  return "Cryptographic Key: "..value
end

-- Dissect: Cryptographic Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_key, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Data Payload: Record body, opaque until the master change structures are transcribed

nseindia_nsecm_orderentry_nnfdirect_v6_9.data_payload = {}

-- Display: Data Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.data_payload.display = function(value)
  return "Data Payload: "..value
end

-- Dissect runtime sized field: Data Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.data_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.data_payload.display(value, packet, parent, size)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.data_payload, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Default Settlement Period

nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period = {}

-- Size: Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.size = 2

-- Parse: Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.parse = TvbRange.int

-- Display: Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.display = function(value)
  return "Default Settlement Period: "..value
end

-- Dissect: Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.default_settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delete Flag: This field contains the status of the security, that is, whether the security is
-- deleted or not

nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag = {}

-- Size: Delete Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.size = 1

-- Parse: Delete Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.parse = TvbRange.string

-- Display: Delete Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.display = function(value)
  return "Delete Flag: "..value
end

-- Dissect: Delete Flag
nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.delete_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Quantity Percent Allowed

nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed = {}

-- Size: Disclosed Quantity Percent Allowed
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.size = 2

-- Parse: Disclosed Quantity Percent Allowed
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.parse = TvbRange.int

-- Display: Disclosed Quantity Percent Allowed
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.display = function(value)
  return "Disclosed Quantity Percent Allowed: "..value
end

-- Dissect: Disclosed Quantity Percent Allowed
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_quantity_percent_allowed, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol: This field should specify the quantity that has to be disclosed to the market

nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol = {}

-- Size: Disclosed Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size = 4

-- Parse: Disclosed Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.parse = TvbRange.int

-- Display: Disclosed Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.display = function(value)
  return "Disclosed Vol: "..value
end

-- Dissect: Disclosed Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol Remaining: This field contains the disclosed volume remaining from the original
-- disclosed volume after trade(s)

nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining = {}

-- Size: Disclosed Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size = 4

-- Parse: Disclosed Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.parse = TvbRange.int

-- Display: Disclosed Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.display = function(value)
  return "Disclosed Vol Remaining: "..value
end

-- Dissect: Disclosed Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.disclosed_vol_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Cryptographic Iv: Dynamic half of the initialisation vector used by the new encryption

nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv = {}

-- Size: Dynamic Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.size = 8

-- Parse: Dynamic Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.parse = TvbRange.int64

-- Display: Dynamic Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.display = function(value)
  return "Dynamic Cryptographic Iv: "..value
end

-- Dissect: Dynamic Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.dynamic_cryptographic_iv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Time: This field contains the time the markets last closed and is sent as the number of
-- seconds since midnight of January 1, 1980

nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time = {}

-- Size: End Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.size = 4

-- Parse: End Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.parse = TvbRange.int

-- Dissect: End Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.end_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.end_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("End Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Entry Date Time: This field should be set to zero while sending the order entry request

nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time = {}

-- Size: Entry Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size = 4

-- Parse: Entry Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.entry_date_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Type of error, zero while sending to the host

nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code = {}

-- Size: Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size = 2

-- Parse: Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Error Code: No Error"
  end

  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Message

nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message = {}

-- Size: Error Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.size = 128

-- Display: Error Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.display = function(value)
  return "Error Message: "..value
end

-- Dissect: Error Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Time Stamp: This field is used to store the time of writing to the order book

nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp = {}

-- Size: Exec Time Stamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.size = 8

-- Parse: Exec Time Stamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.parse = TvbRange.float

-- Dissect: Exec Time Stamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.exec_time_stamp
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.exec_time_stamp_utc end

  -- Not a time: a nan, an infinity or a count past four bytes
  if not (value >= 0 and value < 4294967296) then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Exec Time Stamp: "..value)
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local total = math.floor(value * 1000000 + 0.5)
  local seconds = total // 1000000 + 315532800
  local micros = total % 1000000

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, micros * 1000))
    item:set_text("Exec Time Stamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%06d", micros).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, micros * 1000))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: This field contains the last date of trading before any corporate action

nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date = {}

-- Size: Expiry Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expiry_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expulsion Date: This field contains the date of expulsion

nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date = {}

-- Size: Expulsion Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.size = 4

-- Parse: Expulsion Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expulsion_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Face Value: This field contains face value of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value = {}

-- Size: Face Value
nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.size = 4

-- Parse: Face Value
nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.parse = TvbRange.int

-- Display: Face Value
nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.face_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week High: Highest trade price in the immediately previous 52 weeks

nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high = {}

-- Size: Fifty Two Week High
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.size = 4

-- Parse: Fifty Two Week High
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.parse = TvbRange.int

-- Display: Fifty Two Week High
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.display = function(value)
  return "Fifty Two Week High: "..value
end

-- Translate: Fifty Two Week High
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.translate = function(raw)
  return raw/100
end

-- Dissect: Fifty Two Week High
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fifty_two_week_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Low: Lowest trade price in the immediately previous 52 weeks

nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low = {}

-- Size: Fifty Two Week Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.size = 4

-- Parse: Fifty Two Week Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.parse = TvbRange.int

-- Display: Fifty Two Week Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.display = function(value)
  return "Fifty Two Week Low: "..value
end

-- Translate: Fifty Two Week Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.translate = function(raw)
  return raw/100
end

-- Dissect: Fifty Two Week Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fifty_two_week_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Number: This field should contain the trade number of the trade to be modified

nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number = {}

-- Size: Fill Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size = 4

-- Parse: Fill Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.parse = TvbRange.int

-- Display: Fill Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: This field should contain the price at which the trade took place

nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price = {}

-- Size: Fill Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size = 4

-- Parse: Fill Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Qty: This field contains the traded volume

nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty = {}

-- Size: Fill Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size = 4

-- Parse: Fill Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.parse = TvbRange.int

-- Display: Fill Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.display = function(value)
  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler

nseindia_nsecm_orderentry_nnfdirect_v6_9.filler = {}

-- Size: Filler
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size = 1

-- Parse: Filler
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 9: Filler

nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9 = {}

-- Size: Filler 9
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size = 1

-- Parse: Filler 9
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.parse = TvbRange.bytes

-- Display: Filler 9
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.display = function(value)
  return "Filler 9: "..value
end

-- Dissect: Filler 9
nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.filler_9, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Percent: This field contains the volume freeze percent w.r.t

nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent = {}

-- Size: Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.size = 2

-- Parse: Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.parse = TvbRange.int

-- Display: Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.display = function(value)
  return "Freeze Percent: "..value
end

-- Translate: Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.translate = function(raw)
  return raw/10000
end

-- Dissect: Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Date Seconds: Good till date as an absolute date, in seconds since midnight January 1,
-- 1980

nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds = {}

-- Size: Good Till Date Seconds
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.size = 4

-- Parse: Good Till Date Seconds
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.parse = TvbRange.int

-- Dissect: Good Till Date Seconds
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_date_seconds
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_date_seconds_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("GoodTillDate: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Days: Good till date as a number of days, from two to the maximum days for GTC orders;
-- zero when the order is not good till date

nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days = {}

-- Size: Good Till Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.size = 4

-- Parse: Good Till Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.parse = TvbRange.int

-- Display: Good Till Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "GoodTillDate: Not Good Till Date"
  end

  return "GoodTillDate: "..value
end

-- Dissect: Good Till Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.good_till_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Header Timestamp: Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the
-- transaction codes listed in the appendix

nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp = {}

-- Size: Header Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.size = 8

-- Parse: Header Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.parse = TvbRange.int64

-- Display: Header Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.display = function(value)
  return "Header Timestamp: "..value
end

-- Dissect: Header Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.header_timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest trade price

nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price = {}

-- Size: High Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.size = 4

-- Parse: High Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.parse = TvbRange.int

-- Display: High Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.translate = function(raw)
  return raw/100
end

-- Dissect: High Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ind Name: Name of the index being broadcast

nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name = {}

-- Size: Ind Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.size = 24

-- Display: Ind Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.display = function(value)
  return "Ind Name: "..value
end

-- Dissect: Ind Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ind_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Type: Whether the auction was initiated by control or by a trader

nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type = {}

-- Size: Initiator Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.size = 2

-- Parse: Initiator Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.parse = TvbRange.int

-- Display: Initiator Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.display = function(value)
  return "Initiator Type: "..value
end

-- Dissect: Initiator Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.initiator_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Alpha Char: First two characters of Symbol when the record carries one

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char = {}

-- Size: Inner Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.size = 2

-- Display: Inner Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Inner Alpha Char: No Value"
  end

  return "Inner Alpha Char: "..value
end

-- Dissect: Inner Alpha Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Error Code: Type of error

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code = {}

-- Size: Inner Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.size = 2

-- Parse: Inner Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.parse = TvbRange.int

-- Display: Inner Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.display = function(value)
  return "Inner Error Code: "..value
end

-- Dissect: Inner Error Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Log Time: Time the message was logged

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time = {}

-- Size: Inner Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.size = 4

-- Parse: Inner Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.parse = TvbRange.int

-- Dissect: Inner Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_log_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Inner Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Message Length: Length of the record including this header

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length = {}

-- Size: Inner Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.size = 2

-- Parse: Inner Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.parse = TvbRange.int

-- Display: Inner Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.display = function(value)
  return "Inner Message Length: "..value
end

-- Dissect: Inner Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Time Stamp 1: Time the message arrives at the trading system host

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1 = {}

-- Size: Inner Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.size = 8

-- Parse: Inner Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.parse = TvbRange.uint64

-- Dissect: Inner Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_1
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_1_utc end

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
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Inner Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Time Stamp 2: Reserved for the host

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2 = {}

-- Size: Inner Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.size = 8

-- Parse: Inner Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.parse = TvbRange.uint64

-- Display: Inner Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.display = function(value)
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Timestamp: Time stamped at the trading system

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp = {}

-- Size: Inner Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.size = 8

-- Parse: Inner Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.parse = TvbRange.int64

-- Dissect: Inner Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_timestamp
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Inner Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Trader Id: User Id

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id = {}

-- Size: Inner Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.size = 4

-- Parse: Inner Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.parse = TvbRange.int

-- Display: Inner Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.display = function(value)
  return "Inner Trader Id: "..value
end

-- Dissect: Inner Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inner Transaction Code: Transaction code naming the record carried

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code = {}

-- Size: Inner Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.size = 2

-- Parse: Inner Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.parse = TvbRange.int

-- Display: Inner Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.display = function(value)
  return "Inner Transaction Code: "..value
end

-- Dissect: Inner Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type: This field contains the instrument type of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type = {}

-- Size: Instrument Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.size = 2

-- Parse: Instrument Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.parse = TvbRange.int

-- Display: Instrument Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.display = function(value)
  return "Instrument Type: "..value
end

-- Dissect: Instrument Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment Date: This field contains the interest payment date of the issue

nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date = {}

-- Size: Interest Payment Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest_payment_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ip Address: IP address assigned by exchange IP address assigned by exchange

nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address = {}

-- Size: Ip Address
nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.size = 16

-- Display: Ip Address
nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.display = function(value)
  return "Ip Address: "..value
end

-- Dissect: Ip Address
nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ip_address, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Number

nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number = {}

-- Size: Isin Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.size = 12

-- Display: Isin Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.display = function(value)
  return "Isin Number: "..value
end

-- Dissect: Isin Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.isin_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Maturity Date: This field contains the maturity date

nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date = {}

-- Size: Issue Maturity Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_maturity_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Start Date: This field contains the date of issue of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date = {}

-- Size: Issue Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.size = 4

-- Parse: Issue Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_start_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Capital: This field contains issue size of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital = {}

-- Size: Issued Capital
nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.size = 8

-- Parse: Issued Capital
nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.issued_capital, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Activity Reference: This field should be set to zero while sending the order entry request

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference = {}

-- Size: Last Activity Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Modified: If the order has been modified, this field contains the time when the order was
-- last modified

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified = {}

-- Size: Last Modified
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size = 4

-- Parse: Last Modified
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_modified
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Password Change Date

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date = {}

-- Size: Last Password Change Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.size = 4

-- Parse: Last Password Change Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.parse = TvbRange.int

-- Dissect: Last Password Change Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Password Change Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Password Change Date Time

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time = {}

-- Size: Last Password Change Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.size = 4

-- Parse: Last Password Change Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.parse = TvbRange.int

-- Dissect: Last Password Change Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_password_change_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Password Change Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Update Participant Time

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time = {}

-- Size: Last Update Participant Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.size = 4

-- Parse: Last Update Participant Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.parse = TvbRange.int

-- Dissect: Last Update Participant Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_participant_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_participant_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Participant Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Update Security Time: This field should contain the time when the security information was
-- last updated

nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time = {}

-- Size: Last Update Security Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.size = 4

-- Parse: Last Update Security Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.parse = TvbRange.int

-- Dissect: Last Update Security Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_security_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.last_update_security_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Security Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: This field contains the date of listing

nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date = {}

-- Size: Listing Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.size = 4

-- Parse: Listing Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.listing_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Local Update Date Time: This field contains the local database update date and time

nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time = {}

-- Size: Local Update Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_update_date_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was logged, seconds from midnight January 1 1980

nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time = {}

-- Size: Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size = 4

-- Parse: Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.log_time
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.log_time_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Log Time: No Value")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest trade price

nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price = {}

-- Size: Low Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.size = 4

-- Parse: Low Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.parse = TvbRange.int

-- Display: Low Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Index: This field contains the current market index

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index = {}

-- Size: Market Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.size = 4

-- Parse: Market Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.parse = TvbRange.int

-- Display: Market Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.display = function(value)
  return "Market Index: "..value
end

-- Dissect: Market Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Type: This field should contain the value to denote the type of market, • ‘1’ for Normal
-- Market

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type = {}

-- Size: Market Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.size = 2

-- Parse: Market Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.parse = TvbRange.int

-- Display: Market Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.labels = {
  [1] = "Market Type: Normal Market (1)",
  [2] = "Market Type: Odd Lot Market (2)",
  [3] = "Market Type: Spot Market (3)",
  [4] = "Market Type: Auction Market (4)",
  [5] = "Market Type: Call Auction 1 Market (5)",
  [6] = "Market Type: Call Auction 2 Market (6)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Gtc Days

nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days = {}

-- Size: Maximum Gtc Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.size = 2

-- Parse: Maximum Gtc Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.parse = TvbRange.int

-- Display: Maximum Gtc Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.display = function(value)
  return "Maximum Gtc Days: "..value
end

-- Dissect: Maximum Gtc Days
nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.maximum_gtc_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the entire message

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length = {}

-- Size: Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.size = 2

-- Parse: Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Selects the header, report data or trailer record

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type = {}

-- Size: Message Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.size = 1

-- Parse: Message Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.parse = TvbRange.string

-- Display: Message Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.labels = {
  ["H"] = "Message Type: Header (H)",
  ["R"] = "Message Type: Report Data (R)",
  ["D"] = "Message Type: Data (D)",
  ["T"] = "Message Type: Trailer (T)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Fill Aon

nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon = {}

-- Size: Min Fill Aon
nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.size = 4

-- Parse: Min Fill Aon
nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.parse = TvbRange.int

-- Display: Min Fill Aon
nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.display = function(value)
  return "Min Fill Aon: "..value
end

-- Dissect: Min Fill Aon
nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.min_fill_aon, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Closing: Today's closing index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing = {}

-- Size: Mkt Index Closing
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.size = 4

-- Parse: Mkt Index Closing
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.parse = TvbRange.int

-- Display: Mkt Index Closing
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.display = function(value)
  return "Mkt Index Closing: "..value
end

-- Dissect: Mkt Index Closing
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_closing, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index High: Today's high index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high = {}

-- Size: Mkt Index High
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.size = 4

-- Parse: Mkt Index High
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.parse = TvbRange.int

-- Display: Mkt Index High
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.display = function(value)
  return "Mkt Index High: "..value
end

-- Dissect: Mkt Index High
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Low: Today's low index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low = {}

-- Size: Mkt Index Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.size = 4

-- Parse: Mkt Index Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.parse = TvbRange.int

-- Display: Mkt Index Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.display = function(value)
  return "Mkt Index Low: "..value
end

-- Dissect: Mkt Index Low
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Opening: Today's opening index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening = {}

-- Size: Mkt Index Opening
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.size = 4

-- Parse: Mkt Index Opening
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.parse = TvbRange.int

-- Display: Mkt Index Opening
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.display = function(value)
  return "Mkt Index Opening: "..value
end

-- Dissect: Mkt Index Opening
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_opening, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Percent: Percent change today

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent = {}

-- Size: Mkt Index Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.size = 4

-- Parse: Mkt Index Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.parse = TvbRange.int

-- Display: Mkt Index Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.display = function(value)
  return "Mkt Index Percent: "..value
end

-- Dissect: Mkt Index Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Prev Close: Previous day's closing index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close = {}

-- Size: Mkt Index Prev Close
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.size = 4

-- Parse: Mkt Index Prev Close
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.parse = TvbRange.int

-- Display: Mkt Index Prev Close
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.display = function(value)
  return "Mkt Index Prev Close: "..value
end

-- Dissect: Mkt Index Prev Close
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_prev_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Start: Index start value

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start = {}

-- Size: Mkt Index Start
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.size = 4

-- Parse: Mkt Index Start
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.parse = TvbRange.int

-- Display: Mkt Index Start
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.display = function(value)
  return "Mkt Index Start: "..value
end

-- Dissect: Mkt Index Start
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Yr Hi: 52-week high index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi = {}

-- Size: Mkt Index Yr Hi
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.size = 4

-- Parse: Mkt Index Yr Hi
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.parse = TvbRange.int

-- Display: Mkt Index Yr Hi
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.display = function(value)
  return "Mkt Index Yr Hi: "..value
end

-- Dissect: Mkt Index Yr Hi
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_yr_hi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Index Yr Lo: 52-week low index

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo = {}

-- Size: Mkt Index Yr Lo
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.size = 4

-- Parse: Mkt Index Yr Lo
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.parse = TvbRange.int

-- Display: Mkt Index Yr Lo
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.display = function(value)
  return "Mkt Index Yr Lo: "..value
end

-- Dissect: Mkt Index Yr Lo
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_yr_lo, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Maker Min Qty: This field contains the Minimum quantity for the security, Used by Market
-- maker user for market maker order

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty = {}

-- Size: Mkt Maker Min Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.size = 4

-- Parse: Mkt Maker Min Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.parse = TvbRange.int

-- Display: Mkt Maker Min Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.display = function(value)
  return "Mkt Maker Min Qty: "..value
end

-- Dissect: Mkt Maker Min Qty
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_maker_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mkt Maker Spread: This field contains spread value of the security, used by Market maker user to
-- place two-way quotes

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread = {}

-- Size: Mkt Maker Spread
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.size = 4

-- Parse: Mkt Maker Spread
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.parse = TvbRange.int

-- Display: Mkt Maker Spread
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.display = function(value)
  return "Mkt Maker Spread: "..value
end

-- Dissect: Mkt Maker Spread
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_maker_spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mod Cxl By: This field denotes which person has modified or cancelled a particular order

nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by = {}

-- Size: Mod Cxl By
nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.size = 1

-- Parse: Mod Cxl By
nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.parse = TvbRange.string

-- Display: Mod Cxl By
nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.display = function(value)
  return "Mod Cxl By: "..value
end

-- Dissect: Mod Cxl By
nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mod_cxl_by, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modified Cancelled By: Whether the order was modified or cancelled by the trader, the branch
-- manager or the corporate manager

nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by = {}

-- Size: Modified Cancelled By
nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.size = 1

-- Parse: Modified Cancelled By
nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.parse = TvbRange.string

-- Display: Modified Cancelled By
nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.display = function(value)
  return "Modified Cancelled By: "..value
end

-- Dissect: Modified Cancelled By
nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.modified_cancelled_by, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg

nseindia_nsecm_orderentry_nnfdirect_v6_9.msg = {}

-- Size: Msg
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.size = 240

-- Display: Msg
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.display = function(value)
  return "Msg: "..value
end

-- Dissect: Msg
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Length

nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length = {}

-- Size: Msg Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.size = 2

-- Parse: Msg Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.parse = TvbRange.int

-- Display: Msg Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Selects the header, index report or trailer record

nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type = {}

-- Size: Msg Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.size = 1

-- Parse: Msg Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.parse = TvbRange.string

-- Display: Msg Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.labels = {
  ["H"] = "Msg Type: Header (H)",
  ["R"] = "Msg Type: Report (R)",
  ["T"] = "Msg Type: Trailer (T)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name: This field contains the security name

nseindia_nsecm_orderentry_nnfdirect_v6_9.name = {}

-- Size: Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.name.size = 25

-- Display: Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Password: This field should contain the new password entered by the user

nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password = {}

-- Size: New Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.size = 8

-- Display: New Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New Password: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Volume: This field value should be same as that of FillQuantity

nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume = {}

-- Size: New Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.size = 4

-- Parse: New Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.parse = TvbRange.int

-- Display: New Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.display = function(value)
  return "New Volume: "..value
end

-- Dissect: New Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nnf Field: This field should contain a 15 digit a unique identifier for various products deployed
-- as per Exchange circular download ref no

nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field = {}

-- Size: Nnf Field
nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size = 8

-- Parse: Nnf Field
nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.nnf_field, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery End Date: This field contains the date from when physical delivery of share
-- certificates starts after book closure

nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date = {}

-- Size: No Delivery End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_end_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery Start Date: This field contains the date from when physical delivery of share
-- certificates is stopped for book closure

nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_start_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Index Recs: Number of index records in the packet

nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs = {}

-- Size: No Of Index Recs
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.size = 2

-- Parse: No Of Index Recs
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.parse = TvbRange.int

-- Display: No Of Index Recs
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.display = function(value)
  return "No Of Index Recs: "..value
end

-- Dissect: No Of Index Recs
nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.no_of_index_recs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Normal

nseindia_nsecm_orderentry_nnfdirect_v6_9.normal = {}

-- Size: Normal
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.size = 2

-- Parse: Normal
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.parse = TvbRange.int

-- Display: Normal
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.display = function(value)
  return "Normal: "..value
end

-- Dissect: Normal
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Normal Market Status: This field should contain the latest Normal Market status available at TWS

nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status = {}

-- Size: Normal Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.size = 2

-- Parse: Normal Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.parse = TvbRange.int

-- Display: Normal Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.display = function(value)
  return "Normal Market Status: "..value
end

-- Dissect: Normal Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: This field contains the number of markets for which Market Statistics is being
-- sent

nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records = {}

-- Size: Number Of Records
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.size = 2

-- Parse: Number Of Records
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records Long 4: Number of data packets sent in the bhav copy

nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4 = {}

-- Size: Number Of Records Long 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.size = 4

-- Parse: Number Of Records Long 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.parse = TvbRange.int

-- Display: Number Of Records Long 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.display = function(value)
  return "Number Of Records Long 4: "..value
end

-- Dissect: Number Of Records Long 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.number_of_records_long_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Odd Lot Market Status: This field should contain the latest Odd Lot Market status available at
-- TWS

nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status = {}

-- Size: Odd Lot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.size = 2

-- Parse: Odd Lot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.parse = TvbRange.int

-- Display: Odd Lot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.display = function(value)
  return "Odd Lot Market Status: "..value
end

-- Dissect: Odd Lot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.odd_lot_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oddlot

nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot = {}

-- Size: Oddlot
nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.size = 2

-- Parse: Oddlot
nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.parse = TvbRange.int

-- Display: Oddlot
nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.display = function(value)
  return "Oddlot: "..value
end

-- Dissect: Oddlot
nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oddlot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oe Remarks: This field may contain any remarks that the dealer can enter about the order in this
-- field

nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks = {}

-- Size: Oe Remarks
nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.size = 25

-- Display: Oe Remarks
nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.display = function(value)
  return "Oe Remarks: "..value
end

-- Dissect: Oe Remarks
nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oe_remarks, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op Broker Id: This field will always be blank

nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id = {}

-- Size: Op Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size = 5

-- Display: Op Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Op Broker Id: No Value"
  end

  return "Op Broker Id: "..value
end

-- Dissect: Op Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Op Broker Id: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.op_broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op Order Number: This field will always be blank

nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number = {}

-- Size: Op Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.size = 8

-- Parse: Op Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.parse = TvbRange.float

-- Display: Op Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.display = function(value)
  return "Op Order Number: "..string.format("%.0f", value)
end

-- Dissect: Op Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.op_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price: Open price of a security

nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price = {}

-- Size: Open Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.size = 4

-- Parse: Open Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.parse = TvbRange.int

-- Display: Open Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: This field contains an Order Number assigned to the order

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number = {}

-- Size: Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size = 8

-- Parse: Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.parse = TvbRange.float

-- Display: Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty Limit

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit = {}

-- Size: Order Qty Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.size = 8

-- Parse: Order Qty Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.parse = TvbRange.float

-- Display: Order Qty Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.display = function(value)
  return "Order Qty Limit: "..string.format("%.0f", value)
end

-- Dissect: Order Qty Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_qty_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Val Limit: This field should contain Order Limit to be Set in lakhs Valid values: 0 to
-- 9999999.99 This is to be multiplied by (100000*100) before sending to the trading system host 178

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit = {}

-- Size: Order Val Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.size = 8

-- Parse: Order Val Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.parse = TvbRange.float

-- Display: Order Val Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.display = function(value)
  return "Order Val Limit: "..string.format("%.0f", value)
end

-- Dissect: Order Val Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_val_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Vol: This field contains the Original traded volume

nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol = {}

-- Size: Original Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.size = 4

-- Parse: Original Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.parse = TvbRange.int

-- Display: Original Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.display = function(value)
  return "Original Vol: "..value
end

-- Dissect: Original Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.original_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Outage Status: Whether the outage is starting or ending

nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status = {}

-- Size: Outage Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.size = 2

-- Parse: Outage Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.parse = TvbRange.int

-- Display: Outage Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.labels = {
  [0] = "Outage Status: End Of Outage (0)",
  [1] = "Outage Status: Start Of Outage (1)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.labels[value] or "Outage Status: Unknown("..value..")"
end

-- Dissect: Outage Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.outage_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of the entire packet including this field, capped at 1024 bytes

nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length = {}

-- Size: Packet Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.size = 2

-- Parse: Packet Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Sequence Number: Echoed back on responses to order related requests, zero on a non
-- encrypting connection

nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number = {}

-- Size: Packet Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.parse = TvbRange.uint

-- Display: Packet Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Page Indicator: This field is to help the user browse through various pages of information

nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator = {}

-- Size: Page Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.size = 1

-- Parse: Page Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.parse = TvbRange.string

-- Display: Page Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.display = function(value)
  return "Page Indicator: "..value
end

-- Dissect: Page Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.page_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pan: This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall
-- be mandatory for all orders (client / participant / PRO orders)

nseindia_nsecm_orderentry_nnfdirect_v6_9.pan = {}

-- Size: Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size = 10

-- Display: Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Type: Since only exchange can initiate the auction, this field should not be set to
-- ‘I’ for initiator

nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type = {}

-- Size: Participant Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.size = 1

-- Parse: Participant Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.parse = TvbRange.string

-- Display: Participant Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.display = function(value)
  return "Participant Type: "..value
end

-- Dissect: Participant Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.participant_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: This field should contain the password entered by the user

nseindia_nsecm_orderentry_nnfdirect_v6_9.password = {}

-- Size: Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.password.size = 8

-- Display: Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nseindia_nsecm_orderentry_nnfdirect_v6_9.password.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Permitted To Trade: This field contains one of the following values: ‘0’ – Listed ‘1’ – Permitted
-- to trade ‘2’ - BSE listed (BSE exclusive security will be available, however trading on the same
-- will be allowed only in case of outage at BSE) • ‘0’ - Listed • ‘1’ - Permitted to trade • ‘2’ –
-- BSE listed (BSE exclusive security will be available, however trading on the same will be allowed
-- only in case of outage at BSE) This field can have any one of the following value: • ‘0’ - Listed
-- 232

nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade = {}

-- Size: Permitted To Trade
nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.display = function(value)
  return "Permitted To Trade: "..value
end

-- Dissect: Permitted To Trade
nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Port: Port Number given by exchange Port Number given by exchange

nseindia_nsecm_orderentry_nnfdirect_v6_9.port = {}

-- Size: Port
nseindia_nsecm_orderentry_nnfdirect_v6_9.port.size = 4

-- Parse: Port
nseindia_nsecm_orderentry_nnfdirect_v6_9.port.parse = TvbRange.int

-- Display: Port
nseindia_nsecm_orderentry_nnfdirect_v6_9.port.display = function(value)
  return "Port: "..value
end

-- Dissect: Port
nseindia_nsecm_orderentry_nnfdirect_v6_9.port.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.port.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.port.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.port, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Close Price: Previous day's closing price of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price = {}

-- Size: Previous Close Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.size = 4

-- Parse: Previous Close Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.parse = TvbRange.int

-- Display: Previous Close Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.translate = function(raw)
  return raw/100
end

-- Dissect: Previous Close Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: This field should contain the price at which the order is placed

nseindia_nsecm_orderentry_nnfdirect_v6_9.price = {}

-- Size: Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size = 4

-- Parse: Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.price.parse = TvbRange.int

-- Display: Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pro Client: This field should contain one of the following values based on the order entering is
-- on behalf of the broker or a trader

nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client = {}

-- Size: Pro Client
nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size = 2

-- Parse: Pro Client
nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.parse = TvbRange.int

-- Display: Pro Client
nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.display = function(value)
  return "Pro Client: "..value
end

-- Dissect: Pro Client
nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.pro_client, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Re Admission Date: This field contains the date of readmission

nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date = {}

-- Size: Re Admission Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.size = 4

-- Parse: Re Admission Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.re_admission_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: This field contains the reason code for a particular order request rejection or
-- order being frozen

nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code = {}

-- Size: Reason Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size = 2

-- Parse: Reason Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.parse = TvbRange.int

-- Display: Reason Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.display = function(value)
  return "Reason Code: "..value
end

-- Dissect: Reason Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Date: This field contains the date of record changed

nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date = {}

-- Size: Record Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.size = 4

-- Parse: Record Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.parse = TvbRange.int

-- Dissect: Record Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.record_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference: Echo of the value received in the filler or reference field of the order packet

nseindia_nsecm_orderentry_nnfdirect_v6_9.reference = {}

-- Size: Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.size = 4

-- Parse: Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.parse = TvbRange.int

-- Display: Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Registration Checksum: Md5 digest of the registration's message data, which is never encrypted

nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum = {}

-- Size: Registration Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.size = 16

-- Parse: Registration Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.parse = TvbRange.bytes

-- Display: Registration Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.display = function(value)
  return "Registration Checksum: "..value
end

-- Dissect: Registration Checksum
nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.registration_checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.verify_checksums then
    local start = offset
    local computed = digest_md5(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.registration_checksum_incorrect, "Registration Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remaining Vol: This field contains the volume remaining after trade(s)

nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol = {}

-- Size: Remaining Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.size = 4

-- Parse: Remaining Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.parse = TvbRange.int

-- Display: Remaining Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.display = function(value)
  return "Remaining Vol: "..value
end

-- Dissect: Remaining Vol
nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.remaining_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remark: This field contains remarks

nseindia_nsecm_orderentry_nnfdirect_v6_9.remark = {}

-- Size: Remark
nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.size = 25

-- Display: Remark
nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.remark, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Report Date

nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date = {}

-- Size: Report Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.size = 4

-- Parse: Report Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.parse = TvbRange.int

-- Dissect: Report Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_date
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Report Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request For Open Orders: This field should be set to ‘G’ if GTC and GTD orders are to be
-- downloaded

nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders = {}

-- Size: Request For Open Orders
nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.size = 1

-- Parse: Request For Open Orders
nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.parse = TvbRange.string

-- Display: Request For Open Orders
nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.display = function(value)
  return "Request For Open Orders: "..value
end

-- Dissect: Request For Open Orders
nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.request_for_open_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested By: This field indicates which side (Buy/Sell) of the trade is to be modified/cancelled

nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by = {}

-- Size: Requested By
nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.size = 2

-- Parse: Requested By
nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.parse = TvbRange.int

-- Display: Requested By
nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.display = function(value)
  return "Requested By: "..value
end

-- Dissect: Requested By
nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.requested_by, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1 = {}

-- Size: Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10 = {}

-- Size: Reserved 10
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.size = 10

-- Parse: Reserved 10
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 14: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14 = {}

-- Size: Reserved 14
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size = 14

-- Parse: Reserved 14
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16 = {}

-- Size: Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size = 16

-- Parse: Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 19: Reserved

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19 = {}

-- Size: Reserved 19
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size = 19

-- Parse: Reserved 19
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.parse = TvbRange.bytes

-- Display: Reserved 19
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.display = function(value)
  return "Reserved 19: "..value
end

-- Dissect: Reserved 19
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_19, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: This field is reserved for future use

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2 = {}

-- Size: Reserved 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 200: Reserved for future use

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200 = {}

-- Size: Reserved 200
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.size = 200

-- Parse: Reserved 200
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.parse = TvbRange.bytes

-- Display: Reserved 200
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.display = function(value)
  return "Reserved 200: "..value
end

-- Dissect: Reserved 200
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_200, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 24: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24 = {}

-- Size: Reserved 24
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size = 24

-- Parse: Reserved 24
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 25: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25 = {}

-- Size: Reserved 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size = 25

-- Parse: Reserved 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.parse = TvbRange.bytes

-- Display: Reserved 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.display = function(value)
  return "Reserved 25: "..value
end

-- Dissect: Reserved 25
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_25, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 26: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26 = {}

-- Size: Reserved 26
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size = 26

-- Parse: Reserved 26
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.parse = TvbRange.bytes

-- Display: Reserved 26
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.display = function(value)
  return "Reserved 26: "..value
end

-- Dissect: Reserved 26
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_26, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4 = {}

-- Size: Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size = 4

-- Parse: Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 5: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5 = {}

-- Size: Reserved 5
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.size = 5

-- Parse: Reserved 5
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 50: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50 = {}

-- Size: Reserved 50
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size = 50

-- Parse: Reserved 50
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.parse = TvbRange.bytes

-- Display: Reserved 50
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.display = function(value)
  return "Reserved 50: "..value
end

-- Dissect: Reserved 50
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_50, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 51: Reserved

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51 = {}

-- Size: Reserved 51
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size = 51

-- Parse: Reserved 51
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.parse = TvbRange.bytes

-- Display: Reserved 51
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.display = function(value)
  return "Reserved 51: "..value
end

-- Dissect: Reserved 51
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_51, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 52: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52 = {}

-- Size: Reserved 52
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.size = 52

-- Parse: Reserved 52
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 56: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56 = {}

-- Size: Reserved 56
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size = 56

-- Parse: Reserved 56
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.parse = TvbRange.bytes

-- Display: Reserved 56
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.display = function(value)
  return "Reserved 56: "..value
end

-- Dissect: Reserved 56
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_56, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 6: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6 = {}

-- Size: Reserved 6
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.size = 6

-- Parse: Reserved 6
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 60: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60 = {}

-- Size: Reserved 60
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size = 60

-- Parse: Reserved 60
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.parse = TvbRange.bytes

-- Display: Reserved 60
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.display = function(value)
  return "Reserved 60: "..value
end

-- Dissect: Reserved 60
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_60, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 7: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7 = {}

-- Size: Reserved 7
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size = 7

-- Parse: Reserved 7
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8 = {}

-- Size: Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size = 8

-- Parse: Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response Order Number

nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number = {}

-- Size: Response Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.size = 8

-- Parse: Response Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.response_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Default Settlement Period: Default Settlement Period

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period = {}

-- Size: Second Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.size = 2

-- Parse: Second Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.parse = TvbRange.int

-- Display: Second Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.display = function(value)
  return "Second Default Settlement Period: "..value
end

-- Dissect: Second Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_default_settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1 = {}

-- Size: Second Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 16: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16 = {}

-- Size: Second Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size = 16

-- Parse: Second Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.parse = TvbRange.bytes

-- Display: Second Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.display = function(value)
  return "Second Reserved 16: "..value
end

-- Dissect: Second Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 4: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4 = {}

-- Size: Second Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size = 4

-- Parse: Second Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 8: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8 = {}

-- Size: Second Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second User Id: Id of the user

nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id = {}

-- Size: Second User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.size = 4

-- Parse: Second User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.parse = TvbRange.int

-- Display: Second User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.display = function(value)
  return "Second User Id: "..value
end

-- Dissect: Second User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.second_user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Account Number: This field should contain the Account Number of the trade on Sell side

nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number = {}

-- Size: Sell Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.size = 10

-- Display: Sell Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.display = function(value)
  return "Sell Account Number: "..value
end

-- Dissect: Sell Account Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Broker Id

nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id = {}

-- Size: Sell Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.size = 5

-- Display: Sell Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.display = function(value)
  return "Sell Broker Id: "..value
end

-- Dissect: Sell Broker Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Pan: This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)

nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan = {}

-- Size: Sell Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.size = 10

-- Display: Sell Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.display = function(value)
  return "Sell Pan: "..value
end

-- Dissect: Sell Pan
nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sell_pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: This field should be set to numerical zero while sending the request to host

nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number = {}

-- Size: Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size = 8

-- Parse: Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.parse = TvbRange.float

-- Display: Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.display = function(value)
  return "Sequence Number: "..string.format("%.0f", value)
end

-- Dissect: Sequence Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series: Series of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.series = {}

-- Size: Series
nseindia_nsecm_orderentry_nnfdirect_v6_9.series.size = 2

-- Display: Series
nseindia_nsecm_orderentry_nnfdirect_v6_9.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nsecm_orderentry_nnfdirect_v6_9.series.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Key: Session key received in GR_RESPONSE(2401) MS_BOX_SIGN_ON_REQUEST_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key = {}

-- Size: Session Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.size = 8

-- Display: Session Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.display = function(value)
  return "Session Key: "..value
end

-- Dissect: Session Key
nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.session_key, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Period: Settlement period of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period = {}

-- Size: Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.size = 2

-- Parse: Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.parse = TvbRange.int

-- Display: Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Type: This field contains the settlement type

nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type = {}

-- Size: Settlement Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size = 2

-- Parse: Settlement Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.parse = TvbRange.int

-- Display: Settlement Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.display = function(value)
  return "Settlement Type: "..value
end

-- Dissect: Settlement Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlement_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlor: This field contains the ID of the participants who are responsible for settling the
-- trades through the custodians

nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor = {}

-- Size: Settlor
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size = 12

-- Display: Settlor
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.display = function(value)
  return "Settlor: "..value
end

-- Dissect: Settlor
nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.settlor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Show Index: ‘T’ = to use Trimmed-NNF protocol with Total Traded Quantity and Value Data Type
-- Change Note: Only Trimmed-NNF protocol is supported by Direct Interface 167 HEARTBEAT

nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index = {}

-- Size: Show Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.size = 1

-- Parse: Show Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.parse = TvbRange.string

-- Display: Show Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.display = function(value)
  return "Show Index: "..value
end

-- Dissect: Show Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.show_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Solicitor Period: This field contains the default solicitor period for auction

nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period = {}

-- Size: Solicitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size = 2

-- Parse: Solicitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.parse = TvbRange.int

-- Display: Solicitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.display = function(value)
  return "Solicitor Period: "..value
end

-- Dissect: Solicitor Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.solicitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spot

nseindia_nsecm_orderentry_nnfdirect_v6_9.spot = {}

-- Size: Spot
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.size = 2

-- Parse: Spot
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.parse = TvbRange.int

-- Display: Spot
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.display = function(value)
  return "Spot: "..value
end

-- Dissect: Spot
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spot Market Status: This field should contain the latest Spot Market status available at TWS

nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status = {}

-- Size: Spot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.size = 2

-- Parse: Spot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.parse = TvbRange.int

-- Display: Spot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.display = function(value)
  return "Spot Market Status: "..value
end

-- Dissect: Spot Market Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot_market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Static Cryptographic Iv: Static half of the initialisation vector used by the new encryption

nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv = {}

-- Size: Static Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.size = 8

-- Display: Static Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.display = function(value)
  return "Static Cryptographic Iv: "..value
end

-- Dissect: Static Cryptographic Iv
nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.static_cryptographic_iv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Whether the outage is starting or ending

nseindia_nsecm_orderentry_nnfdirect_v6_9.status = {}

-- Size: Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.status.size = 2

-- Parse: Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.status.parse = TvbRange.int

-- Display: Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.status.labels = {
  [1] = "Status: Preopen (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Preopen Extended (4)",
  [6] = "Status: Price Discovery (6)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.status.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nseindia_nsecm_orderentry_nnfdirect_v6_9.status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.status.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Number: Impacted stream number, or 0 when all streams are impacted

nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number = {}

-- Size: Stream Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.size = 2

-- Parse: Stream Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.parse = TvbRange.int

-- Display: Stream Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.display = function(value)
  return "Stream Number: "..value
end

-- Dissect: Stream Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.stream_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Surv Ind: Indicator for security in Surveillance Measure Indicator for security in Surveillance
-- Measure

nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind = {}

-- Size: Surv Ind
nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.size = 2

-- Parse: Surv Ind
nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.parse = TvbRange.int

-- Display: Surv Ind
nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.display = function(value)
  return "Surv Ind: "..value
end

-- Dissect: Surv Ind
nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.surv_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspended: This field specifies whether the security is suspended or not

nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended = {}

-- Size: Suspended
nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size = 1

-- Display: Suspended
nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Suspended: No Value"
  end

  return "Suspended: "..value
end

-- Dissect: Suspended
nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Suspended: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.suspended, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the security

nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol = {}

-- Size: Symbol
nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.size = 10

-- Display: Symbol
nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Terminal Idle Time: This field contains the idle time of the TWS terminal

nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time = {}

-- Size: Terminal Idle Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.size = 2

-- Parse: Terminal Idle Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.parse = TvbRange.int

-- Display: Terminal Idle Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.display = function(value)
  return "Terminal Idle Time: "..value
end

-- Dissect: Terminal Idle Time
nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.terminal_idle_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Default Settlement Period: Default Settlement Period

nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period = {}

-- Size: Third Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.size = 2

-- Parse: Third Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.parse = TvbRange.int

-- Display: Third Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.display = function(value)
  return "Third Default Settlement Period: "..value
end

-- Dissect: Third Default Settlement Period
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_default_settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 1: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1 = {}

-- Size: Third Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.size = 1

-- Parse: Third Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.parse = TvbRange.bytes

-- Display: Third Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.display = function(value)
  return "Third Reserved 1: "..value
end

-- Dissect: Third Reserved 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 16: Reserved for future use 172 173

nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16 = {}

-- Size: Third Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size = 16

-- Parse: Third Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.parse = TvbRange.bytes

-- Display: Third Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.display = function(value)
  return "Third Reserved 16: "..value
end

-- Dissect: Third Reserved 16
nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.third_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size: This field contains the Tick size

nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size = {}

-- Size: Tick Size
nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.size = 4

-- Parse: Tick Size
nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.parse = TvbRange.int

-- Display: Tick Size
nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 1: Time the message arrives at the trading system host

nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1 = {}

-- Size: Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.size = 8

-- Parse: Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.parse = TvbRange.uint64

-- Dissect: Time Stamp 1
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1_utc end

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
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 1 Char: Time the message arrives at the trading system host

nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char = {}

-- Size: Time Stamp 1 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.size = 8

-- Display: Time Stamp 1 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.display = function(value)
  return "Time Stamp 1 Char: "..value
end

-- Dissect: Time Stamp 1 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_1_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Set by the host: the number of the machine the packet comes from on an order entry
-- connection, the stream number on a drop copy one; zero when sent to the host

nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.size = 8

-- Parse: Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.parse = TvbRange.uint64

-- Display: Time Stamp 2
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.display = function(value)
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time stamped at the matching engine, in nanoseconds from January 1 1980 for the
-- transaction codes the appendix lists

nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp = {}

-- Size: Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.size = 8

-- Parse: Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.parse = TvbRange.int64

-- Dissect: Timestamp
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 3 then field = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecm_orderentry_nnfdirect_v6_9.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp 2 Char: Reserved for the host

nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char = {}

-- Size: Timestamp 2 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.size = 1

-- Parse: Timestamp 2 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.parse = TvbRange.string

-- Display: Timestamp 2 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.display = function(value)
  return "Timestamp 2 Char: "..value
end

-- Dissect: Timestamp 2 Char
nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.timestamp_2_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: This field contains the token number of the security being updated

nseindia_nsecm_orderentry_nnfdirect_v6_9.token = {}

-- Size: Token
nseindia_nsecm_orderentry_nnfdirect_v6_9.token.size = 4

-- Parse: Token
nseindia_nsecm_orderentry_nnfdirect_v6_9.token.parse = TvbRange.int

-- Display: Token
nseindia_nsecm_orderentry_nnfdirect_v6_9.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecm_orderentry_nnfdirect_v6_9.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy: Total buy quantity in the auction

nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy = {}

-- Size: Total Buy
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.size = 4

-- Parse: Total Buy
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.parse = TvbRange.int

-- Display: Total Buy
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.display = function(value)
  return "Total Buy: "..value
end

-- Dissect: Total Buy
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Quantity Traded: Total quantity of the security traded today

nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded = {}

-- Size: Total Quantity Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.size = 8

-- Parse: Total Quantity Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.parse = TvbRange.int64

-- Display: Total Quantity Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.display = function(value)
  return "Total Quantity Traded: "..value
end

-- Dissect: Total Quantity Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_quantity_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell: Total sell quantity in the auction

nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell = {}

-- Size: Total Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.size = 4

-- Parse: Total Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.parse = TvbRange.int

-- Display: Total Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.display = function(value)
  return "Total Sell: "..value
end

-- Dissect: Total Sell
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Value Traded: Total value of the securities traded

nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded = {}

-- Size: Total Value Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.size = 8

-- Parse: Total Value Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.parse = TvbRange.float

-- Display: Total Value Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.display = function(value)
  return "Total Value Traded: "..string.format("%.0f", value)
end

-- Dissect: Total Value Traded
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_value_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Vol Remaining: This field specifies the total quantity remaining from the original quantity
-- after trade(s)

nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining = {}

-- Size: Total Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size = 4

-- Parse: Total Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.parse = TvbRange.int

-- Display: Total Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.display = function(value)
  return "Total Vol Remaining: "..value
end

-- Dissect: Total Vol Remaining
nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.total_vol_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: This field should contain the user ID

nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id = {}

-- Size: Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size = 4

-- Parse: Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Name: This field when received from the host contains the user’s name

nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name = {}

-- Size: Trader Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size = 26

-- Display: Trader Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader Name: No Value"
  end

  return "Trader Name: "..value
end

-- Dissect: Trader Name
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trader Name: No Value"
  end

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Num: This field contains the trader’s or user ID

nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num = {}

-- Size: Trader Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.size = 4

-- Parse: Trader Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.parse = TvbRange.int

-- Display: Trader Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.display = function(value)
  return "Trader Num: "..value
end

-- Dissect: Trader Num
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Number: Trader or user ID, set to zero

nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number = {}

-- Size: Trader Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.size = 2

-- Parse: Trader Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.parse = TvbRange.int

-- Display: Trader Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.display = function(value)
  return "Trader Number: "..value
end

-- Dissect: Trader Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trader_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of message sent or received

nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code = {}

-- Size: Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.labels = {
  [20000] = "Transaction Code: Order Entry Request Trimmed Message (20000)",
  [20400] = "Transaction Code: Order Entry Request Trimmed Message (20400)",
  [20040] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20040)",
  [20070] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20070)",
  [20402] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20402)",
  [20404] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20404)",
  [20012] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20012)",
  [20042] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20042)",
  [20072] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20072)",
  [20073] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20073)",
  [20074] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20074)",
  [20075] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20075)",
  [20231] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20231)",
  [20222] = "Transaction Code: Trade Confirmation Trimmed Message (20222)",
  [20401] = "Transaction Code: Quick Acknowledgement Message (20401)",
  [20403] = "Transaction Code: Quick Acknowledgement Message (20403)",
  [20405] = "Transaction Code: Quick Acknowledgement Message (20405)",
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
  [2320] = "Transaction Code: Sign Off Request Message (2320)",
  [5294] = "Transaction Code: Contingency Broadcast Message (5294)",
  [18201] = "Transaction Code: Market Statistics Report Message (18201)",
  [1836] = "Transaction Code: Market Index Report Message (1836)",
  [23506] = "Transaction Code: Heartbeat Message (23506)",
}

nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.display = function(value)
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Id: Transaction Id of the order

nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id = {}

-- Size: Transaction Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.size = 4

-- Parse: Transaction Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.parse = TvbRange.int

-- Display: Transaction Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.transaction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Mod Cxl Bit: This field should contain user’s Trade Cancellation Status to be set

nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit = {}

-- Size: Trd Mod Cxl Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.size = 1

-- Parse: Trd Mod Cxl Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.parse = TvbRange.string

-- Display: Trd Mod Cxl Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.display = function(value)
  return "Trd Mod Cxl Bit: "..value
end

-- Dissect: Trd Mod Cxl Bit
nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trd_mod_cxl_bit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trigger Price: This field is applicable only for a Stop Loss order and should be a multiple of
-- the tick size

nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price = {}

-- Size: Trigger Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.size = 4

-- Parse: Trigger Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.parse = TvbRange.int

-- Display: Trigger Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.display = function(value)
  return "Trigger Price: "..value
end

-- Translate: Trigger Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trigger Price
nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.parse(range)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.translate(raw)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trigger_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: This field should contain User ID of user/broker

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id = {}

-- Size: User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size = 4

-- Parse: User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.parse = TvbRange.int

-- Display: User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Order Buy Value Limit: Buy value limit set for the user

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit = {}

-- Size: User Order Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.size = 8

-- Parse: User Order Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.parse = TvbRange.float

-- Display: User Order Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.display = function(value)
  return "User Order Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Buy Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_buy_value_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Order Sell Value Limit: Sell value limit set for the user

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit = {}

-- Size: User Order Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.size = 8

-- Parse: User Order Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.parse = TvbRange.float

-- Display: User Order Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.display = function(value)
  return "User Order Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Sell Value Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_sell_value_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Type: This field indicates the type of user

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type = {}

-- Size: User Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size = 2

-- Parse: User Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.parse = TvbRange.int

-- Display: User Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.display = function(value)
  return "User Type: "..value
end

-- Dissect: User Type
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version Number: This field should contain the version number of the trading system

nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number = {}

-- Size: Version Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.size = 4

-- Parse: Version Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.parse = TvbRange.int

-- Display: Version Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.version_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vol Filled Today: This field contains the quantity traded today

nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today = {}

-- Size: Vol Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.size = 4

-- Parse: Vol Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.parse = TvbRange.int

-- Display: Vol Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.display = function(value)
  return "Vol Filled Today: "..value
end

-- Dissect: Vol Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.vol_filled_today, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: This field should specify the quantity of the order placed

nseindia_nsecm_orderentry_nnfdirect_v6_9.volume = {}

-- Size: Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size = 4

-- Parse: Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.parse = TvbRange.int

-- Display: Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Filled Today: This field contains the total quantity traded in a day

nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today = {}

-- Size: Volume Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume_filled_today, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Freeze Percent: This field contains the volume freeze percentage

nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent = {}

-- Size: Volume Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.size = 2

-- Parse: Volume Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.parse = TvbRange.int

-- Display: Volume Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.display = function(value)
  return "Volume Freeze Percent: "..value
end

-- Dissect: Volume Freeze Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.volume_freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Percent: This field contains the warning percentage

nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent = {}

-- Size: Warning Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.size = 2

-- Parse: Warning Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.parse = TvbRange.int

-- Display: Warning Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.display = function(value)
  return "Warning Percent: "..value
end

-- Dissect: Warning Percent
nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.warning_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Workstation Number

nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number = {}

-- Size: Workstation Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.size = 14

-- Display: Workstation Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.display = function(value)
  return "Workstation Number: "..value
end

-- Dissect: Workstation Number
nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.workstation_number, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseCm OrderEntry NnfDirect 6.9
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Quick Acknowledgement Message: Immediate acknowledgement of a trimmed order entry, modification
-- or cancellation request, answered on the separate port of the gateway router server

nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message = {}

-- Size: Quick Acknowledgement Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.size

-- Display: Quick Acknowledgement Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quick Acknowledgement Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Timestamp: LONG LONG
  index, timestamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.dissect(buffer, index, packet, parent)

  -- Reference: LONG
  index, reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.reference.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quick Acknowledgement Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.quick_acknowledgement_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Addtnl Order Flags: Flags packed into 1 byte

nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags = {}

-- Size: St Addtnl Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size = 1

-- Parse: St Addtnl Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.parse = TvbRange.le_uint

-- Display: St Addtnl Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is D Qto Cas flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "D Qto Cas"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Addtnl Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.bits = function(range, value, packet, parent)

  -- D Qto Cas: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.d_qto_cas, range, value)

  -- Addtnl Order Flags Reserved: 7 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.addtnl_order_flags_reserved, range, value)
end

-- Dissect: St Addtnl Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.st_addtnl_order_flags, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Sec Info: SEC_INFO

nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info = {}

-- Size: Sec Info
nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.series.size

-- Display: Sec Info
nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nseindia_nsecm_orderentry_nnfdirect_v6_9.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nsecm_orderentry_nnfdirect_v6_9.series.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sec_info, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Order Flags: Flags packed into 2 bytes

nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags = {}

-- Size: St Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size = 2

-- Parse: St Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.display = function(range, value, packet, parent)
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
  -- Is Matched Ind flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Matched Ind"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Mf"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Gtc flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Gtc"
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.bits = function(range, value, packet, parent)

  -- Order Flags Reserved One: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_flags_reserved_one, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.stpc, range, value)

  -- Order Flags Reserved Three: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_flags_reserved_three, range, value)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.preopen, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mf, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.aon, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ioc, range, value)

  -- Gtc: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gtc, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.day, range, value)

  -- On Stop: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.on_stop, range, value)

  -- Mkt: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.ato, range, value)
end

-- Dissect: St Order Flags
nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.st_order_flags, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Confirmation Trimmed Message: Trimmed trade confirmation, sent when an order of a trimmed
-- book type trades

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message = {}

-- Size: Trade Confirmation Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size

-- Display: Trade Confirmation Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Timestamp: LONG LONG
  index, timestamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1 Char: CHAR
  index, time_stamp_1_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1_char.dissect(buffer, index, packet, parent)

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Char: CHAR
  index, timestamp_2_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 51: CHAR
  if show.padding then
    index, reserved_51 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size
  end

  return index
end

-- Dissect: Trade Confirmation Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_confirmation_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modify Cancel Response Trimmed Message: Trimmed response to an order entry, modification or
-- cancellation: a confirmation, a rejection, a price confirmation or an order error

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message = {}

-- Size: Order Modify Cancel Response Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size

-- Display: Order Modify Cancel Response Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Response Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: LONG LONG
  index, time_stamp_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Char: CHAR
  index, timestamp_2_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Second User Id: LONG
  index, second_user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.dissect(buffer, index, packet, parent)

  -- Timestamp: LONG LONG
  index, timestamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 51: CHAR
  if show.padding then
    index, reserved_51 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_51.size
  end

  return index
end

-- Dissect: Order Modify Cancel Response Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_modify_cancel_response_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modify Cancel Request Trimmed Message: Trimmed order modification and cancellation request,
-- and the same structure sent as an immediate acknowledgement request. The body text names it
-- MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message = {}

-- Size: Order Modify Cancel Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size

-- Display: Order Modify Cancel Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: LONG LONG
  index, time_stamp_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Char: CHAR
  index, timestamp_2_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.timestamp_2_char.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Second User Id: LONG
  index, second_user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size
  end

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 19: CHAR
  if show.padding then
    index, reserved_19 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size
  end

  return index
end

-- Dissect: Order Modify Cancel Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_modify_cancel_request_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Good Till Date: This field should contain the number of days for a GTD order

nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date = {}

-- Size: Good Till Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.size = 4

-- Dissect: Good Till Date
nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.dissect = function(buffer, offset, packet, parent)
  local good_till_date_seconds = buffer(offset, 4):int()
  -- Dissect Good Till Date Seconds
  if good_till_date_seconds > 32767 then
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.dissect(buffer, offset, packet, parent)
  end

  -- Dissect Good Till Days
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Order Entry Request Trimmed Message: Trimmed order entry request, and the same structure sent as
-- an immediate acknowledgement request. Chapter 4 directs an order of book type 1, 11 or 12 to this
-- structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000 or 20400

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message = {}

-- Size: Order Entry Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size

-- Display: Order Entry Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_id.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size
  end

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 19: CHAR
  if show.padding then
    index, reserved_19 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_19.size
  end

  return index
end

-- Dissect: Order Entry Request Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_request_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trimmed Message Payload: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload = {}

-- Dispatch: Trimmed Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload.dispatch = {
  [20000] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.dissect,
  [20400] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_request_trimmed_message.dissect,
  [20040] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.dissect,
  [20070] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.dissect,
  [20402] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.dissect,
  [20404] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_request_trimmed_message.dissect,
  [20012] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20042] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20072] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20073] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20074] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20075] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20231] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_modify_cancel_response_trimmed_message.dissect,
  [20222] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_trimmed_message.dissect,
  [20401] = nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.dissect,
  [20403] = nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.dissect,
  [20405] = nseindia_nsecm_orderentry_nnfdirect_v6_9.quick_acknowledgement_message.dissect,
}

-- Dissect: Trimmed Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Trimmed Message: A trimmed structure: its transaction code, then its fields, with no Message
-- Header

nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message = {}

-- Calculate size of: Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size

  -- Calculate runtime size of Trimmed Message Payload field
  local trimmed_message_payload_offset = offset + index
  local trimmed_message_payload_type = buffer(trimmed_message_payload_offset - 2, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload.size(buffer, trimmed_message_payload_offset, trimmed_message_payload_type)

  return index
end

-- Display: Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.dissect(buffer, index, packet, parent)

  -- Trimmed Message Payload: Runtime Type with 5 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Trimmed Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trimmed_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Trailer Body

nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body = {}

-- Size: Report Trailer Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Report Trailer Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Trailer Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records Long 4: LONG
  index, number_of_records_long_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records_long_4.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Report Trailer Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_trailer_body, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mkt Index: MKT_INDEX

nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index = {}

-- Size: Mkt Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.size

-- Display: Mkt Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mkt Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.fields = function(buffer, offset, packet, parent, mkt_index_index)
  local index = offset

  -- Implicit Mkt Index Index
  if mkt_index_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index_index, mkt_index_index)
    tree.set_generated(iteration)
  end

  -- Ind Name: CHAR
  index, ind_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.ind_name.dissect(buffer, index, packet, parent)

  -- Mkt Index Prev Close: LONG
  index, mkt_index_prev_close = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_prev_close.dissect(buffer, index, packet, parent)

  -- Mkt Index Opening: LONG
  index, mkt_index_opening = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_opening.dissect(buffer, index, packet, parent)

  -- Mkt Index High: LONG
  index, mkt_index_high = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_high.dissect(buffer, index, packet, parent)

  -- Mkt Index Low: LONG
  index, mkt_index_low = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_low.dissect(buffer, index, packet, parent)

  -- Mkt Index Closing: LONG
  index, mkt_index_closing = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_closing.dissect(buffer, index, packet, parent)

  -- Mkt Index Percent: LONG
  index, mkt_index_percent = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_percent.dissect(buffer, index, packet, parent)

  -- Mkt Index Yr Hi: LONG
  index, mkt_index_yr_hi = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_hi.dissect(buffer, index, packet, parent)

  -- Mkt Index Yr Lo: LONG
  index, mkt_index_yr_lo = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_yr_lo.dissect(buffer, index, packet, parent)

  -- Mkt Index Start: LONG
  index, mkt_index_start = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mkt Index
nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.dissect = function(buffer, offset, packet, parent, mkt_index_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.mkt_index, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.fields(buffer, offset, packet, parent, mkt_index_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.fields(buffer, offset, packet, parent, mkt_index_index)
  end
end

-----------------------------------------------------------------------
-- Market Index Body

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body = {}

-- Size: Market Index Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.size + 
  7 * nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.size

-- Display: Market Index Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Index Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- No Of Index Recs: SHORT
  index, no_of_index_recs = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_of_index_recs.dissect(buffer, index, packet, parent)

  -- Array Of: Mkt Index
  for mkt_index_index = 1, 7 do
    index, mkt_index = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_index.dissect(buffer, index, packet, parent, mkt_index_index)
  end

  return index
end

-- Dissect: Market Index Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index_body, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Header Body

nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body = {}

-- Size: Report Header Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size

-- Display: Report Header Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Header Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Report Date: LONG
  index, report_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_date.dissect(buffer, index, packet, parent)

  -- User Type: SHORT
  index, user_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Broker Name Char 25: CHAR
  index, broker_name_char_25 = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name_char_25.dissect(buffer, index, packet, parent)

  -- Trader Number: SHORT
  index, trader_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_number.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Report Header Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_header_body, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Report Body: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body = {}

-- Dispatch: Index Report Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body.dispatch = {
  ["H"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.dissect,
  ["R"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_body.dissect,
  ["T"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.dissect,
}

-- Dissect: Index Report Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Market Index Report Message: Index bhav copy header, index records or trailer

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message = {}

-- Calculate size of: Market Index Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.size

  -- Calculate runtime size of Index Report Body field
  local index_report_body_offset = offset + index
  local index_report_body_type = buffer(index_report_body_offset - 1, 1):string()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body.size(buffer, index_report_body_offset, index_report_body_type)

  return index
end

-- Display: Market Index Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Index Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Type: CHAR
  index, msg_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_type.dissect(buffer, index, packet, parent)

  -- Index Report Body: Runtime Type with 3 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.index_report_body.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Market Index Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_index_report_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Statistics Data

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data = {}

-- Size: Market Statistics Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.size

-- Display: Market Statistics Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Statistics Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.fields = function(buffer, offset, packet, parent, market_statistics_data_index)
  local index = offset

  -- Implicit Market Statistics Data Index
  if market_statistics_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_data_index, market_statistics_data_index)
    tree.set_generated(iteration)
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.low_price.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.closing_price.dissect(buffer, index, packet, parent)

  -- Total Quantity Traded: LONG LONG
  index, total_quantity_traded = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_quantity_traded.dissect(buffer, index, packet, parent)

  -- Total Value Traded: DOUBLE
  index, total_value_traded = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_value_traded.dissect(buffer, index, packet, parent)

  -- Previous Close Price: LONG
  index, previous_close_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.previous_close_price.dissect(buffer, index, packet, parent)

  -- Fifty Two Week High: LONG
  index, fifty_two_week_high = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_high.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Low: LONG
  index, fifty_two_week_low = nseindia_nsecm_orderentry_nnfdirect_v6_9.fifty_two_week_low.dissect(buffer, index, packet, parent)

  -- Corporate Action Indicator: CHAR
  index, corporate_action_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.corporate_action_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Statistics Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.dissect = function(buffer, offset, packet, parent, market_statistics_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_data, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.fields(buffer, offset, packet, parent, market_statistics_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.fields(buffer, offset, packet, parent, market_statistics_data_index)
  end
end

-----------------------------------------------------------------------
-- Report Statistics Body

nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body = {}

-- Size: Report Statistics Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.size + 
  7 * nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.size

-- Display: Report Statistics Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Statistics Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Market Statistics Data
  for market_statistics_data_index = 1, 7 do
    index, market_statistics_data = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_data.dissect(buffer, index, packet, parent, market_statistics_data_index)
  end

  return index
end

-- Dissect: Report Statistics Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.report_statistics_body, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Body: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body = {}

-- Dispatch: Report Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body.dispatch = {
  ["H"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_header_body.dissect,
  ["R"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.dissect,
  ["D"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_statistics_body.dissect,
  ["T"] = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_trailer_body.dissect,
}

-- Dissect: Report Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Market Statistics Report Message: Security bhav copy header, market statistics records or trailer

nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message = {}

-- Calculate size of: Market Statistics Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.size

  -- Calculate runtime size of Report Body field
  local report_body_offset = offset + index
  local report_body_type = buffer(report_body_offset - 1, 1):string()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body.size(buffer, report_body_offset, report_body_type)

  return index
end

-- Display: Market Statistics Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Statistics Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_type.dissect(buffer, index, packet, parent)

  -- Report Body: Runtime Type with 3 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.report_body.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Market Statistics Report Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.market_statistics_report_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Contingency Broadcast Message: Signals the start or end of an outage on one or all matching
-- engine streams

nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message = {}

-- Size: Contingency Broadcast Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.size

-- Display: Contingency Broadcast Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contingency Broadcast Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Number: SHORT
  index, stream_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.stream_number.dissect(buffer, index, packet, parent)

  -- Outage Status: SHORT
  index, outage_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.outage_status.dissect(buffer, index, packet, parent)

  -- Reserved 200: CHAR
  if show.padding then
    index, reserved_200 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_200.size
  end

  return index
end

-- Dissect: Contingency Broadcast Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.contingency_broadcast_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Local Database Data: Record body selected by Inner Transaction Code

nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data = {}

-- Display: Local Database Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Local Database Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.fields = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset

  -- Dependency for Data Payload
  local end_of_payload = offset + size_of_local_database_data

  -- Data Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, data_payload = nseindia_nsecm_orderentry_nnfdirect_v6_9.data_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Local Database Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.dissect = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset + size_of_local_database_data

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.local_database_data, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end
    tree.set_len(parent, size_of_local_database_data)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Inner Header: Forty byte header prefacing each downloaded record

nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header = {}

-- Size: Inner Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.size

-- Display: Inner Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inner Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Trader Id: LONG
  index, inner_trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_trader_id.dissect(buffer, index, packet, parent)

  -- Inner Log Time: LONG
  index, inner_log_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_log_time.dissect(buffer, index, packet, parent)

  -- Inner Alpha Char: CHAR
  index, inner_alpha_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_alpha_char.dissect(buffer, index, packet, parent)

  -- Inner Transaction Code: SHORT
  index, inner_transaction_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_transaction_code.dissect(buffer, index, packet, parent)

  -- Inner Error Code: SHORT
  index, inner_error_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_error_code.dissect(buffer, index, packet, parent)

  -- Inner Timestamp: LONG LONG
  index, inner_timestamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_timestamp.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 1: CHAR
  index, inner_time_stamp_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_1.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 2: CHAR
  index, inner_time_stamp_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_time_stamp_2.dissect(buffer, index, packet, parent)

  -- Inner Message Length: SHORT
  index, inner_message_length = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inner Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inner_header, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Update Local Database Data Message: Carries one local database record wrapped in an inner header

nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message = {}

-- Calculate size of: Update Local Database Data Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.size

  -- Parse runtime size of: Local Database Data
  index = index + buffer(offset + index - 42, 2):int()

  return index
end

-- Display: Update Local Database Data Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Data Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Header: Struct of 9 fields
  index, inner_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.inner_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Local Database Data
  index, local_database_data = nseindia_nsecm_orderentry_nnfdirect_v6_9.local_database_data.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Update Local Database Data Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_data_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Secure Box Registration Response Message: The trading system answers a secure box registration

nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_response_message = {}

-- Display: Secure Box Registration Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_response_message.display = function(packet, parent, length)
  return "Secure Box Registration Response Message"
end


-- Dissect: Secure Box Registration Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_response_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_response_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Trailer Record Message: Signals the message download is complete for a stream

nseindia_nsecm_orderentry_nnfdirect_v6_9.trailer_record_message = {}

-- Display: Trailer Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trailer_record_message.display = function(packet, parent, length)
  return "Trailer Record Message"
end


-- Dissect: Trailer Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trailer_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trailer_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Message Record Message: One record of the message download, which carries no body of its own

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_record_message = {}

-- Display: Message Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_record_message.display = function(packet, parent, length)
  return "Message Record Message"
end


-- Dissect: Message Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Header Record Message: Opens the message download for a stream

nseindia_nsecm_orderentry_nnfdirect_v6_9.header_record_message = {}

-- Display: Header Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_record_message.display = function(packet, parent, length)
  return "Header Record Message"
end


-- Dissect: Header Record Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.header_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sign Off Confirmation Message: The trading system confirms the trader is signed off

nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_confirmation_message = {}

-- Display: Sign Off Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_confirmation_message.display = function(packet, parent, length)
  return "Sign Off Confirmation Message"
end


-- Dissect: Sign Off Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_confirmation_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_confirmation_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Trade Modification Cancellation Status Response Message: Sent as TRD_MOD_CXL_STATUS_CHANGE _OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message = {}

-- Size: Trade Modification Cancellation Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Trade Modification Cancellation Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modification Cancellation Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Trade Modification Cancellation Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_modification_cancellation_status_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Limits: USER_LIMITS

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits = {}

-- Size: User Limits
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size

-- Display: User Limits
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Limits
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size
  end

  -- User Order Buy Value Limit: DOUBLE
  index, user_order_buy_value_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size
  end

  -- User Order Sell Value Limit: DOUBLE
  index, user_order_sell_value_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  end

  return index
end

-- Dissect: User Limits
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_limits, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Order Value Limit Update Out Message: Sent as USER_ORDER_LIMIT_UPDATE_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message = {}

-- Size: User Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.size

-- Display: User Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Branch: SHORT
  index, branch = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size
  end

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- User Limits: Struct of 5 fields
  index, user_limits = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_value_limit_update_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Unlock Requested Response Message: Sent as USER_ADDR_UNLOCK_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message = {}

-- Size: User Unlock Requested Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size

-- Display: User Unlock Requested Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Requested Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Unlock Requested Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_requested_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Unlock Approval Rejection Message: Sent as USER_ADDR_UNLOCK_APPROVE_OUT,
-- USER_ADDR_UNLOCK_REJECT_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message = {}

-- Size: User Unlock Approval Rejection Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size

-- Display: User Unlock Approval Rejection Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Approval Rejection Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Unlock Approval Rejection Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_approval_rejection_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Update Local Database Trailer Message: Sent as UPDATE_LOCALDB_TRAILER

nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message = {}

-- Size: Update Local Database Trailer Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size

-- Display: Update Local Database Trailer Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Trailer Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Trailer Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_trailer_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Update Local Database Header Message: Sent as UPDATE_LOCALDB_HEADER

nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message = {}

-- Size: Update Local Database Header Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size

-- Display: Update Local Database Header Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Header Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Header Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_header_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Inquiry Out Message: Sent as TRADE_ERROR, TRADE_CANCEL_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message = {}

-- Size: Trade Inquiry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size

-- Display: Trade Inquiry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Inquiry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size
  end

  -- Buy Broker Id: CHAR
  index, buy_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: CHAR
  index, sell_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Requested By: SHORT
  index, requested_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.dissect(buffer, index, packet, parent)

  -- Buy Account Number: CHAR
  index, buy_account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.dissect(buffer, index, packet, parent)

  -- Sell Account Number: CHAR
  index, sell_account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.dissect(buffer, index, packet, parent)

  -- Buy Pan: CHAR
  index, buy_pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.dissect(buffer, index, packet, parent)

  -- Sell Pan: CHAR
  index, sell_pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.dissect(buffer, index, packet, parent)

  -- Reserved 60: CHAR
  if show.padding then
    index, reserved_60 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size
  end

  return index
end

-- Dissect: Trade Inquiry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_inquiry_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Eligible Indicator: Flags packed into 1 byte

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator = {}

-- Size: Security Eligible Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.size = 1

-- Parse: Security Eligible Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.parse = TvbRange.le_uint

-- Display: Security Eligible Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.display = function(range, value, packet, parent)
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.bits = function(range, value, packet, parent)

  -- Security Eligible Reserved: 5 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_reserved, range, value)

  -- Books Merged: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.books_merged, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.aon, range, value)
end

-- Dissect: Security Eligible Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_indicator, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligible Indicators

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators = {}

-- Size: Security Eligible Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Security Eligible Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Eligible Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Eligible Indicator: Struct of 4 fields
  index, security_eligible_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Security Eligible Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligible_indicators, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Information Message: Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION

nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message = {}

-- Size: System Information Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.size

-- Display: System Information Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Information Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Normal: SHORT
  index, normal = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal.dissect(buffer, index, packet, parent)

  -- Oddlot: SHORT
  index, oddlot = nseindia_nsecm_orderentry_nnfdirect_v6_9.oddlot.dissect(buffer, index, packet, parent)

  -- Spot: SHORT
  index, spot = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot.dissect(buffer, index, packet, parent)

  -- Auction: SHORT
  index, auction = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction.dissect(buffer, index, packet, parent)

  -- Call Auction 1: SHORT
  index, call_auction_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1.dissect(buffer, index, packet, parent)

  -- Call Auction 2: SHORT
  index, call_auction_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2.dissect(buffer, index, packet, parent)

  -- Market Index: LONG
  index, market_index = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index.dissect(buffer, index, packet, parent)

  -- Default Settlement Period: SHORT
  index, default_settlement_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.default_settlement_period.dissect(buffer, index, packet, parent)

  -- Second Default Settlement Period: SHORT
  index, second_default_settlement_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_default_settlement_period.dissect(buffer, index, packet, parent)

  -- Third Default Settlement Period: SHORT
  index, third_default_settlement_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_default_settlement_period.dissect(buffer, index, packet, parent)

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nseindia_nsecm_orderentry_nnfdirect_v6_9.warning_percent.dissect(buffer, index, packet, parent)

  -- Volume Freeze Percent: SHORT
  index, volume_freeze_percent = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_freeze_percent.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Terminal Idle Time: SHORT
  index, terminal_idle_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.terminal_idle_time.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.dissect(buffer, index, packet, parent)

  -- Maximum Gtc Days: SHORT
  index, maximum_gtc_days = nseindia_nsecm_orderentry_nnfdirect_v6_9.maximum_gtc_days.dissect(buffer, index, packet, parent)

  -- Security Eligible Indicators: Struct of 2 fields
  index, security_eligible_indicators = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligible_indicators.dissect(buffer, index, packet, parent)

  -- Disclosed Quantity Percent Allowed: SHORT
  index, disclosed_quantity_percent_allowed = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_quantity_percent_allowed.dissect(buffer, index, packet, parent)

  -- Reserved 6: CHAR
  if show.padding then
    index, reserved_6 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_6.size
  end

  return index
end

-- Dissect: System Information Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.system_information_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broker Eligibility Per Market: Flags packed into 2 bytes

nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market = {}

-- Size: Broker Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.size = 2

-- Parse: Broker Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.parse = TvbRange.uint

-- Display: Broker Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Preopen flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Preopen"
  end
  -- Is Call Auction 2 Market flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Call Auction 2 Market"
  end
  -- Is Call Auction 1 Market flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Call Auction 1 Market"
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

-- Dissect Bit Fields: Broker Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.bits = function(range, value, packet, parent)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.preopen, range, value)

  -- Broker Eligibility Reserved Upper: 7 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_reserved_upper, range, value)

  -- Broker Eligibility Reserved Lower: 2 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_reserved_lower, range, value)

  -- Call Auction 2 Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_2_market, range, value)

  -- Call Auction 1 Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.call_auction_1_market, range, value)

  -- Auction Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_market, range, value)

  -- Spot Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.spot_market, range, value)

  -- Oddlot Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.oddlot_market, range, value)

  -- Normal Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.normal_market, range, value)
end

-- Dissect: Broker Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.broker_eligibility_per_market, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Sign On Response Message: Sent as SIGN_ON_REQUEST_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message = {}

-- Size: Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size

-- Display: Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  end

  -- Password: CHAR
  index, password = nseindia_nsecm_orderentry_nnfdirect_v6_9.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date: LONG
  index, last_password_change_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.dissect(buffer, index, packet, parent)

  -- End Time: LONG
  index, end_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.end_time.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_52.size
  end

  -- User Type: SHORT
  index, user_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size
  end

  -- Broker Status: CHAR
  index, broker_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  end

  -- Broker Eligibility Per Market: Struct of 9 fields
  index, broker_eligibility_per_market = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sign On Request Out Message: Sent as SIGN_OFF_TRADER_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message = {}

-- Size: Sign On Request Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size

-- Display: Sign On Request Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  end

  -- Password: CHAR
  index, password = nseindia_nsecm_orderentry_nnfdirect_v6_9.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date Time: LONG
  index, last_password_change_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.dissect(buffer, index, packet, parent)

  -- Reserved 56: CHAR
  if show.padding then
    index, reserved_56 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size
  end

  -- User Type: SHORT
  index, user_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.dissect(buffer, index, packet, parent)

  -- Workstation Number: CHAR
  index, workstation_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.dissect(buffer, index, packet, parent)

  -- Broker Status: CHAR
  index, broker_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.dissect(buffer, index, packet, parent)

  -- Broker Eligibility Per Market: Struct of 9 fields
  index, broker_eligibility_per_market = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_request_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purpose Indicator: Flags packed into 1 byte

nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator = {}

-- Size: Purpose Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.size = 1

-- Parse: Purpose Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.parse = TvbRange.le_uint

-- Display: Purpose Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.display = function(range, value, packet, parent)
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.bits = function(range, value, packet, parent)

  -- Purpose Reserved: 2 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose_reserved, range, value)

  -- Egm: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.egm, range, value)

  -- Agm: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.agm, range, value)

  -- Interest: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.interest, range, value)

  -- Bonus: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.bonus, range, value)

  -- Rights: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.rights, range, value)

  -- Dividend: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.dividend, range, value)
end

-- Dissect: Purpose Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose_indicator, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Purpose

nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose = {}

-- Size: Purpose
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Purpose
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purpose
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Purpose Indicator: Struct of 7 fields
  index, purpose_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Purpose
nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.purpose, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Eligiblity Indicator: Flags packed into 1 byte

nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator = {}

-- Size: Eligiblity Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.size = 1

-- Parse: Eligiblity Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.parse = TvbRange.le_uint

-- Display: Eligiblity Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Minimum Fill flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Minimum Fill"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Participate In Market Index flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Participate In Market Index"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Eligiblity Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.bits = function(range, value, packet, parent)

  -- Eligibility Reserved: 5 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligibility_reserved, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.aon, range, value)

  -- Participate In Market Index: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.participate_in_market_index, range, value)
end

-- Dissect: Eligiblity Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligiblity_indicator, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Eligiblity Indicators

nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators = {}

-- Size: Eligiblity Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Eligiblity Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eligiblity Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Eligiblity Indicator: Struct of 4 fields
  index, eligiblity_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Eligiblity Indicators
nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligiblity_indicators, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Eligibility Indicator: Flags packed into 1 byte

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator = {}

-- Size: Security Eligibility Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.size = 1

-- Parse: Security Eligibility Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.parse = TvbRange.le_uint

-- Display: Security Eligibility Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.bits = function(range, value, packet, parent)

  -- Security Eligibility Reserved: 7 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligibility_reserved, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Indicator
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.parse(range)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_eligibility_indicator, range, display)

  if show.structs then
    nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Secuirity Eligibility Per Market

nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market = {}

-- Size: Secuirity Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.status.size

-- Display: Secuirity Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secuirity Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.fields = function(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  local index = offset

  -- Implicit Secuirity Eligibility Per Market Index
  if secuirity_eligibility_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secuirity_eligibility_per_market_index, secuirity_eligibility_per_market_index)
    tree.set_generated(iteration)
  end

  -- Security Eligibility Indicator: Struct of 2 fields
  index, security_eligibility_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_eligibility_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Status: SHORT
  index, status = nseindia_nsecm_orderentry_nnfdirect_v6_9.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secuirity Eligibility Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.dissect = function(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secuirity_eligibility_per_market, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.fields(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.fields(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Security Master Change Message: Sent as BCAST_SECURITY_MSTR_CHG

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message = {}

-- Size: Security Master Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.token.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  6 * nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.size

-- Display: Security Master Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Master Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Instrument Type: SHORT
  index, instrument_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.instrument_type.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nseindia_nsecm_orderentry_nnfdirect_v6_9.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nseindia_nsecm_orderentry_nnfdirect_v6_9.issued_capital.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Freeze Percent: SHORT
  index, freeze_percent = nseindia_nsecm_orderentry_nnfdirect_v6_9.freeze_percent.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nseindia_nsecm_orderentry_nnfdirect_v6_9.credit_rating.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Array Of: Secuirity Eligibility Per Market
  for secuirity_eligibility_per_market_index = 1, 6 do
    index, secuirity_eligibility_per_market = nseindia_nsecm_orderentry_nnfdirect_v6_9.secuirity_eligibility_per_market.dissect(buffer, index, packet, parent, secuirity_eligibility_per_market_index)
  end

  -- Surv Ind: SHORT
  index, surv_ind = nseindia_nsecm_orderentry_nnfdirect_v6_9.surv_ind.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nsecm_orderentry_nnfdirect_v6_9.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nsecm_orderentry_nnfdirect_v6_9.tick_size.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nseindia_nsecm_orderentry_nnfdirect_v6_9.name.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.record_date.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- Eligiblity Indicators: Struct of 2 fields
  index, eligiblity_indicators = nseindia_nsecm_orderentry_nnfdirect_v6_9.eligiblity_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Purpose: Struct of 2 fields
  index, purpose = nseindia_nsecm_orderentry_nnfdirect_v6_9.purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nsecm_orderentry_nnfdirect_v6_9.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nseindia_nsecm_orderentry_nnfdirect_v6_9.remark.dissect(buffer, index, packet, parent)

  -- Face Value: LONG
  index, face_value = nseindia_nsecm_orderentry_nnfdirect_v6_9.face_value.dissect(buffer, index, packet, parent)

  -- Isin Number: CHAR
  index, isin_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.isin_number.dissect(buffer, index, packet, parent)

  -- Mkt Maker Spread: LONG
  index, mkt_maker_spread = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_spread.dissect(buffer, index, packet, parent)

  -- Mkt Maker Min Qty: LONG
  index, mkt_maker_min_qty = nseindia_nsecm_orderentry_nnfdirect_v6_9.mkt_maker_min_qty.dissect(buffer, index, packet, parent)

  -- Call Auction 1 Flag: SHORT
  index, call_auction_1_flag = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Master Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_master_change_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Per Market

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market = {}

-- Size: Security Status Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.status.size

-- Display: Security Status Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.fields = function(buffer, offset, packet, parent, security_status_per_market_index)
  local index = offset

  -- Implicit Security Status Per Market Index
  if security_status_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_per_market_index, security_status_per_market_index)
    tree.set_generated(iteration)
  end

  -- Status: SHORT
  index, status = nseindia_nsecm_orderentry_nnfdirect_v6_9.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Per Market
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.dissect = function(buffer, offset, packet, parent, security_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_per_market, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Token And Eligibility

nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility = {}

-- Size: Token And Eligibility
nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.token.size + 
  6 * nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.size

-- Display: Token And Eligibility
nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token_and_eligibility_index, token_and_eligibility_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.dissect(buffer, index, packet, parent)

  -- Array Of: Security Status Per Market
  for security_status_per_market_index = 1, 6 do
    index, security_status_per_market = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_per_market.dissect(buffer, index, packet, parent, security_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.token_and_eligibility, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-----------------------------------------------------------------------
-- Security Status Change Message: Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO

nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message = {}

-- Size: Security Status Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.size + 
  25 * nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.size

-- Display: Security Status Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 25 do
    index, token_and_eligibility = nseindia_nsecm_orderentry_nnfdirect_v6_9.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.security_status_change_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Password Reset Out Message: Sent as RESET_PASSWORD_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message = {}

-- Size: Password Reset Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size

-- Display: Password Reset Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Password Reset Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size
  end

  return index
end

-- Dissect: Password Reset Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password_reset_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Limit Update Out Message: Sent as DEALER_LIMIT_UPDATE_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message = {}

-- Size: Order Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size

-- Display: Order Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Order Qty Limit: DOUBLE
  index, order_qty_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.dissect(buffer, index, packet, parent)

  -- Order Val Limit: DOUBLE
  index, order_val_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  return index
end

-- Dissect: Order Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_limit_update_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Entry Short Message: Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message = {}

-- Size: Order Entry Short Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size

-- Display: Order Entry Short Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Short Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size
  end

  return index
end

-- Dissect: Order Entry Short Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_short_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Entry Out Message: Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT,
-- ORDER_CANCEL_REJECT, and others

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message = {}

-- Size: Order Entry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size

-- Display: Order Entry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  end

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 50: CHAR
  if show.padding then
    index, reserved_50 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size
  end

  return index
end

-- Dissect: Order Entry Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gtd: This field contains the number of days for a GTD Order

nseindia_nsecm_orderentry_nnfdirect_v6_9.gtd = {}

-- Size: Gtd
nseindia_nsecm_orderentry_nnfdirect_v6_9.gtd.size = 4

-- Dissect: Gtd
nseindia_nsecm_orderentry_nnfdirect_v6_9.gtd.dissect = function(buffer, offset, packet, parent)
  local good_till_date_seconds = buffer(offset, 4):int()
  -- Dissect Good Till Date Seconds
  if good_till_date_seconds > 32767 then
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date_seconds.dissect(buffer, offset, packet, parent)
  end

  -- Dissect Good Till Days
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_days.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Trade Confirmation Message: Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION,
-- TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message = {}

-- Size: Trade Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.gtd.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size

-- Display: Trade Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  end

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_1.size
  end

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 50: CHAR
  if show.padding then
    index, reserved_50 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size
  end

  return index
end

-- Dissect: Trade Confirmation Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_confirmation_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Control Message To Trader Message: Sent as CTRL_MSG_TO_TRADER

nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message = {}

-- Size: Control Message To Trader Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.size

-- Display: Control Message To Trader Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message To Trader Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.action_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Msg Length: SHORT
  index, msg_length = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg_length.dissect(buffer, index, packet, parent)

  -- Msg: CHAR
  index, msg = nseindia_nsecm_orderentry_nnfdirect_v6_9.msg.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message To Trader Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.control_message_to_trader_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Encryption Tail: Initialisation vectors used by the new authenticated encryption

nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail = {}

-- Size: New Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.size

-- Display: New Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Static Cryptographic Iv: CHAR
  index, static_cryptographic_iv = nseindia_nsecm_orderentry_nnfdirect_v6_9.static_cryptographic_iv.dissect(buffer, index, packet, parent)

  -- Dynamic Cryptographic Iv: LONG LONG
  index, dynamic_cryptographic_iv = nseindia_nsecm_orderentry_nnfdirect_v6_9.dynamic_cryptographic_iv.dissect(buffer, index, packet, parent)

  -- Cryptographic Additional Key: CHAR
  index, cryptographic_additional_key = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_additional_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.new_encryption_tail, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Existing Encryption Tail: Initialisation vector used by the existing encryption

nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail = {}

-- Size: Existing Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.size

-- Display: Existing Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cryptographic Iv: CHAR
  index, cryptographic_iv = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_iv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Encryption Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.existing_encryption_tail, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cryptographic Payload: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload = {}

-- Dispatch: Cryptographic Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload.dispatch = {
  [124] = nseindia_nsecm_orderentry_nnfdirect_v6_9.existing_encryption_tail.dissect,
  [136] = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_encryption_tail.dissect,
}

-- Dissect: Cryptographic Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Cryptographic Tail: Initialisation vectors, layout selected by Message Length

nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail = {}

-- Calculate size of: Cryptographic Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Cryptographic Payload field
  local cryptographic_payload_offset = offset + index
  local cryptographic_payload_type = buffer(cryptographic_payload_offset - 70, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload.size(buffer, cryptographic_payload_offset, cryptographic_payload_type)

  return index
end

-- Display: Cryptographic Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cryptographic Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 70, 2):int()

  -- Cryptographic Payload: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_payload.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Cryptographic Tail
nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cryptographic_tail, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gateway Router Response Message: Sent as GR_RESPONSE

nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message = {}

-- Calculate size of: Gateway Router Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.port.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.size(buffer, offset + index)

  return index
end

-- Display: Gateway Router Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size
  end

  -- Ip Address: CHAR
  index, ip_address = nseindia_nsecm_orderentry_nnfdirect_v6_9.ip_address.dissect(buffer, index, packet, parent)

  -- Port: LONG
  index, port = nseindia_nsecm_orderentry_nnfdirect_v6_9.port.dissect(buffer, index, packet, parent)

  -- Session Key: CHAR
  index, session_key = nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Key: CHAR
  index, cryptographic_key = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Tail: Struct of 1 fields
  index, cryptographic_tail = nseindia_nsecm_orderentry_nnfdirect_v6_9.cryptographic_tail.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gateway Router Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gateway_router_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Box Sign On Response Message: Sent as BOX_SIGN_ON_REQUEST_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message = {}

-- Size: Box Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.size

-- Display: Box Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  -- Reserved 10: CHAR
  if show.padding then
    index, reserved_10 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_10.size
  end

  return index
end

-- Dissect: Box Sign On Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_on_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Error Response Message: Sent as ERROR_RESPONSE_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message = {}

-- Size: Error Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.size

-- Display: Error Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Error Message: CHAR
  index, error_message = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.error_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel On Logout Status Response Message: Sent as COL_USER_STATUS_CHANGE _OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message = {}

-- Size: Cancel On Logout Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size

-- Display: Cancel On Logout Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel On Logout Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Colo User Bit: CHAR
  index, colo_user_bit = nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  return index
end

-- Dissect: Cancel On Logout Status Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cancel_on_logout_status_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Branch Limit: BRANCH_LIMIT

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit = {}

-- Size: Branch Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size

-- Display: Branch Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Buy Value Limit: DOUBLE
  index, branch_buy_value_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  end

  -- Branch Sell Value Limit: DOUBLE
  index, branch_sell_value_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size
  end

  return index
end

-- Dissect: Branch Limit
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_limit, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Branch Order Value Limit Update Out Message: Sent as BRANCH_ORDER_LIMIT_UPDATE_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message = {}

-- Size: Branch Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.size

-- Display: Branch Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size
  end

  -- Branch: SHORT
  index, branch = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.dissect(buffer, index, packet, parent)

  -- Branch Limit: Struct of 4 fields
  index, branch_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Branch Order Value Limit Update Out Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_order_value_limit_update_out_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Inquirydata

nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata = {}

-- Size: Inquirydata
nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.token.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.size

-- Display: Inquirydata
nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquirydata
nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.fields = function(buffer, offset, packet, parent, inquirydata_index)
  local index = offset

  -- Implicit Inquirydata Index
  if inquirydata_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inquirydata_index, inquirydata_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsecm_orderentry_nnfdirect_v6_9.token.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.initiator_type.dissect(buffer, index, packet, parent)

  -- Total Buy: LONG
  index, total_buy = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_buy.dissect(buffer, index, packet, parent)

  -- Best Buy Price: LONG
  index, best_buy_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_buy_price.dissect(buffer, index, packet, parent)

  -- Total Sell: LONG
  index, total_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_sell.dissect(buffer, index, packet, parent)

  -- Best Sell Price: LONG
  index, best_sell_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.best_sell_price.dissect(buffer, index, packet, parent)

  -- Auctioin Price: LONG
  index, auctioin_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.auctioin_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_quantity.dissect(buffer, index, packet, parent)

  -- Settlement Period: SHORT
  index, settlement_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquirydata
nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.dissect = function(buffer, offset, packet, parent, inquirydata_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.inquirydata, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.fields(buffer, offset, packet, parent, inquirydata_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.fields(buffer, offset, packet, parent, inquirydata_index)
  end
end

-----------------------------------------------------------------------
-- Auction Inquiry Response Message: Sent as AUCTION_INQUIRY_OUT

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message = {}

-- Size: Auction Inquiry Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.size + 
  5 * nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.size

-- Display: Auction Inquiry Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Inquiry Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsecm_orderentry_nnfdirect_v6_9.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Inquirydata
  for inquirydata_index = 1, 5 do
    index, inquirydata = nseindia_nsecm_orderentry_nnfdirect_v6_9.inquirydata.dissect(buffer, index, packet, parent, inquirydata_index)
  end

  return index
end

-- Dissect: Auction Inquiry Response Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_inquiry_response_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Message Payload: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload = {}

-- Dispatch: Server Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.dispatch = {
  [18017] = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_response_message.dissect,
  [5717] = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_out_message.dissect,
  [5791] = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_response_message.dissect,
  [2302] = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_response_message.dissect,
  [23001] = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_response_message.dissect,
  [2401] = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_response_message.dissect,
  [5295] = nseindia_nsecm_orderentry_nnfdirect_v6_9.control_message_to_trader_message.dissect,
  [2212] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect,
  [2222] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect,
  [2282] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect,
  [2286] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect,
  [2287] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_confirmation_message.dissect,
  [2012] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2042] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2061] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2072] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2073] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2074] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2075] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2170] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2231] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [9002] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_out_message.dissect,
  [2001] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.dissect,
  [2071] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_short_message.dissect,
  [5722] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_out_message.dissect,
  [5739] = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_out_message.dissect,
  [18130] = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.dissect,
  [18707] = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_status_change_message.dissect,
  [18720] = nseindia_nsecm_orderentry_nnfdirect_v6_9.security_master_change_message.dissect,
  [5724] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_out_message.dissect,
  [2301] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_response_message.dissect,
  [1601] = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.dissect,
  [7321] = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_message.dissect,
  [2223] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.dissect,
  [5441] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_out_message.dissect,
  [7307] = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_header_message.dissect,
  [7308] = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_trailer_message.dissect,
  [5575] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.dissect,
  [5579] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_approval_rejection_message.dissect,
  [5425] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_requested_response_message.dissect,
  [5720] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_out_message.dissect,
  [5793] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_response_message.dissect,
  [2321] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_confirmation_message.dissect,
  [7011] = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_record_message.dissect,
  [7021] = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_record_message.dissect,
  [7031] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trailer_record_message.dissect,
  [23009] = nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_response_message.dissect,
  [7304] = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_data_message.dissect,
  [5294] = nseindia_nsecm_orderentry_nnfdirect_v6_9.contingency_broadcast_message.dissect,
  [18201] = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_statistics_report_message.dissect,
  [1836] = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_index_report_message.dissect,
}

-- Dissect: Server Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: MESSAGE_HEADER

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header = {}

-- Size: Message Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.size

-- Display: Message Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nseindia_nsecm_orderentry_nnfdirect_v6_9.alpha_char.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.error_code.dissect(buffer, index, packet, parent)

  -- Header Timestamp: LONG LONG
  index, header_timestamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.header_timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: LONG LONG
  index, time_stamp_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_header, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Full Message: A message the exchange sends with a Message Header of its own, as every
-- interactive message has

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message = {}

-- Read runtime size of: Server Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset + 38, 2):int()

  return message_length
end

-- Display: Server Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.fields = function(buffer, offset, packet, parent, size_of_server_full_message)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 33 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.dissect = function(buffer, offset, packet, parent, size_of_server_full_message)
  local size_of_server_full_message = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.size(buffer, offset)
  local index = offset + size_of_server_full_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_full_message, buffer(offset, 0))
    local current = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.fields(buffer, offset, packet, parent, size_of_server_full_message)
    tree.set_len(parent, size_of_server_full_message)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.fields(buffer, offset, packet, parent, size_of_server_full_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Server Message Data: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data = {}

-- Dispatch: Server Message Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data.dispatch = {
  [20012] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20042] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20072] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20073] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20074] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20075] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20231] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20222] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20401] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20403] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20405] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
}

-- Dissect: Server Message Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset, 2):int()
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Server Full Message
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.server_full_message.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Server Session Packet: Every packet the exchange sends after its registration response

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet = {}

-- Calculate size of: Server Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.size

  -- Calculate runtime size of Server Message Data field
  local server_message_data_offset = offset + index
  local server_message_data_type = buffer(server_message_data_offset - 0, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data.size(buffer, server_message_data_offset, server_message_data_type)

  return index
end

-- Display: Server Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.dissect(buffer, index, packet, parent)

  local server_message_data_conversion = true

  local server_message_data_source_buffer = buffer
  local server_message_data_source_index = index
  local server_message_data_encrypted = false
  if server_message_data_conversion then
    local decrypted = aes256_gcm_stream_decrypt(buffer(index, buffer:len() - index), packet, nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt, "cryptographickey", "cryptographiciv")
    if decrypted == nil then
      server_message_data_encrypted = true
      tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_message_data_encrypted, buffer(index, buffer:len() - index))
    else
      buffer = decrypted
      index = 0
    end
  end
  if not server_message_data_encrypted then

    -- Server Message Data: Runtime Type with 2 branches
    index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_data.dissect(buffer, index, packet, parent)
  end

  -- Resume the original buffer after the converted Server Message Data
  if server_message_data_conversion then
    buffer = server_message_data_source_buffer
    index = server_message_data_source_buffer:len()
  end

  return index
end

-- Dissect: Server Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_session_packet, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Registration Packet: Secure Box Registration Response, the exchange's first packet on the
-- connection, never encrypted

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet = {}

-- Calculate size of: Server Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.size

  -- Calculate runtime size of Server Message Payload field
  local server_message_payload_offset = offset + index
  local server_message_payload_type = buffer(server_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.size(buffer, server_message_payload_offset, server_message_payload_type)

  return index
end

-- Display: Server Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 33 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_registration_packet, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Packet Body: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet_body = {}

-- Dispatch: Server Packet Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet_body.dispatch = {
  [23009] = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_registration_packet.dissect,
}

-- Dissect: Server Packet Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Server Session Packet
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.server_session_packet.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Packet Header: Packet Length and Sequence number, the first six bytes of the direct interface's
-- twenty two byte packet header; its last sixteen open each packet body branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header = {}

-- Size: Packet Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.size

-- Display: Packet Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.packet_header, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Direct Packet: One framed interactive message sent by the exchange

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet = {}

-- Display: Server Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.fields = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.dissect(buffer, index, packet, parent)

  -- Server Packet Body: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset + size_of_server_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.server_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_direct_packet)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Direct Packet
local server_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.size then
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

-----------------------------------------------------------------------
-- Server Packet: Nnf direct interface Tcp block of one or more packets sent by the exchange

nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.size + 16 + nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size
end

-- Dissect Server Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Direct Packet
  local end_of_payload = buffer:len()

  -- Server Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_direct_packet = server_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.packet_length_too_small, "Server Direct Packet of "..size_of_server_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_direct_packet):tvb()
      index = nseindia_nsecm_orderentry_nnfdirect_v6_9.server_direct_packet.dissect(frame, index, packet, parent, size_of_server_direct_packet)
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
-- Heartbeat Message: Keeps the interactive connection alive, carrying only the message header

nseindia_nsecm_orderentry_nnfdirect_v6_9.heartbeat_message = {}

-- Display: Heartbeat Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sign Off Request Message: A trader asks the trading system to sign off

nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_request_message = {}

-- Display: Sign Off Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_request_message.display = function(packet, parent, length)
  return "Sign Off Request Message"
end


-- Dissect: Sign Off Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_request_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- System Information Request Message: A trader asks the trading system for its system information

nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_request_message = {}

-- Display: System Information Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_request_message.display = function(packet, parent, length)
  return "System Information Request Message"
end


-- Dissect: System Information Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_request_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- User Order Value Limit Update In Message: Sent as USER_ORDER_LIMIT_UPDATE_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message = {}

-- Size: User Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.size

-- Display: User Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Branch: SHORT
  index, branch = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_26.size
  end

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- User Limits: Struct of 5 fields
  index, user_limits = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_limits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_order_value_limit_update_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Unlock Request Message: Sent as USER_ADDR_UNLOCK_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message = {}

-- Size: User Unlock Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size

-- Display: User Unlock Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size
  end

  return index
end

-- Dissect: User Unlock Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.user_unlock_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Modification Cancellation Status Request Message: Sent as TRD_MOD_CXL_STATUS_CHANGE _IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message = {}

-- Size: Trade Modification Cancellation Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size

-- Display: Trade Modification Cancellation Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modification Cancellation Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nseindia_nsecm_orderentry_nnfdirect_v6_9.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size
  end

  return index
end

-- Dissect: Trade Modification Cancellation Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_modification_cancellation_status_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Update Local Database Request Message: Sent as UPDATE_LOCALDB_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message = {}

-- Size: Update Local Database Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.size

-- Display: Update Local Database Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Security Time: LONG
  index, last_update_security_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_security_time.dissect(buffer, index, packet, parent)

  -- Last Update Participant Time: LONG
  index, last_update_participant_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_update_participant_time.dissect(buffer, index, packet, parent)

  -- Request For Open Orders: CHAR
  index, request_for_open_orders = nseindia_nsecm_orderentry_nnfdirect_v6_9.request_for_open_orders.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Normal Market Status: SHORT
  index, normal_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.normal_market_status.dissect(buffer, index, packet, parent)

  -- Odd Lot Market Status: SHORT
  index, odd_lot_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.odd_lot_market_status.dissect(buffer, index, packet, parent)

  -- Spot Market Status: SHORT
  index, spot_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.spot_market_status.dissect(buffer, index, packet, parent)

  -- Auction Market Status: SHORT
  index, auction_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_market_status.dissect(buffer, index, packet, parent)

  -- Call Auction 1 Market Status: SHORT
  index, call_auction_1_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_1_market_status.dissect(buffer, index, packet, parent)

  -- Call Auction 2 Market Status: SHORT
  index, call_auction_2_market_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.call_auction_2_market_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Update Local Database Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.update_local_database_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Inquiry In Message: Sent as TRADE_CANCEL_IN, TRADE_MOD_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message = {}

-- Size: Trade Inquiry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size

-- Display: Trade Inquiry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Inquiry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.fill_price.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.market_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_volume.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_24.size
  end

  -- Buy Broker Id: CHAR
  index, buy_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: CHAR
  index, sell_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Requested By: SHORT
  index, requested_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.requested_by.dissect(buffer, index, packet, parent)

  -- Buy Account Number: CHAR
  index, buy_account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_account_number.dissect(buffer, index, packet, parent)

  -- Sell Account Number: CHAR
  index, sell_account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_account_number.dissect(buffer, index, packet, parent)

  -- Buy Pan: CHAR
  index, buy_pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_pan.dissect(buffer, index, packet, parent)

  -- Sell Pan: CHAR
  index, sell_pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.sell_pan.dissect(buffer, index, packet, parent)

  -- Reserved 60: CHAR
  if show.padding then
    index, reserved_60 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_60.size
  end

  return index
end

-- Dissect: Trade Inquiry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.trade_inquiry_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sign On Request In Message: Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message = {}

-- Size: Sign On Request In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size

-- Display: Sign On Request In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_8.size
  end

  -- Password: CHAR
  index, password = nseindia_nsecm_orderentry_nnfdirect_v6_9.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nseindia_nsecm_orderentry_nnfdirect_v6_9.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date Time: LONG
  index, last_password_change_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_password_change_date_time.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.version_number.dissect(buffer, index, packet, parent)

  -- Reserved 56: CHAR
  if show.padding then
    index, reserved_56 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_56.size
  end

  -- User Type: SHORT
  index, user_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.dissect(buffer, index, packet, parent)

  -- Workstation Number: CHAR
  index, workstation_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.workstation_number.dissect(buffer, index, packet, parent)

  -- Broker Status: CHAR
  index, broker_status = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nseindia_nsecm_orderentry_nnfdirect_v6_9.show_index.dissect(buffer, index, packet, parent)

  -- Broker Eligibility Per Market: Struct of 9 fields
  index, broker_eligibility_per_market = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_eligibility_per_market.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.sign_on_request_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Password Reset In Message: Sent as RESET_PASSWORD_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message = {}

-- Size: Password Reset In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size

-- Display: Password Reset In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Password Reset In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_14.size
  end

  return index
end

-- Dissect: Password Reset In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.password_reset_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Limit Update In Message: Sent as DEALER_LIMIT_UPDATE_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message = {}

-- Size: Order Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size

-- Display: Order Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Order Qty Limit: DOUBLE
  index, order_qty_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_qty_limit.dissect(buffer, index, packet, parent)

  -- Order Val Limit: DOUBLE
  index, order_val_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_val_limit.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  return index
end

-- Dissect: Order Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_limit_update_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Entry In Message: Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message = {}

-- Size: Order Entry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size

-- Display: Order Entry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nsecm_orderentry_nnfdirect_v6_9.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nseindia_nsecm_orderentry_nnfdirect_v6_9.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecm_orderentry_nnfdirect_v6_9.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nsecm_orderentry_nnfdirect_v6_9.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecm_orderentry_nnfdirect_v6_9.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nsecm_orderentry_nnfdirect_v6_9.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsecm_orderentry_nnfdirect_v6_9.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecm_orderentry_nnfdirect_v6_9.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nseindia_nsecm_orderentry_nnfdirect_v6_9.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsecm_orderentry_nnfdirect_v6_9.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nseindia_nsecm_orderentry_nnfdirect_v6_9.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nseindia_nsecm_orderentry_nnfdirect_v6_9.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nsecm_orderentry_nnfdirect_v6_9.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nsecm_orderentry_nnfdirect_v6_9.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecm_orderentry_nnfdirect_v6_9.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nseindia_nsecm_orderentry_nnfdirect_v6_9.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_4.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecm_orderentry_nnfdirect_v6_9.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecm_orderentry_nnfdirect_v6_9.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.second_reserved_1.size
  end

  -- St Addtnl Order Flags: Struct of 2 fields
  index, st_addtnl_order_flags = nseindia_nsecm_orderentry_nnfdirect_v6_9.st_addtnl_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 50: CHAR
  if show.padding then
    index, reserved_50 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_50.size
  end

  return index
end

-- Dissect: Order Entry In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.order_entry_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gateway Router Request Message: Sent as GR_REQUEST

nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message = {}

-- Size: Gateway Router Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size

-- Display: Gateway Router Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size
  end

  return index
end

-- Dissect: Gateway Router Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.gateway_router_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Box Sign On Request Message: Sent as BOX_SIGN_ON_REQUEST_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message = {}

-- Size: Box Sign On Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.size

-- Display: Box Sign On Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 5: CHAR
  if show.padding then
    index, reserved_5 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_5.size
  end

  -- Session Key: CHAR
  index, session_key = nseindia_nsecm_orderentry_nnfdirect_v6_9.session_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign On Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_on_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Box Sign Off Message: Sent as BOX_SIGN_OFF

nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message = {}

-- Size: Box Sign Off Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size

-- Display: Box Sign Off Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign Off Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign Off Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.box_sign_off_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auction Inquiry Request Message: Sent as AUCTION_INQUIRY_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message = {}

-- Size: Auction Inquiry Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size

-- Display: Auction Inquiry Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Inquiry Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nsecm_orderentry_nnfdirect_v6_9.sec_info.dissect(buffer, index, packet, parent)

  -- Auction No: SHORT
  index, auction_no = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_no.dissect(buffer, index, packet, parent)

  -- Page Indicator: CHAR
  index, page_indicator = nseindia_nsecm_orderentry_nnfdirect_v6_9.page_indicator.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.filler.size
  end

  return index
end

-- Dissect: Auction Inquiry Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.auction_inquiry_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Secure Box Registration Request Message: Sent as SECURE_BOX_REGISTRATION_REQUE

nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message = {}

-- Size: Secure Box Registration Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.size

-- Display: Secure Box Registration Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secure Box Registration Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secure Box Registration Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.secure_box_registration_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Download Request Message: Sent as DOWNLOAD_REQUEST

nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message = {}

-- Size: Message Download Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.size

-- Display: Message Download Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Download Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: DOUBLE
  index, sequence_number = nseindia_nsecm_orderentry_nnfdirect_v6_9.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Download Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.message_download_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel On Logout Status Request Message: Sent as COL_USER_STATUS_CHANGE _IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message = {}

-- Size: Cancel On Logout Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size

-- Display: Cancel On Logout Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel On Logout Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_id.dissect(buffer, index, packet, parent)

  -- Colo User Bit: CHAR
  index, colo_user_bit = nseindia_nsecm_orderentry_nnfdirect_v6_9.colo_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_7.size
  end

  return index
end

-- Dissect: Cancel On Logout Status Request Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.cancel_on_logout_status_request_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Branch Order Value Limit Update In Message: Sent as BRANCH_ORDER_LIMIT_UPDATE_IN

nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message = {}

-- Size: Branch Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.size =
  nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.size + 
  nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.size

-- Display: Branch Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecm_orderentry_nnfdirect_v6_9.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.reserved_25.size
  end

  -- Branch: SHORT
  index, branch = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch.dissect(buffer, index, packet, parent)

  -- Branch Limit: Struct of 4 fields
  index, branch_limit = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Branch Order Value Limit Update In Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.branch_order_value_limit_update_in_message, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Message Payload: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload = {}

-- Dispatch: Client Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.dispatch = {
  [5716] = nseindia_nsecm_orderentry_nnfdirect_v6_9.branch_order_value_limit_update_in_message.dissect,
  [5790] = nseindia_nsecm_orderentry_nnfdirect_v6_9.cancel_on_logout_status_request_message.dissect,
  [7000] = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_download_request_message.dissect,
  [23008] = nseindia_nsecm_orderentry_nnfdirect_v6_9.secure_box_registration_request_message.dissect,
  [18016] = nseindia_nsecm_orderentry_nnfdirect_v6_9.auction_inquiry_request_message.dissect,
  [20322] = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_off_message.dissect,
  [23000] = nseindia_nsecm_orderentry_nnfdirect_v6_9.box_sign_on_request_message.dissect,
  [2400] = nseindia_nsecm_orderentry_nnfdirect_v6_9.gateway_router_request_message.dissect,
  [2000] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.dissect,
  [2040] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.dissect,
  [2062] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.dissect,
  [2070] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_entry_in_message.dissect,
  [5721] = nseindia_nsecm_orderentry_nnfdirect_v6_9.order_limit_update_in_message.dissect,
  [5738] = nseindia_nsecm_orderentry_nnfdirect_v6_9.password_reset_in_message.dissect,
  [2300] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.dissect,
  [5723] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_on_request_in_message.dissect,
  [5440] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.dissect,
  [5445] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_inquiry_in_message.dissect,
  [7300] = nseindia_nsecm_orderentry_nnfdirect_v6_9.update_local_database_request_message.dissect,
  [5792] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trade_modification_cancellation_status_request_message.dissect,
  [5424] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_unlock_request_message.dissect,
  [5719] = nseindia_nsecm_orderentry_nnfdirect_v6_9.user_order_value_limit_update_in_message.dissect,
  [1600] = nseindia_nsecm_orderentry_nnfdirect_v6_9.system_information_request_message.dissect,
  [2320] = nseindia_nsecm_orderentry_nnfdirect_v6_9.sign_off_request_message.dissect,
  [23506] = nseindia_nsecm_orderentry_nnfdirect_v6_9.heartbeat_message.dissect,
}

-- Dissect: Client Message Payload
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Full Message: A message the firm sends with a Message Header of its own, as every
-- interactive message has

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message = {}

-- Read runtime size of: Client Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset + 38, 2):int()

  return message_length
end

-- Display: Client Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.fields = function(buffer, offset, packet, parent, size_of_client_full_message)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 20 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Full Message
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.dissect = function(buffer, offset, packet, parent, size_of_client_full_message)
  local size_of_client_full_message = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.size(buffer, offset)
  local index = offset + size_of_client_full_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_full_message, buffer(offset, 0))
    local current = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.fields(buffer, offset, packet, parent, size_of_client_full_message)
    tree.set_len(parent, size_of_client_full_message)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.fields(buffer, offset, packet, parent, size_of_client_full_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Client Message Data: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data = {}

-- Dispatch: Client Message Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data.dispatch = {
  [20000] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20400] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20040] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20070] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20402] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
  [20404] = nseindia_nsecm_orderentry_nnfdirect_v6_9.trimmed_message.dissect,
}

-- Dissect: Client Message Data
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset, 2):int()
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Client Full Message
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.client_full_message.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Client Session Packet: Every packet the firm sends after its registration

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet = {}

-- Calculate size of: Client Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.size

  -- Calculate runtime size of Client Message Data field
  local client_message_data_offset = offset + index
  local client_message_data_type = buffer(client_message_data_offset - 0, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data.size(buffer, client_message_data_offset, client_message_data_type)

  return index
end

-- Display: Client Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nseindia_nsecm_orderentry_nnfdirect_v6_9.checksum.dissect(buffer, index, packet, parent)

  local client_message_data_conversion = true

  local client_message_data_source_buffer = buffer
  local client_message_data_source_index = index
  local client_message_data_encrypted = false
  if client_message_data_conversion then
    local decrypted = aes256_gcm_stream_decrypt(buffer(index, buffer:len() - index), packet, nseindia_nsecm_orderentry_nnfdirect_v6_9.decrypt, "cryptographickey", "cryptographiciv")
    if decrypted == nil then
      client_message_data_encrypted = true
      tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_message_data_encrypted, buffer(index, buffer:len() - index))
    else
      buffer = decrypted
      index = 0
    end
  end
  if not client_message_data_encrypted then

    -- Client Message Data: Runtime Type with 2 branches
    index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_data.dissect(buffer, index, packet, parent)
  end

  -- Resume the original buffer after the converted Client Message Data
  if client_message_data_conversion then
    buffer = client_message_data_source_buffer
    index = client_message_data_source_buffer:len()
  end

  return index
end

-- Dissect: Client Session Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_session_packet, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Registration Packet: Secure Box Registration Request, the firm's first packet on the
-- connection, never encrypted

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet = {}

-- Calculate size of: Client Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.size

  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.size

  -- Calculate runtime size of Client Message Payload field
  local client_message_payload_offset = offset + index
  local client_message_payload_type = buffer(client_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.size(buffer, client_message_payload_offset, client_message_payload_type)

  return index
end

-- Display: Client Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nseindia_nsecm_orderentry_nnfdirect_v6_9.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 20 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Registration Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_registration_packet, buffer(offset, 0))
    local index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Packet Body: Branch

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet_body = {}

-- Dispatch: Client Packet Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet_body.dispatch = {
  [23008] = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_registration_packet.dissect,
}

-- Dissect: Client Packet Body
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Client Session Packet
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.client_session_packet.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Client Direct Packet: One framed interactive message sent by the firm

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet = {}

-- Display: Client Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.fields = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.dissect(buffer, index, packet, parent)

  -- Client Packet Body: Runtime Type with 2 branches
  index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Direct Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset + size_of_client_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.fields.client_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_direct_packet)
    local display = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Direct Packet
local client_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.size then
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

-----------------------------------------------------------------------
-- Client Packet: Nnf direct interface Tcp block of one or more packets sent by the firm

nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecm_orderentry_nnfdirect_v6_9.packet_header.size + 16 + nseindia_nsecm_orderentry_nnfdirect_v6_9.transaction_code.size
end

-- Dissect Client Packet
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Direct Packet
  local end_of_payload = buffer:len()

  -- Client Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_direct_packet = client_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.experts.packet_length_too_small, "Client Direct Packet of "..size_of_client_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_direct_packet):tvb()
      index = nseindia_nsecm_orderentry_nnfdirect_v6_9.client_direct_packet.dissect(frame, index, packet, parent, size_of_client_direct_packet)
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
function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.init()
  aes256_gcm_stream_reset(nseindia_nsecm_orderentry_nnfdirect_v6_9.key_file)
end

-- Connection roles for NseIndia NseCm OrderEntry NnfDirect 6.9: Client is the initiator, Server is the acceptor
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.role = function(packet, buffer)
  if omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.acceptor_port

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
    if buffer ~= nil and not nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.fingerprint(buffer) and nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.prefs.swap_sides then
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
nseindia_nsecm_orderentry_nnfdirect_v6_9.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for NseIndia NseCm OrderEntry NnfDirect 6.9
function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.name

  local role = nseindia_nsecm_orderentry_nnfdirect_v6_9.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9, buffer(), omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.description, "("..buffer:len().." Bytes)")
    return nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nsecm_orderentry_nnfdirect_v6_9, buffer(), omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.description, "("..buffer:len().." Bytes)")
  return nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.fingerprint = function(buffer)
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

    -- Secure Box Registration Request Message
    if transaction_code == 23008 then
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

    -- Sign Off Request Message
    if transaction_code == 2320 then
      return true
    end

    -- Heartbeat Message
    if transaction_code == 23506 then
      return true
    end

    return false
  end

  -- Client Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Trimmed Message
  if transaction_code == 20000 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20400 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20040 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20070 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20402 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20404 then
    return true
  end

  -- Client Full Message: carries the application messages, which tell this protocol from others sharing the session framing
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

  -- Secure Box Registration Request Message
  if transaction_code == 23008 then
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

  -- Sign Off Request Message
  if transaction_code == 2320 then
    return true
  end

  -- Heartbeat Message
  if transaction_code == 23506 then
    return true
  end



  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.fingerprint = function(buffer)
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

    -- Contingency Broadcast Message
    if transaction_code == 5294 then
      return true
    end

    -- Market Statistics Report Message
    if transaction_code == 18201 then
      return true
    end

    -- Market Index Report Message
    if transaction_code == 1836 then
      return true
    end

    return false
  end

  -- Server Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Trimmed Message
  if transaction_code == 20012 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20042 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20072 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20073 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20074 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20075 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20231 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20222 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20401 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20403 then
    return true
  end

  -- Trimmed Message
  if transaction_code == 20405 then
    return true
  end

  -- Server Full Message: carries the application messages, which tell this protocol from others sharing the session framing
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

  -- Contingency Broadcast Message
  if transaction_code == 5294 then
    return true
  end

  -- Market Statistics Report Message
  if transaction_code == 18201 then
    return true
  end

  -- Market Index Report Message
  if transaction_code == 1836 then
    return true
  end



  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseCm OrderEntry NnfDirect 6.9 (Tcp)
local function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nseindia_nsecm_orderentry_nnfdirect_v6_9.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9
  omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCm OrderEntry NnfDirect 6.9 (Tcp)
local function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nseindia_nsecm_orderentry_nnfdirect_v6_9.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9
  omi_nseindia_nsecm_orderentry_nnfdirect_v6_9.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCm OrderEntry NnfDirect 6.9 (Tcp): apply the heuristic of the sender's connection role
local function omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_heuristic(buffer, packet, parent)
  local role = nseindia_nsecm_orderentry_nnfdirect_v6_9.role(packet)
  local initiator = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_initiator_heuristic
  local acceptor = omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nseindia_nsecm_orderentry_nnfdirect_v6_9.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nseindia_nsecm_orderentry_nnfdirect_v6_9.swap(packet)

  return false
end

-- Register Heuristics for NseIndia NseCm OrderEntry NnfDirect 6.9
omi_nseindia_nsecm_orderentry_nnfdirect_v6_9:register_heuristic("tcp", omi_nseindia_nsecm_orderentry_nnfdirect_v6_9_tcp_heuristic)

-- Register NseIndia NseCm OrderEntry NnfDirect 6.9 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nsecm_orderentry_nnfdirect_v6_9)
