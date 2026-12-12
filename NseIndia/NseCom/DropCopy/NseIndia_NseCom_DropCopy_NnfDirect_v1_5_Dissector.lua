-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseCom DropCopy NnfDirect 1.5 Protocol
local omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5 = Proto("Omi.NseIndia.NseCom.DropCopy.NnfDirect.v1.5", "NseIndia NseCom DropCopy NnfDirect 1.5")

-- Protocol table
local nseindia_nsecom_dropcopy_nnfdirect_v1_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCom DropCopy NnfDirect 1.5 Fields
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.account_num = ProtoField.new("Account Num", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.accountnum", ftypes.STRING, nil, nil, nil, "Account number or client code")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_time_utc = ProtoField.new("Activity Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the activity occurred")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_time = ProtoField.new("Activity Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the activity occurred")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_type = ProtoField.new("Activity Type", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.activitytype", ftypes.STRING, nil, nil, nil, "Type of activity being confirmed")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags = ProtoField.new("Additional Order Flags", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.additionalorderflags", ftypes.STRING, nil, nil, nil, "Further terms attached to the order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags_reserved_1 = ProtoField.new("Additional Order Flags Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.additionalorderflagsreserved1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags_reserved_38 = ProtoField.new("Additional Order Flags Reserved 38", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.additionalorderflagsreserved38", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.algo_id = ProtoField.new("Algo Id", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.algoid", ftypes.INT32, nil, nil, nil, "Algo Id issued by the exchange, zero for a non algo order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.alpha_char = ProtoField.new("Alpha Char", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.aon = ProtoField.new("Aon", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "All or none order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ato = ProtoField.new("Ato", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the opening order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.book_type = ProtoField.new("Book Type", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.booktype", ftypes.INT16, nil, nil, nil, "Book the order belongs to")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.broker_id = ProtoField.new("Broker Id", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.brokerid", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.buy_sell = ProtoField.new("Buy Sell", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.buysell", ftypes.INT16, nil, nil, nil, "Whether the order taking part is a buy or a sell")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ca_level = ProtoField.new("Ca Level", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.calevel", ftypes.INT16, nil, nil, nil, "Corporate action level")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.checksum = ProtoField.new("Checksum", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.checksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the plain message data, or the Gcm authentication tag under the new encryption")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_message_data = ProtoField.new("Client Message Data", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.clientmessagedata", ftypes.STRING, nil, nil, nil, "The message data the firm sends, a Message Header first, as every interactive message has; on an encrypting connection, what is encrypted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_registration_packet = ProtoField.new("Client Registration Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.clientregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Request, the firm's first packet on the connection, never encrypted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_session_packet = ProtoField.new("Client Session Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.clientsessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the firm sends after its registration")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.col = ProtoField.new("Col", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.col", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Collateral order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.contract_desc = ProtoField.new("Contract Desc", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.contractdesc", ftypes.STRING, nil, nil, nil, "CONTRACT_DESC")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.day = ProtoField.new("Day", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Day order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.deleted = ProtoField.new("Deleted", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.deleted", ftypes.STRING, nil, nil, nil, "Whether the give up was deleted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.disclosed_vol = ProtoField.new("Disclosed Vol", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.disclosedvol", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.disclosed_vol_remaining = ProtoField.new("Disclosed Vol Remaining", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.disclosedvolremaining", ftypes.INT32, nil, nil, nil, "Disclosed volume remaining after the trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.error_code = ProtoField.new("Error Code", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.errorcode", ftypes.INT16, nil, nil, nil, "Zero when the request succeeded, otherwise an Error Response follows")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expiry date of the contract")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expiry date of the contract")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fifth_reserved_1 = ProtoField.new("Fifth Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fifthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_number = ProtoField.new("Fill Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fillnumber", ftypes.INT32, nil, nil, nil, "Trade number")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the order traded, to be divided by 100 to get the price in rupees")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_qty = ProtoField.new("Fill Qty", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fillqty", ftypes.INT32, nil, nil, nil, "Traded volume")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_volume = ProtoField.new("Fill Volume", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fillvolume", ftypes.INT32, nil, nil, nil, "Traded volume")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.filler = ProtoField.new("Filler", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.filler", ftypes.BYTES)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fourth_reserved_1 = ProtoField.new("Fourth Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.fourthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.frozen = ProtoField.new("Frozen", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order is frozen for Nse Control to release")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.give_up_trade = ProtoField.new("Give Up Trade", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.giveuptrade", ftypes.STRING, nil, nil, nil, "Whether the trade is a give up")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_flag = ProtoField.new("Giveup Flag", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.giveupflag", ftypes.STRING, nil, nil, nil, "Give up flag")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_date_seconds_utc = ProtoField.new("GoodTillDate", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.goodtilldateseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_date_seconds = ProtoField.new("GoodTillDate", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.goodtilldateseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_days = ProtoField.new("GoodTillDate", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.goodtilldays", ftypes.INT32, nil, nil, nil, "Good till date as a number of days, from two to the maximum days for GTC orders; zero when the order is not good till date")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.gtc = ProtoField.new("Gtc", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Good till cancelled order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.header_timestamp = ProtoField.new("Header Timestamp", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.headertimestamp", ftypes.INT64, nil, nil, nil, "Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the transaction codes listed in the appendix")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.initiated_by_control = ProtoField.new("Initiated By Control", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.initiatedbycontrol", ftypes.STRING, nil, nil, nil, "Whether the give up was initiated by Nse Control")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.instrument_name = ProtoField.new("Instrument Name", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.instrumentname", ftypes.STRING, nil, nil, nil, "Instrument name of the contract")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ioc = ProtoField.new("Ioc", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Immediate or cancel order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.lastactivityreference", ftypes.INT64, nil, nil, nil, "Unique value for the activity, currently in nanoseconds")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_modified_date_time_utc = ProtoField.new("Last Modified Date Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.lastmodifieddatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_modified_date_time = ProtoField.new("Last Modified Date Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.lastmodifieddatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.log_time = ProtoField.new("Log Time", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.market = ProtoField.new("Market", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.matched_ind = ProtoField.new("Matched Ind", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has been matched")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.message_length = ProtoField.new("Message Length", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.messagelength", ftypes.INT16, nil, nil, nil, "Length of the message including the message header, twenty two less than Packet Length")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.mf = ProtoField.new("Mf", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Minimum fill order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.mit = ProtoField.new("Mit", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.mit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Market if touched order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.modified = ProtoField.new("Modified", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has been modified")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.new_volume = ProtoField.new("New Volume", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.newvolume", ftypes.INT32, nil, nil, nil, "Revised volume")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.nnf_field = ProtoField.new("Nnf Field", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.nnffield", ftypes.DOUBLE, nil, nil, nil, "Fifteen digit unique identifier for the product")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_account_number = ProtoField.new("Old Account Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.oldaccountnumber", ftypes.STRING, nil, nil, nil, "Previous account number")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_open_close = ProtoField.new("Old Open Close", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.oldopenclose", ftypes.STRING, nil, nil, nil, "Previous open or close indicator")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_pan = ProtoField.new("Old Pan", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.oldpan", ftypes.STRING, nil, nil, nil, "Previous Permanent Account Number")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_participant = ProtoField.new("Old Participant", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.oldparticipant", ftypes.STRING, nil, nil, nil, "Previous participant's name")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.op_broker_id = ProtoField.new("Op Broker Id", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.opbrokerid", ftypes.STRING, nil, nil, nil, "Trading member Id of the counter party")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.op_order_number = ProtoField.new("Op Order Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.opordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number on the counter party side")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.open_close = ProtoField.new("Open Close", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.openclose", ftypes.STRING, nil, nil, nil, "Whether the trade opens or closes a position")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.option_type = ProtoField.new("Option Type", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.optiontype", ftypes.STRING, nil, nil, nil, "Option type identifier")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.order_number = ProtoField.new("Order Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.ordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number of the order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.original_vol = ProtoField.new("Original Vol", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.originalvol", ftypes.INT32, nil, nil, nil, "Original traded volume")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_length = ProtoField.new("Packet Length", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the entire packet including this field, capped at 1024 bytes")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Echoed back on responses to order related requests, zero on a non encrypting connection")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.pan = ProtoField.new("Pan", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.pan", ftypes.STRING, nil, nil, nil, "Permanent Account Number")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.participant = ProtoField.new("Participant", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.participant", ftypes.STRING, nil, nil, nil, "Participant's name")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.password = ProtoField.new("Password", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.password", ftypes.STRING, nil, nil, nil, "Password entered by the user; alphabet, numbers and special characters are allowed")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.price = ProtoField.new("Price", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.price", ftypes.DOUBLE, nil, nil, nil, "Order price")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reason_code = ProtoField.new("Reason Code", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reasoncode", ftypes.INT16, nil, nil, nil, "Reason code for the give up packet")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.registration_checksum = ProtoField.new("Registration Checksum", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.registrationchecksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the registration's message data, which is never encrypted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.remaining_vol = ProtoField.new("Remaining Vol", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.remainingvol", ftypes.INT32, nil, nil, nil, "Volume remaining after the trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_119 = ProtoField.new("Reserved 119", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved119", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_13 = ProtoField.new("Reserved 13", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved13", ftypes.UINT16, nil, base.DEC, 0x0007, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_16 = ProtoField.new("Reserved 16", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_38 = ProtoField.new("Reserved 38", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved38", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_44 = ProtoField.new("Reserved 44", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved44", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_8 = ProtoField.new("Reserved 8", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.response_order_number = ProtoField.new("Response Order Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.responseordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number of the order taking part in the trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_16 = ProtoField.new("Second Reserved 16", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.secondreserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sequence_number = ProtoField.new("Sequence Number", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.sequencenumber", ftypes.DOUBLE, nil, nil, nil, "Time the last message was received by the user, taken from Time Stamp 1 of the last trade confirmation; zero to retrieve from the beginning of the trading day")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_message_data = ProtoField.new("Server Message Data", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.servermessagedata", ftypes.STRING, nil, nil, nil, "The message data the exchange sends, a Message Header first, as every interactive message has; on an encrypting connection, what is encrypted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_registration_packet = ProtoField.new("Server Registration Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.serverregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Response, the exchange's first packet on the connection, never encrypted")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_session_packet = ProtoField.new("Server Session Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.serversessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the exchange sends after its registration response")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sl = ProtoField.new("Sl", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.sl", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.st_order_flags = ProtoField.new("St Order Flags", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.storderflags", ftypes.STRING, nil, nil, nil, "Terms attached to the order")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Valid strike for an options contract, and -1 for a futures contract")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.symbol = ProtoField.new("Symbol", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the underlying")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.third_reserved_1 = ProtoField.new("Third Reserved 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.thirdreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.third_reserved_16 = ProtoField.new("Third Reserved 16", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.thirdreserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_1_utc = ProtoField.new("Time Stamp 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrived at the trading system host, in jiffies; zero when sent to the host")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_1 = ProtoField.new("Time Stamp 1", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrived at the trading system host, in jiffies; zero when sent to the host")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.timestamp2", ftypes.UINT64, nil, nil, nil, "Set by the host: the number of the machine the packet comes from on an order entry connection, the stream number on a drop copy one; zero when sent to the host")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.token = ProtoField.new("Token", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.token", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_book_type = ProtoField.new("Trade Book Type", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.tradebooktype", ftypes.STRING, nil, nil, nil, "Book the order belongs to")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.traded = ProtoField.new("Traded", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has traded")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.traderid", ftypes.INT32, nil, nil, nil, "User Id of the trader")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trader_num = ProtoField.new("Trader Num", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.tradernum", ftypes.INT32, nil, nil, nil, "Trader or user Id")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.transactioncode", ftypes.INT16, nil, nil, nil, "Type of message sent or received")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.user_id = ProtoField.new("User Id", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.userid", ftypes.INT32, nil, nil, nil, "User Id of the user")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.vol_filled_today = ProtoField.new("Vol Filled Today", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.volfilledtoday", ftypes.INT32, nil, nil, nil, "Quantity traded today")

-- NseIndia NseCom DropCopy NnfDirect 1.5 Framing
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_direct_packet = ProtoField.new("Client Direct Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.clientdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the firm")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_packet = ProtoField.new("Client Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.clientpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the firm")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.message_header = ProtoField.new("Message Header", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.messageheader", ftypes.STRING, nil, nil, nil, "MESSAGE_HEADER")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_header = ProtoField.new("Packet Header", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.packetheader", ftypes.STRING, nil, nil, nil, "Packet Length and Sequence number, the first six bytes of the direct interface's twenty two byte packet header; its last sixteen open each packet body branch")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_direct_packet = ProtoField.new("Server Direct Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.serverdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the exchange")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_packet = ProtoField.new("Server Packet", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.serverpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the exchange")

-- NseIndia NseCom DropCopy 1.5 Application Messages
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.dc_download_request_message = ProtoField.new("Dc Download Request Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.dcdownloadrequestmessage", ftypes.STRING, nil, nil, nil, "Requests the trade download for one stream, named in the first byte of Alpha Char, from the time given in Sequence Number")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_app_confirm_tm_message = ProtoField.new("Giveup App Confirm Tm Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.giveupappconfirmtmmessage", ftypes.STRING, nil, nil, nil, "Approves a give up")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_rej_confirm_tm_message = ProtoField.new("Giveup Rej Confirm Tm Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.giveuprejconfirmtmmessage", ftypes.STRING, nil, nil, nil, "Rejects a give up")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sign_on_out_message = ProtoField.new("Sign On Out Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.signonoutmessage", ftypes.STRING, nil, nil, nil, "Confirms the logon. Alpha Char carries the number of streams the drop copy feed is sent from, one download request being needed per stream. On an error the same transaction code carries the Error Response layout instead, distinguished only by a non zero Error Code")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.signon_in_message = ProtoField.new("Signon In Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.signoninmessage", ftypes.STRING, nil, nil, nil, "Logs the user on to the drop copy feed")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_cancel_confirm_message = ProtoField.new("Trade Cancel Confirm Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.tradecancelconfirmmessage", ftypes.STRING, nil, nil, nil, "Confirms the cancellation of a trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_cancel_reject_message = ProtoField.new("Trade Cancel Reject Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.tradecancelrejectmessage", ftypes.STRING, nil, nil, nil, "Rejects a trade cancellation")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_confirmation_message = ProtoField.new("Trade Confirmation Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.tradeconfirmationmessage", ftypes.STRING, nil, nil, nil, "Confirms a trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_modify_confirm_message = ProtoField.new("Trade Modify Confirm Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.trademodifyconfirmmessage", ftypes.STRING, nil, nil, nil, "Confirms the modification of a trade")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_modify_reject_message = ProtoField.new("Trade Modify Reject Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.trademodifyrejectmessage", ftypes.STRING, nil, nil, nil, "Rejects a trade modification")

-- NseIndia NseCom DropCopy 1.5 Session Messages
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nseindia.nsecom.dropcopy.nnfdirect.v1.5.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Keeps the connection alive during periods of inactivity")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.undecoded = ProtoExpert.new("nseindia.nsecom.dropcopy.nnfdirect.v1.5.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.trailing_bytes = ProtoExpert.new("nseindia.nsecom.dropcopy.nnfdirect.v1.5.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.packet_length_too_small = ProtoExpert.new("nseindia.nsecom.dropcopy.nnfdirect.v1.5.packetlengthtoosmall", "Packet Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.checksum_incorrect = ProtoExpert.new("nseindia.nsecom.dropcopy.nnfdirect.v1.5.checksumincorrect", "Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.registration_checksum_incorrect = ProtoExpert.new("nseindia.nsecom.dropcopy.nnfdirect.v1.5.registrationchecksumincorrect", "Registration Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- NseIndia NseCom DropCopy NnfDirect 1.5 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset = 0

-- Checksums are verified only where the reader asks
nseindia_nsecom_dropcopy_nnfdirect_v1_5.verify_checksums = false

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

-- NseIndia NseCom DropCopy NnfDirect 1.5 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false

-- Register NseIndia NseCom DropCopy NnfDirect 1.5 Show Options
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_application_messages
  end
  if show.headers ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_headers then
    show.headers = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_headers
  end
  if show.padding ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_padding then
    show.padding = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_structs then
    show.structs = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.show_structs
  end
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.timestamp_format then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset = 0

  if hours then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset = -nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset
  end
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.verify_checksums ~= omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.verify_checksums then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.verify_checksums = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.verify_checksums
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
-- NseIndia NseCom DropCopy NnfDirect 1.5 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account Num: Account number or client code

nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num = {}

-- Size: Account Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size = 10

-- Display: Account Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.display = function(value)
  return "Account Num: "..value
end

-- Dissect: Account Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.account_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Time: Time the activity occurred

nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time = {}

-- Size: Activity Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size = 4

-- Parse: Activity Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_time
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Type: Type of activity being confirmed

nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type = {}

-- Size: Activity Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size = 2

-- Display: Activity Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.labels = {
  ["B"] = "Activity Type: Buy (B)",
  ["S"] = "Activity Type: Sell (S)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.labels[value] or "Activity Type: Unknown("..value..")"
end

-- Dissect: Activity Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.activity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Id: Algo Id issued by the exchange, zero for a non algo order

nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id = {}

-- Size: Algo Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size = 4

-- Parse: Algo Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.parse = TvbRange.int

-- Display: Algo Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.algo_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alpha Char: First two characters of Symbol when the message carries one

nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char = {}

-- Size: Alpha Char
nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.size = 2

-- Display: Alpha Char
nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: Book the order belongs to

nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type = {}

-- Size: Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.size = 2

-- Parse: Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Mit Order (3)",
  [4] = "Book Type: Negotiated Order Not Used (4)",
  [5] = "Book Type: Odd Lot Order Not Used (5)",
  [6] = "Book Type: Spot Order Not Used (6)",
  [7] = "Book Type: Auction Order Not Used (7)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: Trading member Id

nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id = {}

-- Size: Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size = 5

-- Display: Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.display = function(value)
  return "Broker Id: "..value
end

-- Dissect: Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell: Whether the order taking part is a buy or a sell

nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell = {}

-- Size: Buy Sell
nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size = 2

-- Parse: Buy Sell
nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.parse = TvbRange.int

-- Display: Buy Sell
nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.labels = {
  [1] = "Buy Sell: Buy Order (1)",
  [2] = "Buy Sell: Sell Order (2)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.labels[value] or "Buy Sell: Unknown("..value..")"
end

-- Dissect: Buy Sell
nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.buy_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ca Level: Corporate action level

nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level = {}

-- Size: Ca Level
nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.size = 2

-- Parse: Ca Level
nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.parse = TvbRange.int

-- Display: Ca Level
nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.display = function(value)
  return "Ca Level: "..value
end

-- Dissect: Ca Level
nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ca_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Checksum: Md5 digest of the plain message data, or the Gcm authentication tag under the new
-- encryption

nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum = {}

-- Size: Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.size = 16

-- Parse: Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.parse = TvbRange.bytes

-- Display: Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.display = function(value)
  return "Checksum: "..value
end

-- Dissect: Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.verify_checksums then
    local start = offset
    local computed = digest_md5(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.checksum_incorrect, "Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deleted: Whether the give up was deleted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted = {}

-- Size: Deleted
nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.size = 1

-- Parse: Deleted
nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.parse = TvbRange.string

-- Display: Deleted
nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.display = function(value)
  return "Deleted: "..value
end

-- Dissect: Deleted
nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.deleted, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol: Quantity disclosed to the market

nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol = {}

-- Size: Disclosed Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size = 4

-- Parse: Disclosed Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.parse = TvbRange.int

-- Display: Disclosed Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.display = function(value)
  return "Disclosed Vol: "..value
end

-- Dissect: Disclosed Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.disclosed_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol Remaining: Disclosed volume remaining after the trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining = {}

-- Size: Disclosed Vol Remaining
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size = 4

-- Parse: Disclosed Vol Remaining
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.parse = TvbRange.int

-- Display: Disclosed Vol Remaining
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.display = function(value)
  return "Disclosed Vol Remaining: "..value
end

-- Dissect: Disclosed Vol Remaining
nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.disclosed_vol_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Zero when the request succeeded, otherwise an Error Response follows

nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code = {}

-- Size: Error Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.size = 2

-- Parse: Error Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Error Code: No Error"
  end

  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Expiry date of the contract

nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date = {}

-- Size: Expiry Date
nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.expiry_date
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifth Reserved 1: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1 = {}

-- Size: Fifth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size = 1

-- Parse: Fifth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.parse = TvbRange.bytes

-- Display: Fifth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.display = function(value)
  return "Fifth Reserved 1: "..value
end

-- Dissect: Fifth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fifth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Number: Trade number

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number = {}

-- Size: Fill Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size = 4

-- Parse: Fill Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.parse = TvbRange.int

-- Display: Fill Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: Price at which the order traded, to be divided by 100 to get the price in rupees

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price = {}

-- Size: Fill Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size = 4

-- Parse: Fill Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.parse(range)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.translate(raw)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Qty: Traded volume

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty = {}

-- Size: Fill Qty
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size = 4

-- Parse: Fill Qty
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.parse = TvbRange.int

-- Display: Fill Qty
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.display = function(value)
  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Volume: Traded volume

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume = {}

-- Size: Fill Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.size = 4

-- Parse: Fill Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.parse = TvbRange.int

-- Display: Fill Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.display = function(value)
  return "Fill Volume: "..value
end

-- Dissect: Fill Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fill_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler

nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler = {}

-- Size: Filler
nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size = 1

-- Parse: Filler
nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fourth Reserved 1: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1 = {}

-- Size: Fourth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size = 1

-- Parse: Fourth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.parse = TvbRange.bytes

-- Display: Fourth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.display = function(value)
  return "Fourth Reserved 1: "..value
end

-- Dissect: Fourth Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.fourth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Give Up Trade: Whether the trade is a give up

nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade = {}

-- Size: Give Up Trade
nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size = 1

-- Parse: Give Up Trade
nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.parse = TvbRange.string

-- Display: Give Up Trade
nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.display = function(value)
  return "Give Up Trade: "..value
end

-- Dissect: Give Up Trade
nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.give_up_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Giveup Flag

nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag = {}

-- Size: Giveup Flag
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.size = 1

-- Parse: Giveup Flag
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.parse = TvbRange.string

-- Display: Giveup Flag
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.display = function(value)
  return "Giveup Flag: "..value
end

-- Dissect: Giveup Flag
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Date Seconds: Good till date as an absolute date, in seconds since midnight January 1,
-- 1980

nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds = {}

-- Size: Good Till Date Seconds
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.size = 4

-- Parse: Good Till Date Seconds
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.parse = TvbRange.int

-- Dissect: Good Till Date Seconds
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_date_seconds
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_date_seconds_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("GoodTillDate: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Days: Good till date as a number of days, from two to the maximum days for GTC orders;
-- zero when the order is not good till date

nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days = {}

-- Size: Good Till Days
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.size = 4

-- Parse: Good Till Days
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.parse = TvbRange.int

-- Display: Good Till Days
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "GoodTillDate: Not Good Till Date"
  end

  return "GoodTillDate: "..value
end

-- Dissect: Good Till Days
nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.good_till_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Header Timestamp: Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the
-- transaction codes listed in the appendix

nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp = {}

-- Size: Header Timestamp
nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.size = 8

-- Parse: Header Timestamp
nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.parse = TvbRange.int64

-- Display: Header Timestamp
nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.display = function(value)
  return "Header Timestamp: "..value
end

-- Dissect: Header Timestamp
nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.header_timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiated By Control: Whether the give up was initiated by Nse Control

nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control = {}

-- Size: Initiated By Control
nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.size = 1

-- Parse: Initiated By Control
nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.parse = TvbRange.string

-- Display: Initiated By Control
nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.display = function(value)
  return "Initiated By Control: "..value
end

-- Dissect: Initiated By Control
nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.initiated_by_control, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Name: Instrument name of the contract

nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name = {}

-- Size: Instrument Name
nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.size = 6

-- Display: Instrument Name
nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Activity Reference: Unique value for the activity, currently in nanoseconds

nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference = {}

-- Size: Last Activity Reference
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Modified Date Time: Time the order was last modified

nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time = {}

-- Size: Last Modified Date Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.size = 4

-- Parse: Last Modified Date Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.parse = TvbRange.int

-- Dissect: Last Modified Date Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_modified_date_time
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.last_modified_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was generated by the trading system

nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time = {}

-- Size: Log Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.size = 4

-- Parse: Log Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.log_time
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.log_time_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Log Time: No Value")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the message including the message header, twenty two less than Packet
-- Length

nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length = {}

-- Size: Message Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.size = 2

-- Parse: Message Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Volume: Revised volume

nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume = {}

-- Size: New Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size = 4

-- Parse: New Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.parse = TvbRange.int

-- Display: New Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.display = function(value)
  return "New Volume: "..value
end

-- Dissect: New Volume
nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.new_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nnf Field: Fifteen digit unique identifier for the product

nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field = {}

-- Size: Nnf Field
nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size = 8

-- Parse: Nnf Field
nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.nnf_field, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Old Account Number: Previous account number

nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number = {}

-- Size: Old Account Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size = 10

-- Display: Old Account Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.display = function(value)
  return "Old Account Number: "..value
end

-- Dissect: Old Account Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Old Open Close: Previous open or close indicator

nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close = {}

-- Size: Old Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size = 1

-- Parse: Old Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.parse = TvbRange.string

-- Display: Old Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.display = function(value)
  return "Old Open Close: "..value
end

-- Dissect: Old Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Old Pan: Previous Permanent Account Number

nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan = {}

-- Size: Old Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size = 10

-- Display: Old Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.display = function(value)
  return "Old Pan: "..value
end

-- Dissect: Old Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Old Participant: Previous participant's name

nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant = {}

-- Size: Old Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size = 12

-- Display: Old Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.display = function(value)
  return "Old Participant: "..value
end

-- Dissect: Old Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.old_participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op Broker Id: Trading member Id of the counter party

nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id = {}

-- Size: Op Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size = 5

-- Display: Op Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.display = function(value)
  return "Op Broker Id: "..value
end

-- Dissect: Op Broker Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.op_broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op Order Number: Order number on the counter party side

nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number = {}

-- Size: Op Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size = 8

-- Parse: Op Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.parse = TvbRange.float

-- Display: Op Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.display = function(value)
  return "Op Order Number: "..string.format("%.0f", value)
end

-- Dissect: Op Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.op_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Close: Whether the trade opens or closes a position

nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close = {}

-- Size: Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size = 1

-- Parse: Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.parse = TvbRange.string

-- Display: Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.labels = {
  ["O"] = "Open Close: Open (O)",
  ["C"] = "Open Close: Close (C)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Type: Option type identifier

nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type = {}

-- Size: Option Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.size = 2

-- Display: Option Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.labels = {
  ["CE"] = "Option Type: Call Option (CE)",
  ["PE"] = "Option Type: Put Option (PE)",
  ["XX"] = "Option Type: Futures Contract (XX)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.option_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: Order number of the order

nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number = {}

-- Size: Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.size = 8

-- Parse: Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.parse = TvbRange.float

-- Display: Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Vol: Original traded volume

nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol = {}

-- Size: Original Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size = 4

-- Parse: Original Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.parse = TvbRange.int

-- Display: Original Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.display = function(value)
  return "Original Vol: "..value
end

-- Dissect: Original Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.original_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of the entire packet including this field, capped at 1024 bytes

nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length = {}

-- Size: Packet Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.size = 2

-- Parse: Packet Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Sequence Number: Echoed back on responses to order related requests, zero on a non
-- encrypting connection

nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number = {}

-- Size: Packet Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.parse = TvbRange.uint

-- Display: Packet Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pan: Permanent Account Number

nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan = {}

-- Size: Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size = 10

-- Display: Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant: Participant's name

nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant = {}

-- Size: Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size = 12

-- Display: Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Password entered by the user; alphabet, numbers and special characters are allowed

nseindia_nsecom_dropcopy_nnfdirect_v1_5.password = {}

-- Size: Password
nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.size = 8

-- Display: Password
nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Order price

nseindia_nsecom_dropcopy_nnfdirect_v1_5.price = {}

-- Size: Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size = 4

-- Parse: Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.parse = TvbRange.int

-- Display: Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.parse(range)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.translate(raw)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: Reason code for the give up packet

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code = {}

-- Size: Reason Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.size = 2

-- Parse: Reason Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.parse = TvbRange.int

-- Display: Reason Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.display = function(value)
  return "Reason Code: "..value
end

-- Dissect: Reason Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Registration Checksum: Md5 digest of the registration's message data, which is never encrypted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum = {}

-- Size: Registration Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.size = 16

-- Parse: Registration Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.parse = TvbRange.bytes

-- Display: Registration Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.display = function(value)
  return "Registration Checksum: "..value
end

-- Dissect: Registration Checksum
nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.registration_checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.verify_checksums then
    local start = offset
    local computed = digest_md5(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.registration_checksum_incorrect, "Registration Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remaining Vol: Volume remaining after the trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol = {}

-- Size: Remaining Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size = 4

-- Parse: Remaining Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.parse = TvbRange.int

-- Display: Remaining Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.display = function(value)
  return "Remaining Vol: "..value
end

-- Dissect: Remaining Vol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.remaining_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1 = {}

-- Size: Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 119: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119 = {}

-- Size: Reserved 119
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size = 119

-- Parse: Reserved 119
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.parse = TvbRange.bytes

-- Display: Reserved 119
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.display = function(value)
  return "Reserved 119: "..value
end

-- Dissect: Reserved 119
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_119, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16 = {}

-- Size: Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size = 16

-- Parse: Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2 = {}

-- Size: Reserved 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 38: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38 = {}

-- Size: Reserved 38
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size = 38

-- Parse: Reserved 38
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.parse = TvbRange.bytes

-- Display: Reserved 38
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.display = function(value)
  return "Reserved 38: "..value
end

-- Dissect: Reserved 38
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_38, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 44: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44 = {}

-- Size: Reserved 44
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size = 44

-- Parse: Reserved 44
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.parse = TvbRange.bytes

-- Display: Reserved 44
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.display = function(value)
  return "Reserved 44: "..value
end

-- Dissect: Reserved 44
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_44, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8 = {}

-- Size: Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size = 8

-- Parse: Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response Order Number: Order number of the order taking part in the trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number = {}

-- Size: Response Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size = 8

-- Parse: Response Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.response_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1 = {}

-- Size: Second Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 16: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16 = {}

-- Size: Second Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size = 16

-- Parse: Second Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.parse = TvbRange.bytes

-- Display: Second Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.display = function(value)
  return "Second Reserved 16: "..value
end

-- Dissect: Second Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 8: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8 = {}

-- Size: Second Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Time the last message was received by the user, taken from Time Stamp 1 of the
-- last trade confirmation; zero to retrieve from the beginning of the trading day

nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number = {}

-- Size: Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.size = 8

-- Parse: Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.parse = TvbRange.float

-- Display: Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.display = function(value)
  return "Sequence Number: "..string.format("%.0f", value)
end

-- Dissect: Sequence Number
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Valid strike for an options contract, and -1 for a futures contract

nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price = {}

-- Size: Strike Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.size = 4

-- Parse: Strike Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.parse = TvbRange.int

-- Display: Strike Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == -1 then
    return "Strike Price: Futures Contract"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == -1 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Strike Price
nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.parse(range)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.translate(raw)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the underlying

nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol = {}

-- Size: Symbol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.size = 10

-- Display: Symbol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 1: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1 = {}

-- Size: Third Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size = 1

-- Parse: Third Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.parse = TvbRange.bytes

-- Display: Third Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.display = function(value)
  return "Third Reserved 1: "..value
end

-- Dissect: Third Reserved 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.third_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 16: Reserved

nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16 = {}

-- Size: Third Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size = 16

-- Parse: Third Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.parse = TvbRange.bytes

-- Display: Third Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.display = function(value)
  return "Third Reserved 16: "..value
end

-- Dissect: Third Reserved 16
nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.parse(range):tohex(false, " ")
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.third_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 1: Time the message arrived at the trading system host, in jiffies; zero when sent to
-- the host

nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1 = {}

-- Size: Time Stamp 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.size = 8

-- Parse: Time Stamp 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.parse = TvbRange.uint64

-- Dissect: Time Stamp 1
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_1
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 3 then field = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_1_utc end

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
  if nseindia_nsecom_dropcopy_nnfdirect_v1_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_dropcopy_nnfdirect_v1_5.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Set by the host: the number of the machine the packet comes from on an order entry
-- connection, the stream number on a drop copy one; zero when sent to the host

nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.size = 8

-- Parse: Time Stamp 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.parse = TvbRange.uint64

-- Display: Time Stamp 2
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.display = function(value)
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
nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Token number of the contract

nseindia_nsecom_dropcopy_nnfdirect_v1_5.token = {}

-- Size: Token
nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size = 4

-- Parse: Token
nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.parse = TvbRange.int

-- Display: Token
nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Book Type: Book the order belongs to

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type = {}

-- Size: Trade Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size = 1

-- Parse: Trade Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.parse = TvbRange.string

-- Display: Trade Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.display = function(value)
  return "Trade Book Type: "..value
end

-- Dissect: Trade Book Type
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: User Id of the trader

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id = {}

-- Size: Trader Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.size = 4

-- Parse: Trader Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Num: Trader or user Id

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num = {}

-- Size: Trader Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size = 4

-- Parse: Trader Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.parse = TvbRange.int

-- Display: Trader Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.display = function(value)
  return "Trader Num: "..value
end

-- Dissect: Trader Num
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trader_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of message sent or received

nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code = {}

-- Size: Transaction Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.labels = {
  [2300] = "Transaction Code: Signon In Message (2300)",
  [2301] = "Transaction Code: Sign On Out Message (2301)",
  [23506] = "Transaction Code: Heartbeat Message (23506)",
  [8000] = "Transaction Code: Dc Download Request Message (8000)",
  [2222] = "Transaction Code: Trade Confirmation Message (2222)",
  [2282] = "Transaction Code: Trade Cancel Confirm Message (2282)",
  [2286] = "Transaction Code: Trade Cancel Reject Message (2286)",
  [2287] = "Transaction Code: Trade Modify Confirm Message (2287)",
  [2288] = "Transaction Code: Trade Modify Reject Message (2288)",
  [4506] = "Transaction Code: Giveup App Confirm Tm Message (4506)",
  [4507] = "Transaction Code: Giveup Rej Confirm Tm Message (4507)",
}

nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.display = function(value)
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: User Id of the user

nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id = {}

-- Size: User Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.size = 4

-- Parse: User Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.parse = TvbRange.int

-- Display: User Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vol Filled Today: Quantity traded today

nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today = {}

-- Size: Vol Filled Today
nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size = 4

-- Parse: Vol Filled Today
nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.parse = TvbRange.int

-- Display: Vol Filled Today
nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.display = function(value)
  return "Vol Filled Today: "..value
end

-- Dissect: Vol Filled Today
nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.vol_filled_today, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseCom DropCopy NnfDirect 1.5
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Giveup Rej Confirm Tm Message: Rejects a give up

nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message = {}

-- Size: Giveup Rej Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size

-- Display: Giveup Rej Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Giveup Rej Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size
  end

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.dissect(buffer, index, packet, parent)

  -- Last Modified Date Time: LONG
  index, last_modified_date_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.dissect(buffer, index, packet, parent)

  -- Initiated By Control: CHAR
  index, initiated_by_control = nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Giveup Flag: CHAR
  index, giveup_flag = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.dissect(buffer, index, packet, parent)

  -- Deleted: CHAR
  index, deleted = nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  return index
end

-- Dissect: Giveup Rej Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_rej_confirm_tm_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Giveup App Confirm Tm Message: Approves a give up

nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message = {}

-- Size: Giveup App Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size

-- Display: Giveup App Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Giveup App Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reason_code.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.order_number.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_volume.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.filler.size
  end

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.book_type.dissect(buffer, index, packet, parent)

  -- Last Modified Date Time: LONG
  index, last_modified_date_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_modified_date_time.dissect(buffer, index, packet, parent)

  -- Initiated By Control: CHAR
  index, initiated_by_control = nseindia_nsecom_dropcopy_nnfdirect_v1_5.initiated_by_control.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Giveup Flag: CHAR
  index, giveup_flag = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_flag.dissect(buffer, index, packet, parent)

  -- Deleted: CHAR
  index, deleted = nseindia_nsecom_dropcopy_nnfdirect_v1_5.deleted.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  return index
end

-- Dissect: Giveup App Confirm Tm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.giveup_app_confirm_tm_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Additional Order Flags: Further terms attached to the order

nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags = {}

-- Size: Additional Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size = 1

-- Parse: Additional Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.parse = TvbRange.le_uint

-- Display: Additional Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Col flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Col"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Additional Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.bits = function(range, value, packet, parent)

  -- Additional Order Flags Reserved 1: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags_reserved_1, range, value)

  -- Col: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.col, range, value)

  -- Additional Order Flags Reserved 38: 6 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags_reserved_38, range, value)
end

-- Dissect: Additional Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.additional_order_flags, range, display)

  if show.structs then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Contract Desc: CONTRACT_DESC

nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc = {}

-- Size: Contract Desc
nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.size

-- Display: Contract Desc
nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Desc
nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsecom_dropcopy_nnfdirect_v1_5.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsecom_dropcopy_nnfdirect_v1_5.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsecom_dropcopy_nnfdirect_v1_5.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Desc
nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.contract_desc, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gtd: Date until when the GTD order is retained in the system, as an absolute date in seconds from
-- midnight 1 January 1980, and no later than the contract's expiry date

nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd = {}

-- Size: Gtd
nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size = 4

-- Dissect: Gtd
nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect = function(buffer, offset, packet, parent)
  local good_till_date_seconds = buffer(offset, 4):int()
  -- Dissect Good Till Date Seconds
  if good_till_date_seconds > 32767 then
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_date_seconds.dissect(buffer, offset, packet, parent)
  end

  -- Dissect Good Till Days
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.good_till_days.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- St Order Flags: Terms attached to the order

nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags = {}

-- Size: St Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size = 2

-- Parse: St Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.display = function(range, value, packet, parent)
  local flags = {}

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
nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.bits = function(range, value, packet, parent)

  -- Reserved 13: 3 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.reserved_13, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.mf, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.aon, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ioc, range, value)

  -- Gtc: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.gtc, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.day, range, value)

  -- Mit: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.mit, range, value)

  -- Sl: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sl, range, value)

  -- Market: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.market, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.ato, range, value)
end

-- Dissect: St Order Flags
nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.parse(range)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.st_order_flags, range, display)

  if show.structs then
    nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Modify Reject Message: Rejects a trade modification

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message = {}

-- Size: Trade Modify Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size

-- Display: Trade Modify Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modify Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 14 fields
  index, st_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  end

  -- New Volume: LONG
  index, new_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect(buffer, index, packet, parent)

  -- Old Account Number: CHAR
  index, old_account_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 3 fields
  index, additional_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  end

  -- Give Up Trade: CHAR
  index, give_up_trade = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect(buffer, index, packet, parent)

  -- Reserved 44: CHAR
  if show.padding then
    index, reserved_44 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  end

  return index
end

-- Dissect: Trade Modify Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_modify_reject_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Modify Confirm Message: Confirms the modification of a trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message = {}

-- Size: Trade Modify Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size

-- Display: Trade Modify Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modify Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 14 fields
  index, st_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  end

  -- New Volume: LONG
  index, new_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect(buffer, index, packet, parent)

  -- Old Account Number: CHAR
  index, old_account_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 3 fields
  index, additional_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  end

  -- Give Up Trade: CHAR
  index, give_up_trade = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect(buffer, index, packet, parent)

  -- Reserved 44: CHAR
  if show.padding then
    index, reserved_44 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  end

  return index
end

-- Dissect: Trade Modify Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_modify_confirm_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Reject Message: Rejects a trade cancellation

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message = {}

-- Size: Trade Cancel Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size

-- Display: Trade Cancel Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 14 fields
  index, st_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  end

  -- New Volume: LONG
  index, new_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect(buffer, index, packet, parent)

  -- Old Account Number: CHAR
  index, old_account_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 3 fields
  index, additional_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  end

  -- Give Up Trade: CHAR
  index, give_up_trade = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect(buffer, index, packet, parent)

  -- Reserved 44: CHAR
  if show.padding then
    index, reserved_44 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  end

  return index
end

-- Dissect: Trade Cancel Reject Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_cancel_reject_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Confirm Message: Confirms the cancellation of a trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message = {}

-- Size: Trade Cancel Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size

-- Display: Trade Cancel Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 14 fields
  index, st_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  end

  -- New Volume: LONG
  index, new_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect(buffer, index, packet, parent)

  -- Old Account Number: CHAR
  index, old_account_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 3 fields
  index, additional_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  end

  -- Give Up Trade: CHAR
  index, give_up_trade = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect(buffer, index, packet, parent)

  -- Reserved 44: CHAR
  if show.padding then
    index, reserved_44 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  end

  return index
end

-- Dissect: Trade Cancel Confirm Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_cancel_confirm_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Confirmation Message: Confirms a trade

nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message = {}

-- Size: Trade Confirmation Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size

-- Display: Trade Confirmation Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nsecom_dropcopy_nnfdirect_v1_5.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nsecom_dropcopy_nnfdirect_v1_5.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nsecom_dropcopy_nnfdirect_v1_5.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nsecom_dropcopy_nnfdirect_v1_5.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 14 fields
  index, st_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nsecom_dropcopy_nnfdirect_v1_5.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.op_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nseindia_nsecom_dropcopy_nnfdirect_v1_5.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nseindia_nsecom_dropcopy_nnfdirect_v1_5.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_1.size
  end

  -- New Volume: LONG
  index, new_volume = nseindia_nsecom_dropcopy_nnfdirect_v1_5.new_volume.dissect(buffer, index, packet, parent)

  -- Old Account Number: CHAR
  index, old_account_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 3 fields
  index, additional_order_flags = nseindia_nsecom_dropcopy_nnfdirect_v1_5.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fourth_reserved_1.size
  end

  -- Give Up Trade: CHAR
  index, give_up_trade = nseindia_nsecom_dropcopy_nnfdirect_v1_5.give_up_trade.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.fifth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nseindia_nsecom_dropcopy_nnfdirect_v1_5.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsecom_dropcopy_nnfdirect_v1_5.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsecom_dropcopy_nnfdirect_v1_5.nnf_field.dissect(buffer, index, packet, parent)

  -- Reserved 44: CHAR
  if show.padding then
    index, reserved_44 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_44.size
  end

  return index
end

-- Dissect: Trade Confirmation Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.trade_confirmation_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sign On Out Message: Confirms the logon. Alpha Char carries the number of streams the drop copy
-- feed is sent from, one download request being needed per stream. On an error the same transaction
-- code carries the Error Response layout instead, distinguished only by a non zero Error Code

nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message = {}

-- Size: Sign On Out Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size

-- Display: Sign On Out Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Out Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size
  end

  -- Password: CHAR
  index, password = nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size
  end

  -- Reserved 38: CHAR
  if show.padding then
    index, reserved_38 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size
  end

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 119: CHAR
  if show.padding then
    index, reserved_119 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size
  end

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Out Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.sign_on_out_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Message Payload: Branch

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload = {}

-- Dispatch: Server Message Payload
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.dispatch = {
  [2301] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sign_on_out_message.dissect,
  [2222] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_confirmation_message.dissect,
  [2282] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_confirm_message.dissect,
  [2286] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_cancel_reject_message.dissect,
  [2287] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_confirm_message.dissect,
  [2288] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trade_modify_reject_message.dissect,
  [4506] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_app_confirm_tm_message.dissect,
  [4507] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.giveup_rej_confirm_tm_message.dissect,
}

-- Dissect: Server Message Payload
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: MESSAGE_HEADER

nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header = {}

-- Size: Message Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.size

-- Display: Message Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nseindia_nsecom_dropcopy_nnfdirect_v1_5.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nseindia_nsecom_dropcopy_nnfdirect_v1_5.alpha_char.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.trader_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsecom_dropcopy_nnfdirect_v1_5.error_code.dissect(buffer, index, packet, parent)

  -- Header Timestamp: LONG LONG
  index, header_timestamp = nseindia_nsecom_dropcopy_nnfdirect_v1_5.header_timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: CHAR
  index, time_stamp_1 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.message_header, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Message Data: The message data the exchange sends, a Message Header first, as every
-- interactive message has; on an encrypting connection, what is encrypted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data = {}

-- Calculate size of: Server Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.size

  -- Calculate runtime size of Server Message Payload field
  local server_message_payload_offset = offset + index
  local server_message_payload_type = buffer(server_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.size(buffer, server_message_payload_offset, server_message_payload_type)

  return index
end

-- Display: Server Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 8 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_message_data, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Session Packet: Every packet the exchange sends after its registration response

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet = {}

-- Calculate size of: Server Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.size

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.size(buffer, offset + index)

  return index
end

-- Display: Server Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.dissect(buffer, index, packet, parent)

  -- Server Message Data: Struct of 2 fields
  index, server_message_data = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_session_packet, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Registration Packet: Secure Box Registration Response, the exchange's first packet on the
-- connection, never encrypted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet = {}

-- Calculate size of: Server Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.size

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.size

  -- Calculate runtime size of Server Message Payload field
  local server_message_payload_offset = offset + index
  local server_message_payload_type = buffer(server_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.size(buffer, server_message_payload_offset, server_message_payload_type)

  return index
end

-- Display: Server Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 8 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_registration_packet, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Packet Body: Branch

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet_body = {}

-- Dispatch: Server Packet Body
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet_body.dispatch = {
  [23009] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_registration_packet.dissect,
}

-- Dissect: Server Packet Body
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Server Session Packet
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_session_packet.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Packet Header: Packet Length and Sequence number, the first six bytes of the direct interface's
-- twenty two byte packet header; its last sixteen open each packet body branch

nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header = {}

-- Size: Packet Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.size

-- Display: Packet Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.packet_header, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Direct Packet: One framed interactive message sent by the exchange

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet = {}

-- Display: Server Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.fields = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.dissect(buffer, index, packet, parent)

  -- Server Packet Body: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset + size_of_server_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.server_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_direct_packet)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Direct Packet
local server_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.size then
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

nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.size + 16 + nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.size
end

-- Dissect Server Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Direct Packet
  local end_of_payload = buffer:len()

  -- Server Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_direct_packet = server_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.packet_length_too_small, "Server Direct Packet of "..size_of_server_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_direct_packet):tvb()
      index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_direct_packet.dissect(frame, index, packet, parent, size_of_server_direct_packet)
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
-- Dc Download Request Message: Requests the trade download for one stream, named in the first byte
-- of Alpha Char, from the time given in Sequence Number

nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message = {}

-- Size: Dc Download Request Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.size

-- Display: Dc Download Request Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Download Request Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: DOUBLE
  index, sequence_number = nseindia_nsecom_dropcopy_nnfdirect_v1_5.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Download Request Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.dc_download_request_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Keeps the connection alive during periods of inactivity

nseindia_nsecom_dropcopy_nnfdirect_v1_5.heartbeat_message = {}

-- Display: Heartbeat Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Signon In Message: Logs the user on to the drop copy feed

nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message = {}

-- Size: Signon In Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.size =
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size + 
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size

-- Display: Signon In Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Signon In Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_8.size
  end

  -- Password: CHAR
  index, password = nseindia_nsecom_dropcopy_nnfdirect_v1_5.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_8.size
  end

  -- Reserved 38: CHAR
  if show.padding then
    index, reserved_38 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_38.size
  end

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsecom_dropcopy_nnfdirect_v1_5.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 119: CHAR
  if show.padding then
    index, reserved_119 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_119.size
  end

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.third_reserved_16.size
  end

  return index
end

-- Dissect: Signon In Message
nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.signon_in_message, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Message Payload: Branch

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload = {}

-- Dispatch: Client Message Payload
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.dispatch = {
  [2300] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.signon_in_message.dissect,
  [23506] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.heartbeat_message.dissect,
  [8000] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.dc_download_request_message.dissect,
}

-- Dissect: Client Message Payload
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Message Data: The message data the firm sends, a Message Header first, as every
-- interactive message has; on an encrypting connection, what is encrypted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data = {}

-- Calculate size of: Client Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.size

  -- Calculate runtime size of Client Message Payload field
  local client_message_payload_offset = offset + index
  local client_message_payload_type = buffer(client_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.size(buffer, client_message_payload_offset, client_message_payload_type)

  return index
end

-- Display: Client Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 3 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Message Data
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_message_data, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Session Packet: Every packet the firm sends after its registration

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet = {}

-- Calculate size of: Client Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.size

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.size(buffer, offset + index)

  return index
end

-- Display: Client Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nseindia_nsecom_dropcopy_nnfdirect_v1_5.checksum.dissect(buffer, index, packet, parent)

  -- Client Message Data: Struct of 2 fields
  index, client_message_data = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Session Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_session_packet, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Registration Packet: Secure Box Registration Request, the firm's first packet on the
-- connection, never encrypted

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet = {}

-- Calculate size of: Client Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.size

  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.size

  -- Calculate runtime size of Client Message Payload field
  local client_message_payload_offset = offset + index
  local client_message_payload_type = buffer(client_message_payload_offset - 40, 2):int()
  index = index + nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.size(buffer, client_message_payload_offset, client_message_payload_type)

  return index
end

-- Display: Client Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nseindia_nsecom_dropcopy_nnfdirect_v1_5.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 3 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Registration Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_registration_packet, buffer(offset, 0))
    local index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Packet Body: Branch

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet_body = {}

-- Dispatch: Client Packet Body
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet_body.dispatch = {
  [23008] = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_registration_packet.dissect,
}

-- Dissect: Client Packet Body
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Client Session Packet
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_session_packet.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Client Direct Packet: One framed interactive message sent by the firm

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet = {}

-- Display: Client Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.fields = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.dissect(buffer, index, packet, parent)

  -- Client Packet Body: Runtime Type with 2 branches
  index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Direct Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset + size_of_client_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.fields.client_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_direct_packet)
    local display = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Direct Packet
local client_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.size then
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

nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_dropcopy_nnfdirect_v1_5.packet_header.size + 16 + nseindia_nsecom_dropcopy_nnfdirect_v1_5.transaction_code.size
end

-- Dissect Client Packet
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Direct Packet
  local end_of_payload = buffer:len()

  -- Client Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_direct_packet = client_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.experts.packet_length_too_small, "Client Direct Packet of "..size_of_client_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_direct_packet):tvb()
      index = nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_direct_packet.dissect(frame, index, packet, parent, size_of_client_direct_packet)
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
function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.init()
end

-- Connection roles for NseIndia NseCom DropCopy NnfDirect 1.5: Client is the initiator, Server is the acceptor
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
nseindia_nsecom_dropcopy_nnfdirect_v1_5.role = function(packet, buffer)
  if omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.acceptor_port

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
    if buffer ~= nil and not nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.fingerprint(buffer) and nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.prefs.swap_sides then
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
nseindia_nsecom_dropcopy_nnfdirect_v1_5.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for NseIndia NseCom DropCopy NnfDirect 1.5
function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.name

  local role = nseindia_nsecom_dropcopy_nnfdirect_v1_5.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5, buffer(), omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.description, "("..buffer:len().." Bytes)")
    return nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5, buffer(), omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.description, "("..buffer:len().." Bytes)")
  return nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.fingerprint = function(buffer)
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

    -- Signon In Message
    if transaction_code == 2300 then
      return true
    end

    -- Heartbeat Message
    if transaction_code == 23506 then
      return true
    end

    -- Dc Download Request Message
    if transaction_code == 8000 then
      return true
    end

    return false
  end

  -- Client Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Signon In Message
  if transaction_code == 2300 then
    return true
  end

  -- Heartbeat Message
  if transaction_code == 23506 then
    return true
  end

  -- Dc Download Request Message
  if transaction_code == 8000 then
    return true
  end


  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.fingerprint = function(buffer)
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

    -- Sign On Out Message
    if transaction_code == 2301 then
      return true
    end

    -- Trade Confirmation Message
    if transaction_code == 2222 then
      return true
    end

    -- Trade Cancel Confirm Message
    if transaction_code == 2282 then
      return true
    end

    -- Trade Cancel Reject Message
    if transaction_code == 2286 then
      return true
    end

    -- Trade Modify Confirm Message
    if transaction_code == 2287 then
      return true
    end

    -- Trade Modify Reject Message
    if transaction_code == 2288 then
      return true
    end

    -- Giveup App Confirm Tm Message
    if transaction_code == 4506 then
      return true
    end

    -- Giveup Rej Confirm Tm Message
    if transaction_code == 4507 then
      return true
    end

    return false
  end

  -- Server Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Sign On Out Message
  if transaction_code == 2301 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2222 then
    return true
  end

  -- Trade Cancel Confirm Message
  if transaction_code == 2282 then
    return true
  end

  -- Trade Cancel Reject Message
  if transaction_code == 2286 then
    return true
  end

  -- Trade Modify Confirm Message
  if transaction_code == 2287 then
    return true
  end

  -- Trade Modify Reject Message
  if transaction_code == 2288 then
    return true
  end

  -- Giveup App Confirm Tm Message
  if transaction_code == 4506 then
    return true
  end

  -- Giveup Rej Confirm Tm Message
  if transaction_code == 4507 then
    return true
  end


  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseCom DropCopy NnfDirect 1.5 (Tcp)
local function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nseindia_nsecom_dropcopy_nnfdirect_v1_5.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5
  omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCom DropCopy NnfDirect 1.5 (Tcp)
local function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nseindia_nsecom_dropcopy_nnfdirect_v1_5.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5
  omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCom DropCopy NnfDirect 1.5 (Tcp): apply the heuristic of the sender's connection role
local function omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_heuristic(buffer, packet, parent)
  local role = nseindia_nsecom_dropcopy_nnfdirect_v1_5.role(packet)
  local initiator = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_initiator_heuristic
  local acceptor = omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nseindia_nsecom_dropcopy_nnfdirect_v1_5.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nseindia_nsecom_dropcopy_nnfdirect_v1_5.swap(packet)

  return false
end

-- Register Heuristics for NseIndia NseCom DropCopy NnfDirect 1.5
omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5:register_heuristic("tcp", omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5_tcp_heuristic)

-- Register NseIndia NseCom DropCopy NnfDirect 1.5 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nsecom_dropcopy_nnfdirect_v1_5)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 1.5
--   Date: Saturday, June 1, 2024
--   Specification: DC_COM_Normal_DROPCOPY_PROTOCOL_1.5.pdf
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
