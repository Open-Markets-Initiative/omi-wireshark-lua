-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Box BoxOptions SolaTradeReporting Atr 4.5 Protocol
local omi_box_boxoptions_solatradereporting_atr_v4_5 = Proto("Omi.Box.BoxOptions.SolaTradeReporting.Atr.v4.5", "Box BoxOptions SolaTradeReporting Atr 4.5")

-- Protocol table
local box_boxoptions_solatradereporting_atr_v4_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Box BoxOptions SolaTradeReporting Atr 4.5 Fields
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.account_type = ProtoField.new("Account Type", "box.boxoptions.solatradereporting.atr.v4.5.accounttype", ftypes.STRING, nil, nil, nil, "Account type of the Executing Broker of the trade 6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional Customer V: Floor Broker Customer W: Broker Dealer cleared as Customer X: Away Market Maker Y: Floor Broker Dealer Z: Floor Market Maker FLEX Symbology: Symbol is prefixed by one of the following: ‘1’ (American FLEX Option, Physical-Settled) ‘2’ (European FLEX Option, Physical-Settled) ‘3’ (American FLEX Option, Cash-Settled) ‘4’ (European FLEX Option, Cash-Settled)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.acknowledgement_sequence_number = ProtoField.new("Acknowledgement Sequence Number", "box.boxoptions.solatradereporting.atr.v4.5.acknowledgementsequencenumber", ftypes.STRING, nil, nil, nil, "Original outbound number of the message being acknowledged, right justified and zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_client_memo = ProtoField.new("Additional Client Memo", "box.boxoptions.solatradereporting.atr.v4.5.additionalclientmemo", ftypes.STRING, nil, nil, nil, "Left justified, right blank filled Free text field")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_firm = ProtoField.new("Additional Firm", "box.boxoptions.solatradereporting.atr.v4.5.additionalfirm", ftypes.UINT16, nil, nil, nil, "Contains the numeric portion of the BOX Participant ID (FirmID) to which this message is to be drop-copied In the [0001,9999] range Right justified, zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_account_number = ProtoField.new("Client Account Number", "box.boxoptions.solatradereporting.atr.v4.5.clientaccountnumber", ftypes.STRING, nil, nil, nil, "Left justified, right blank filled Used with Client Order ID and Client Memo for Order Identification")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_memo = ProtoField.new("Client Memo", "box.boxoptions.solatradereporting.atr.v4.5.clientmemo", ftypes.STRING, nil, nil, nil, "Left justified, right blank filled Used with Client Account Number and Client Order ID for Order Identification")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_order_id = ProtoField.new("Client Order Id", "box.boxoptions.solatradereporting.atr.v4.5.clientorderid", ftypes.STRING, nil, nil, nil, "Left justified, right blank filled Used with Client Account Number and Client Memo for Order Identification")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.cmta_broker = ProtoField.new("Cmta Broker", "box.boxoptions.solatradereporting.atr.v4.5.cmtabroker", ftypes.UINT16, nil, nil, nil, "Contains the numeric portion of the Firm ID who will receive the trade in a CMTA")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.control_byte = ProtoField.new("Control Byte", "box.boxoptions.solatradereporting.atr.v4.5.controlbyte", ftypes.STRING, nil, nil, nil, "Unused, always blank")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.destination = ProtoField.new("Destination", "box.boxoptions.solatradereporting.atr.v4.5.destination", ftypes.STRING, nil, nil, nil, "Contains the mnemonic of the message destination, Box for Box or the firm's clearing number")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_code = ProtoField.new("Error Code", "box.boxoptions.solatradereporting.atr.v4.5.errorcode", ftypes.UINT16, nil, nil, nil, "Refer to Error Codes below.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_text = ProtoField.new("Error Text", "box.boxoptions.solatradereporting.atr.v4.5.errortext", ftypes.STRING, nil, nil, nil, "Contains the error description.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.executing_broker = ProtoField.new("Executing Broker", "box.boxoptions.solatradereporting.atr.v4.5.executingbroker", ftypes.UINT16, nil, nil, nil, "Contains the numeric portion of the BOX Participant ID executing the trade In the [0001,9999] range Right justified, zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.expiration_date = ProtoField.new("Expiration Date", "box.boxoptions.solatradereporting.atr.v4.5.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the instrument YYMMDD")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_destination = ProtoField.new("Give Up Destination", "box.boxoptions.solatradereporting.atr.v4.5.giveupdestination", ftypes.STRING, nil, nil, nil, "Firm ID to which the trade is given up, as per the same field defined in the Give-Up Agreement.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_firm = ProtoField.new("Give Up Firm", "box.boxoptions.solatradereporting.atr.v4.5.giveupfirm", ftypes.STRING, nil, nil, nil, "Contains the Give-Up Firm Applies only for Message Type 52 (New Give-Up) or Message Type 53 (Modify Give-Up), otherwise leave blank. The guide states no data type for this field; read as alphabetic, as every other firm field of this width is.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_source = ProtoField.new("Give Up Source", "box.boxoptions.solatradereporting.atr.v4.5.giveupsource", ftypes.STRING, nil, nil, nil, "Firm ID that is giving up the trade, as per the same field defined in the Give-Up Agreement.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.initial_sequence_number = ProtoField.new("Initial Sequence Number", "box.boxoptions.solatradereporting.atr.v4.5.initialsequencenumber", ftypes.UINT32, nil, nil, nil, "The ATR Server will begin at this specific sequence number In the [1,99999999] range Right justified, zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.last_user_sequence_number = ProtoField.new("Last User Sequence Number", "box.boxoptions.solatradereporting.atr.v4.5.lastusersequencenumber", ftypes.UINT32, nil, nil, nil, "This will be the last user sequence number which was sent by the Participant to the ATR Server.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.liquidity_status = ProtoField.new("Liquidity Status", "box.boxoptions.solatradereporting.atr.v4.5.liquiditystatus", ftypes.STRING, nil, nil, nil, "Possible values: ? : Unknown ’ ’: None M: Maker T: Taker")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.member_number = ProtoField.new("Member Number", "box.boxoptions.solatradereporting.atr.v4.5.membernumber", ftypes.UINT16, nil, nil, nil, "In the [0001,9999] range Right justified, zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_flag = ProtoField.new("Message Flag", "box.boxoptions.solatradereporting.atr.v4.5.messageflag", ftypes.STRING, nil, nil, nil, "Whether the message is a retransmission or a duplicate, blank for a normal message")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_type = ProtoField.new("Message Type", "box.boxoptions.solatradereporting.atr.v4.5.messagetype", ftypes.STRING, nil, nil, nil, "The two digits naming which message follows the header")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.open_close = ProtoField.new("Open Close", "box.boxoptions.solatradereporting.atr.v4.5.openclose", ftypes.STRING, nil, nil, nil, "Position of the trade O: Open C: Close")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_account_type = ProtoField.new("Opposite Account Type", "box.boxoptions.solatradereporting.atr.v4.5.oppositeaccounttype", ftypes.STRING, nil, nil, nil, "Account type of the opposite Executing Broker of the trade 6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional Customer V: Floor Broker Customer W: Broker Dealer cleared as Customer X: Away Market Maker Y: Floor Broker Dealer Z: Floor Market Maker")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_executing_broker = ProtoField.new("Opposite Executing Broker", "box.boxoptions.solatradereporting.atr.v4.5.oppositeexecutingbroker", ftypes.UINT16, nil, nil, nil, "Populated with the Counterpart Executing Firm ID when the message is sent to the Executing Broker Otherwise will be filled with ‘0000’.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.option_type = ProtoField.new("Option Type", "box.boxoptions.solatradereporting.atr.v4.5.optiontype", ftypes.STRING, nil, nil, nil, "C: Call P: Put Blank: If not an option")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.parent_transaction_id = ProtoField.new("Parent Transaction Id", "box.boxoptions.solatradereporting.atr.v4.5.parenttransactionid", ftypes.UINT64, nil, nil, nil, "This field will be empty for Trade(30) and TradeCancel (31) Otherwise, it identifies the Parent Transaction Id of of the Trade For example: For an Allocation, the Unique Transaction Id is for the Allocation message, and the Parent Transaction Id refers to its parent Trade under which the Allocation was created")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.participant_session_name = ProtoField.new("Participant Session Name", "box.boxoptions.solatradereporting.atr.v4.5.participantsessionname", ftypes.STRING, nil, nil, nil, "Session Name of the Participant who executed the trade Filled for Regular (Trade, Trade Cancel, Allocation and Allocation Cancel) Empty for AsOf (Trade, Trade Cancel, Allocation and Allocation Cancel) when TradeType is ‘A’ (AsOf)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.password_md_5_encryption = ProtoField.new("Password Md 5 Encryption", "box.boxoptions.solatradereporting.atr.v4.5.passwordmd5encryption", ftypes.STRING, nil, nil, nil, "Used when establishing an ATR Logical connection See Section 7 for details on how to encode password. (Please contact BOX MOC for details about new password procedure or password reset)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.price = ProtoField.new("Price", "box.boxoptions.solatradereporting.atr.v4.5.price", ftypes.DOUBLE, nil, nil, nil, "Transaction price Right justified, Zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.protocol_version = ProtoField.new("Protocol Version", "box.boxoptions.solatradereporting.atr.v4.5.protocolversion", ftypes.STRING, nil, nil, nil, "Protocol versions supported: A2, A3")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_message_type = ProtoField.new("Reference Message Type", "box.boxoptions.solatradereporting.atr.v4.5.referencemessagetype", ftypes.UINT8, nil, nil, nil, "Message Type of the message which caused the error.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_trade_number = ProtoField.new("Reference Trade Number", "box.boxoptions.solatradereporting.atr.v4.5.referencetradenumber", ftypes.STRING, nil, nil, nil, "Identification of the Trade received from the Message Type 30 - Trade This refers to the Trade Number under which a New Allocation (or Give-Up) is to be created or under which an existing Allocation (or Give-Up) is to be modified.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_transaction_id = ProtoField.new("Reference Transaction Id", "box.boxoptions.solatradereporting.atr.v4.5.referencetransactionid", ftypes.UINT64, nil, nil, nil, "For Message Type 42 – New Allocation Identifies the Unique Transaction ID of the parent Trade under which the Allocation is to be created. For Message Type 43 – Modify Allocation Identifies the Unique Transaction ID of the original Allocation which is to be modified. For Message Type 52 – New Give-Up Identifies the Unique Transaction ID of the parent Trade under which the Give-Up is to be created. For Message Type 53 – Modify Give-Up Identifies the Unique Transaction ID of the original Give- Up which is to be modified.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sequence_number = ProtoField.new("Sequence Number", "box.boxoptions.solatradereporting.atr.v4.5.sequencenumber", ftypes.UINT32, nil, nil, nil, "If the sequence number is higher than any message number known to the ATR Server, the Participant will receive the next message from the last sequence number which was sent by the ATR Server. In the [1,99999999] range, right justified, zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sola_message_end = ProtoField.new("Sola Message End", "box.boxoptions.solatradereporting.atr.v4.5.solamessageend", ftypes.UINT8, nil, nil, nil, "End of text, an ascii character of 0x03, closing every Atr message")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.source = ProtoField.new("Source", "box.boxoptions.solatradereporting.atr.v4.5.source", ftypes.STRING, nil, nil, nil, "Contains the mnemonic of the message source")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price = ProtoField.new("Strike Price", "box.boxoptions.solatradereporting.atr.v4.5.strikeprice", ftypes.UINT32, nil, nil, nil, "Option Strike Price The format is defined by the new field ‘Strike Price Fraction Indicator’. Filled with zero when the instrument is not an option Right justified, Zero padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price_fraction_indicator = ProtoField.new("Strike Price Fraction Indicator", "box.boxoptions.solatradereporting.atr.v4.5.strikepricefractionindicator", ftypes.STRING, nil, nil, nil, "Define the number of decimal places or fraction positions")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sub_trader_id = ProtoField.new("Sub Trader Id", "box.boxoptions.solatradereporting.atr.v4.5.subtraderid", ftypes.STRING, nil, nil, nil, "For Allocation (40) and Allocation Cancel (41) messages, the 'Sub-trader ID' field contains the Market Maker OCC sub-account. For Trade (30) and Trade Cancel (31) messages, the ‘Sub-trader ID’ field contains the last 2 digits of the Trader ID.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.symbol = ProtoField.new("Symbol", "box.boxoptions.solatradereporting.atr.v4.5.symbol", ftypes.STRING, nil, nil, nil, "Instrument symbol Left justified, Blank padded")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.time = ProtoField.new("Time", "box.boxoptions.solatradereporting.atr.v4.5.time", ftypes.UINT24, nil, nil, nil, "Time at which the Client Signon is sent (HHMMSS)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.timestamp = ProtoField.new("Timestamp", "box.boxoptions.solatradereporting.atr.v4.5.timestamp", ftypes.STRING, nil, nil, nil, "Time at which the trade occurred (Eastern Time) HHMMSS")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_number = ProtoField.new("Trade Number", "box.boxoptions.solatradereporting.atr.v4.5.tradenumber", ftypes.STRING, nil, nil, nil, "Standard TradeId consisting of: Side field: only the first letter of the verb, i.e., \"B\" for Buy and \"S\" for Sell InstrumentId and GroupId field TradeId field")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_type = ProtoField.new("Trade Type", "box.boxoptions.solatradereporting.atr.v4.5.tradetype", ftypes.STRING, nil, nil, nil, "Possible values: N: Normal – A regular trade O: CrossedOrders – A trade with the same Firm ID on both sides T: TraderCrossedOrders – A trade with the same Trader ID on both sides M: TPR Trade – A trade done by a Third Party Router P: PIP – A trade done at the end of a PIP auction F: FirmDo – A trade resulting from a Directed Order A: AsOf – A trade entered by the BOX MOC to correct a trade executed on a previous day E: Late – A trade entered by the BOX MOC to correct a trade executed on the same day S: Solicitation – A trade done as part of a Solicitation auction I: Facilitation – A trade done as part of a Facilitation auction R: FloorTrade C: Customer Cross Orders or Qualified Contingent Cross Orders")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.transaction_type = ProtoField.new("Transaction Type", "box.boxoptions.solatradereporting.atr.v4.5.transactiontype", ftypes.STRING, nil, nil, nil, "Side of the trader in the present trade B: Buy S: Sell")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.unique_transaction_id = ProtoField.new("Unique Transaction Id", "box.boxoptions.solatradereporting.atr.v4.5.uniquetransactionid", ftypes.UINT64, nil, nil, nil, "Unique Identification for this message. Applies to: Trade (30) Trade Cancel (31) Allocation (40) Allocation Cancel (41)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.username = ProtoField.new("Username", "box.boxoptions.solatradereporting.atr.v4.5.username", ftypes.STRING, nil, nil, nil, "Identifies the User for a connection. The Username must be configured by BOX MOC (Please contact BOX MOC for details)")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.volume = ProtoField.new("Volume", "box.boxoptions.solatradereporting.atr.v4.5.volume", ftypes.UINT32, nil, nil, nil, "Volume of the trade Right justified, Zero padded")

-- Box BoxOptions SolaTradeReporting Atr 4.5 Framing
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_packet = ProtoField.new("Client Packet", "box.boxoptions.solatradereporting.atr.v4.5.clientpacket", ftypes.STRING, nil, nil, nil, "Atr message sent by the participant, opened by the header and closed by an end of text")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_sola_frame = ProtoField.new("Client Sola Frame", "box.boxoptions.solatradereporting.atr.v4.5.clientsolaframe", ftypes.STRING, nil, nil, nil, "One Atr message sent by the participant, opened by the header and closed by an end of text")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_header = ProtoField.new("Message Header", "box.boxoptions.solatradereporting.atr.v4.5.messageheader", ftypes.STRING, nil, nil, nil, "Atr message header, twenty eight bytes opening every message either way")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.server_packet = ProtoField.new("Server Packet", "box.boxoptions.solatradereporting.atr.v4.5.serverpacket", ftypes.STRING, nil, nil, nil, "Atr message sent by the Atr server, opened by the header and closed by an end of text")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.server_sola_frame = ProtoField.new("Server Sola Frame", "box.boxoptions.solatradereporting.atr.v4.5.serversolaframe", ftypes.STRING, nil, nil, nil, "One Atr message sent by the Atr server, opened by the header and closed by an end of text")

-- Box BoxOptions SolaTradeReporting 4.5 Application Messages
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.acknowledgement_message = ProtoField.new("Acknowledgement Message", "box.boxoptions.solatradereporting.atr.v4.5.acknowledgementmessage", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.allocation = ProtoField.new("Allocation", "box.boxoptions.solatradereporting.atr.v4.5.allocation", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 30, whose fields are written out here. The guide heads this message 212 bytes, while the fields it states measure 228 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.allocation_cancel = ProtoField.new("Allocation Cancel", "box.boxoptions.solatradereporting.atr.v4.5.allocationcancel", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 30, whose fields are written out here. The guide heads this message 212 bytes, while the fields it states measure 228 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.circuit_assurance = ProtoField.new("Circuit Assurance", "box.boxoptions.solatradereporting.atr.v4.5.circuitassurance", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.circuit_response = ProtoField.new("Circuit Response", "box.boxoptions.solatradereporting.atr.v4.5.circuitresponse", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_signon = ProtoField.new("Client Signon", "box.boxoptions.solatradereporting.atr.v4.5.clientsignon", ftypes.STRING)
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_signon_acknowledgment = ProtoField.new("Client Signon Acknowledgment", "box.boxoptions.solatradereporting.atr.v4.5.clientsignonacknowledgment", ftypes.STRING)
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.delete_allocation = ProtoField.new("Delete Allocation", "box.boxoptions.solatradereporting.atr.v4.5.deleteallocation", ftypes.STRING)
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.delete_give_up = ProtoField.new("Delete Give Up", "box.boxoptions.solatradereporting.atr.v4.5.deletegiveup", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 44, whose fields are written out here.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.end_of_trading = ProtoField.new("End Of Trading", "box.boxoptions.solatradereporting.atr.v4.5.endoftrading", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_message = ProtoField.new("Error Message", "box.boxoptions.solatradereporting.atr.v4.5.errormessage", ftypes.STRING, nil, nil, nil, "The guide heads this message up to 112 bytes, while the fields it states measure 114 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up = ProtoField.new("Give Up", "box.boxoptions.solatradereporting.atr.v4.5.giveup", ftypes.STRING, nil, nil, nil, "The guide heads this message 220 bytes, while the fields it states measure 236 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_cancel = ProtoField.new("Give Up Cancel", "box.boxoptions.solatradereporting.atr.v4.5.giveupcancel", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 50, whose fields are written out here. The guide heads this message 216 bytes, while the fields it states measure 236 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.modify_allocation = ProtoField.new("Modify Allocation", "box.boxoptions.solatradereporting.atr.v4.5.modifyallocation", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 42, whose fields are written out here. The guide heads this message 106 bytes, while the fields it states measure 122 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.modify_give_up = ProtoField.new("Modify Give Up", "box.boxoptions.solatradereporting.atr.v4.5.modifygiveup", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 42, whose fields are written out here. The guide heads this message 106 bytes, while the fields it states measure 122 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.new_allocation = ProtoField.new("New Allocation", "box.boxoptions.solatradereporting.atr.v4.5.newallocation", ftypes.STRING, nil, nil, nil, "The guide heads this message 106 bytes, while the fields it states measure 122 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.new_give_up = ProtoField.new("New Give Up", "box.boxoptions.solatradereporting.atr.v4.5.newgiveup", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 42, whose fields are written out here. The guide heads this message 106 bytes, while the fields it states measure 122 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.restart_accepted = ProtoField.new("Restart Accepted", "box.boxoptions.solatradereporting.atr.v4.5.restartaccepted", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.restart_request = ProtoField.new("Restart Request", "box.boxoptions.solatradereporting.atr.v4.5.restartrequest", ftypes.STRING)
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.start_of_day = ProtoField.new("Start Of Day", "box.boxoptions.solatradereporting.atr.v4.5.startofday", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.start_of_day_acknowledgement = ProtoField.new("Start Of Day Acknowledgement", "box.boxoptions.solatradereporting.atr.v4.5.startofdayacknowledgement", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade = ProtoField.new("Trade", "box.boxoptions.solatradereporting.atr.v4.5.trade", ftypes.STRING, nil, nil, nil, "The guide heads this message 212 bytes, while the fields it states measure 228 including the 28 byte header.")
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_cancel = ProtoField.new("Trade Cancel", "box.boxoptions.solatradereporting.atr.v4.5.tradecancel", ftypes.STRING, nil, nil, nil, "The guide states this message as having the same structure as message type 30, whose fields are written out here. The guide heads this message 212 bytes, while the fields it states measure 228 including the 28 byte header.")

-- Box BoxOptions SolaTradeReporting Atr 4.5 Generated Fields
omi_box_boxoptions_solatradereporting_atr_v4_5.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "box.boxoptions.solatradereporting.atr.v4.5.scaledstrikeprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number = ProtoExpert.new("box.boxoptions.solatradereporting.atr.v4.5.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_box_boxoptions_solatradereporting_atr_v4_5.experts.undecoded = ProtoExpert.new("box.boxoptions.solatradereporting.atr.v4.5.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_box_boxoptions_solatradereporting_atr_v4_5.experts.trailing_bytes = ProtoExpert.new("box.boxoptions.solatradereporting.atr.v4.5.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Box BoxOptions SolaTradeReporting Atr 4.5 Formatting
-----------------------------------------------------------------------

-- Scaled Strike Price format (true = decimal-scaled, false = raw mantissa)
box_boxoptions_solatradereporting_atr_v4_5.format_decimals = true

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

-- Box BoxOptions SolaTradeReporting Atr 4.5 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.delimiters = false

-- Register Box BoxOptions SolaTradeReporting Atr 4.5 Show Options
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_delimiters = Pref.bool("Show Delimiters", show.delimiters, "Parse and add Delimiters to protocol tree")
omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

-- Handle changed preferences
function omi_box_boxoptions_solatradereporting_atr_v4_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_application_messages then
    show.application_messages = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_application_messages
  end
  if show.delimiters ~= omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_delimiters then
    show.delimiters = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_delimiters
  end
  if show.headers ~= omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_headers then
    show.headers = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_headers
  end
  if show.structs ~= omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_structs then
    show.structs = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.show_structs
  end
  if box_boxoptions_solatradereporting_atr_v4_5.format_decimals ~= omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.format_decimals then
    box_boxoptions_solatradereporting_atr_v4_5.format_decimals = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.format_decimals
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Box BoxOptions SolaTradeReporting Atr 4.5 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account Type: Account type of the Executing Broker of the trade 6: Public Customer 7: Broker
-- Dealer 8: Market Maker T: Professional Customer V: Floor Broker Customer W: Broker Dealer cleared
-- as Customer X: Away Market Maker Y: Floor Broker Dealer Z: Floor Market Maker FLEX Symbology:
-- Symbol is prefixed by one of the following: ‘1’ (American FLEX Option, Physical-Settled) ‘2’
-- (European FLEX Option, Physical-Settled) ‘3’ (American FLEX Option, Cash-Settled) ‘4’ (European
-- FLEX Option, Cash-Settled)

box_boxoptions_solatradereporting_atr_v4_5.account_type = {}

-- Size: Account Type
box_boxoptions_solatradereporting_atr_v4_5.account_type.size = 1

-- Parse: Account Type
box_boxoptions_solatradereporting_atr_v4_5.account_type.parse = TvbRange.string

-- Display: Account Type
box_boxoptions_solatradereporting_atr_v4_5.account_type.labels = {
  ["6"] = "Account Type: Public Customer (6)",
  ["7"] = "Account Type: Broker Dealer (7)",
  ["8"] = "Account Type: Market Maker (8)",
  ["T"] = "Account Type: Professional Customer (T)",
  ["V"] = "Account Type: Floor Broker Customer (V)",
  ["W"] = "Account Type: Broker Dealer Cleared As Customer (W)",
  ["X"] = "Account Type: Away Market Maker (X)",
  ["Y"] = "Account Type: Floor Broker Dealer (Y)",
  ["Z"] = "Account Type: Floor Market Maker (Z)",
}

box_boxoptions_solatradereporting_atr_v4_5.account_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.account_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.account_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.account_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Acknowledgement Sequence Number: Original outbound number of the message being acknowledged,
-- right justified and zero padded

box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number = {}

-- Size: Acknowledgement Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.size = 8

-- Parse: Acknowledgement Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.parse = TvbRange.string

-- Display: Acknowledgement Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.display = function(value)
  return "Acknowledgement Sequence Number: "..value
end

-- Dissect: Acknowledgement Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.acknowledgement_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Additional Client Memo: Left justified, right blank filled Free text field

box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo = {}

-- Size: Additional Client Memo
box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size = 16

-- Display: Additional Client Memo
box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.display = function(value)
  return "Additional Client Memo: "..value
end

-- Dissect: Additional Client Memo
box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_client_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Additional Firm: Contains the numeric portion of the BOX Participant ID (FirmID) to which this
-- message is to be drop-copied In the [0001,9999] range Right justified, zero padded

box_boxoptions_solatradereporting_atr_v4_5.additional_firm = {}

-- Size: Additional Firm
box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size = 4

-- Display: Additional Firm
box_boxoptions_solatradereporting_atr_v4_5.additional_firm.display = function(value)
  return "Additional Firm: "..value
end

-- Dissect: Additional Firm
box_boxoptions_solatradereporting_atr_v4_5.additional_firm.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_firm, range, value, "Additional Firm: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_firm, range, value, "Additional Firm: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Additional Firm is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.additional_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Account Number: Left justified, right blank filled Used with Client Order ID and Client
-- Memo for Order Identification

box_boxoptions_solatradereporting_atr_v4_5.client_account_number = {}

-- Size: Client Account Number
box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size = 12

-- Display: Client Account Number
box_boxoptions_solatradereporting_atr_v4_5.client_account_number.display = function(value)
  return "Client Account Number: "..value
end

-- Dissect: Client Account Number
box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_account_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Memo: Left justified, right blank filled Used with Client Account Number and Client Order
-- ID for Order Identification

box_boxoptions_solatradereporting_atr_v4_5.client_memo = {}

-- Size: Client Memo
box_boxoptions_solatradereporting_atr_v4_5.client_memo.size = 16

-- Display: Client Memo
box_boxoptions_solatradereporting_atr_v4_5.client_memo.display = function(value)
  return "Client Memo: "..value
end

-- Dissect: Client Memo
box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.client_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.client_memo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Order Id: Left justified, right blank filled Used with Client Account Number and Client
-- Memo for Order Identification

box_boxoptions_solatradereporting_atr_v4_5.client_order_id = {}

-- Size: Client Order Id
box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size = 20

-- Display: Client Order Id
box_boxoptions_solatradereporting_atr_v4_5.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmta Broker: Contains the numeric portion of the Firm ID who will receive the trade in a CMTA

box_boxoptions_solatradereporting_atr_v4_5.cmta_broker = {}

-- Size: Cmta Broker
box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size = 4

-- Display: Cmta Broker
box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.display = function(value)
  return "Cmta Broker: "..value
end

-- Dissect: Cmta Broker
box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.cmta_broker, range, value, "Cmta Broker: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.cmta_broker, range, value, "Cmta Broker: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Cmta Broker is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.cmta_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Byte: Unused, always blank

box_boxoptions_solatradereporting_atr_v4_5.control_byte = {}

-- Size: Control Byte
box_boxoptions_solatradereporting_atr_v4_5.control_byte.size = 1

-- Parse: Control Byte
box_boxoptions_solatradereporting_atr_v4_5.control_byte.parse = TvbRange.string

-- Display: Control Byte
box_boxoptions_solatradereporting_atr_v4_5.control_byte.display = function(value)
  return "Control Byte: "..value
end

-- Dissect: Control Byte
box_boxoptions_solatradereporting_atr_v4_5.control_byte.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.control_byte.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.control_byte.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.control_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.control_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Destination: Contains the mnemonic of the message destination, Box for Box or the firm's clearing
-- number

box_boxoptions_solatradereporting_atr_v4_5.destination = {}

-- Size: Destination
box_boxoptions_solatradereporting_atr_v4_5.destination.size = 4

-- Display: Destination
box_boxoptions_solatradereporting_atr_v4_5.destination.display = function(value)
  return "Destination: "..value
end

-- Dissect: Destination
box_boxoptions_solatradereporting_atr_v4_5.destination.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.destination.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.destination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.destination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Refer to Error Codes below.

box_boxoptions_solatradereporting_atr_v4_5.error_code = {}

-- Size: Error Code
box_boxoptions_solatradereporting_atr_v4_5.error_code.size = 4

-- Display: Error Code
box_boxoptions_solatradereporting_atr_v4_5.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
box_boxoptions_solatradereporting_atr_v4_5.error_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.error_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_code, range, value, "Error Code: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_code, range, value, "Error Code: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Error Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Text: Contains the error description.

box_boxoptions_solatradereporting_atr_v4_5.error_text = {}

-- Size: Error Text
box_boxoptions_solatradereporting_atr_v4_5.error_text.size = 80

-- Display: Error Text
box_boxoptions_solatradereporting_atr_v4_5.error_text.display = function(value)
  return "Error Text: "..value
end

-- Dissect: Error Text
box_boxoptions_solatradereporting_atr_v4_5.error_text.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.error_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.error_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executing Broker: Contains the numeric portion of the BOX Participant ID executing the trade In
-- the [0001,9999] range Right justified, zero padded

box_boxoptions_solatradereporting_atr_v4_5.executing_broker = {}

-- Size: Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size = 4

-- Display: Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.executing_broker.display = function(value)
  return "Executing Broker: "..value
end

-- Dissect: Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.executing_broker, range, value, "Executing Broker: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.executing_broker, range, value, "Executing Broker: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Executing Broker is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.executing_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration date of the instrument YYMMDD

box_boxoptions_solatradereporting_atr_v4_5.expiration_date = {}

-- Size: Expiration Date
box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size = 6

-- Display: Expiration Date
box_boxoptions_solatradereporting_atr_v4_5.expiration_date.display = function(value)
  return "Expiration Date: "..value
end

-- Dissect: Expiration Date
box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Destination: Firm ID to which the trade is given up, as per the same field defined in the
-- Give-Up Agreement.

box_boxoptions_solatradereporting_atr_v4_5.give_up_destination = {}

-- Size: Give Up Destination
box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.size = 4

-- Display: Give Up Destination
box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.display = function(value)
  return "Give Up Destination: "..value
end

-- Dissect: Give Up Destination
box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_destination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Firm: Contains the Give-Up Firm Applies only for Message Type 52 (New Give-Up) or Message
-- Type 53 (Modify Give-Up), otherwise leave blank. The guide states no data type for this field;
-- read as alphabetic, as every other firm field of this width is.

box_boxoptions_solatradereporting_atr_v4_5.give_up_firm = {}

-- Size: Give Up Firm
box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size = 4

-- Display: Give Up Firm
box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Give Up Firm: No Value"
  end

  return "Give Up Firm: "..value
end

-- Dissect: Give Up Firm
box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Give Up Firm: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Source: Firm ID that is giving up the trade, as per the same field defined in the Give-Up
-- Agreement.

box_boxoptions_solatradereporting_atr_v4_5.give_up_source = {}

-- Size: Give Up Source
box_boxoptions_solatradereporting_atr_v4_5.give_up_source.size = 4

-- Display: Give Up Source
box_boxoptions_solatradereporting_atr_v4_5.give_up_source.display = function(value)
  return "Give Up Source: "..value
end

-- Dissect: Give Up Source
box_boxoptions_solatradereporting_atr_v4_5.give_up_source.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.give_up_source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.give_up_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initial Sequence Number: The ATR Server will begin at this specific sequence number In the
-- [1,99999999] range Right justified, zero padded

box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number = {}

-- Size: Initial Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.size = 8

-- Display: Initial Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.display = function(value)
  return "Initial Sequence Number: "..value
end

-- Dissect: Initial Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.initial_sequence_number, range, value, "Initial Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.initial_sequence_number, range, value, "Initial Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Initial Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.initial_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last User Sequence Number: This will be the last user sequence number which was sent by the
-- Participant to the ATR Server.

box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number = {}

-- Size: Last User Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.size = 8

-- Display: Last User Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.display = function(value)
  return "Last User Sequence Number: "..value
end

-- Dissect: Last User Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.last_user_sequence_number, range, value, "Last User Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.last_user_sequence_number, range, value, "Last User Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Last User Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.last_user_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Status: Possible values: ? : Unknown ’ ’: None M: Maker T: Taker

box_boxoptions_solatradereporting_atr_v4_5.liquidity_status = {}

-- Size: Liquidity Status
box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size = 1

-- Parse: Liquidity Status
box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.parse = TvbRange.string

-- Display: Liquidity Status
box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.labels = {
  ["M"] = "Liquidity Status: Maker (M)",
  ["T"] = "Liquidity Status: Taker (T)",
}

box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.labels[value] or "Liquidity Status: Unknown("..value..")"
end

-- Dissect: Liquidity Status
box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.liquidity_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Member Number: In the [0001,9999] range Right justified, zero padded

box_boxoptions_solatradereporting_atr_v4_5.member_number = {}

-- Size: Member Number
box_boxoptions_solatradereporting_atr_v4_5.member_number.size = 4

-- Display: Member Number
box_boxoptions_solatradereporting_atr_v4_5.member_number.display = function(value)
  return "Member Number: "..value
end

-- Dissect: Member Number
box_boxoptions_solatradereporting_atr_v4_5.member_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.member_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.member_number, range, value, "Member Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.member_number, range, value, "Member Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Member Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.member_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.member_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Flag: Whether the message is a retransmission or a duplicate, blank for a normal message

box_boxoptions_solatradereporting_atr_v4_5.message_flag = {}

-- Size: Message Flag
box_boxoptions_solatradereporting_atr_v4_5.message_flag.size = 1

-- Parse: Message Flag
box_boxoptions_solatradereporting_atr_v4_5.message_flag.parse = TvbRange.string

-- Display: Message Flag
box_boxoptions_solatradereporting_atr_v4_5.message_flag.labels = {
  ["R"] = "Message Flag: Retransmitted Message (R)",
  ["D"] = "Message Flag: Duplicated Message (D)",
}

box_boxoptions_solatradereporting_atr_v4_5.message_flag.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.message_flag.labels[value] or "Message Flag: Unknown("..value..")"
end

-- Dissect: Message Flag
box_boxoptions_solatradereporting_atr_v4_5.message_flag.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.message_flag.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.message_flag.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.message_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The two digits naming which message follows the header

box_boxoptions_solatradereporting_atr_v4_5.message_type = {}

-- Size: Message Type
box_boxoptions_solatradereporting_atr_v4_5.message_type.size = 2

-- Parse: Message Type
box_boxoptions_solatradereporting_atr_v4_5.message_type.parse = TvbRange.string

-- Display: Message Type
box_boxoptions_solatradereporting_atr_v4_5.message_type.labels = {
  ["00"] = "Message Type: Start Of Day (00)",
  ["01"] = "Message Type: Start Of Day Acknowledgement (01)",
  ["02"] = "Message Type: Circuit Assurance (02)",
  ["03"] = "Message Type: Circuit Response (03)",
  ["04"] = "Message Type: Restart Request (04)",
  ["05"] = "Message Type: Restart Accepted (05)",
  ["08"] = "Message Type: End Of Trading (08)",
  ["09"] = "Message Type: Client Signon (09)",
  ["10"] = "Message Type: Client Signon Acknowledgment (10)",
  ["30"] = "Message Type: Trade (30)",
  ["31"] = "Message Type: Trade Cancel (31)",
  ["40"] = "Message Type: Allocation (40)",
  ["41"] = "Message Type: Allocation Cancel (41)",
  ["42"] = "Message Type: New Allocation (42)",
  ["43"] = "Message Type: Modify Allocation (43)",
  ["44"] = "Message Type: Delete Allocation (44)",
  ["50"] = "Message Type: Give Up (50)",
  ["51"] = "Message Type: Give Up Cancel (51)",
  ["52"] = "Message Type: New Give Up (52)",
  ["53"] = "Message Type: Modify Give Up (53)",
  ["54"] = "Message Type: Delete Give Up (54)",
  ["98"] = "Message Type: Acknowledgement Message (98)",
  ["99"] = "Message Type: Error Message (99)",
}

box_boxoptions_solatradereporting_atr_v4_5.message_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
box_boxoptions_solatradereporting_atr_v4_5.message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.message_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.message_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Position of the trade O: Open C: Close

box_boxoptions_solatradereporting_atr_v4_5.open_close = {}

-- Size: Open Close
box_boxoptions_solatradereporting_atr_v4_5.open_close.size = 1

-- Parse: Open Close
box_boxoptions_solatradereporting_atr_v4_5.open_close.parse = TvbRange.string

-- Display: Open Close
box_boxoptions_solatradereporting_atr_v4_5.open_close.labels = {
  ["O"] = "Open Close: Open (O)",
  ["C"] = "Open Close: Close (C)",
}

box_boxoptions_solatradereporting_atr_v4_5.open_close.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.open_close.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.open_close.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opposite Account Type: Account type of the opposite Executing Broker of the trade 6: Public
-- Customer 7: Broker Dealer 8: Market Maker T: Professional Customer V: Floor Broker Customer W:
-- Broker Dealer cleared as Customer X: Away Market Maker Y: Floor Broker Dealer Z: Floor Market
-- Maker

box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type = {}

-- Size: Opposite Account Type
box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size = 1

-- Parse: Opposite Account Type
box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.parse = TvbRange.string

-- Display: Opposite Account Type
box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.labels = {
  ["6"] = "Opposite Account Type: Public Customer (6)",
  ["7"] = "Opposite Account Type: Broker Dealer (7)",
  ["8"] = "Opposite Account Type: Market Maker (8)",
  ["T"] = "Opposite Account Type: Professional Customer (T)",
  ["V"] = "Opposite Account Type: Floor Broker Customer (V)",
  ["W"] = "Opposite Account Type: Broker Dealer Cleared As Customer (W)",
  ["X"] = "Opposite Account Type: Away Market Maker (X)",
  ["Y"] = "Opposite Account Type: Floor Broker Dealer (Y)",
  ["Z"] = "Opposite Account Type: Floor Market Maker (Z)",
}

box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.labels[value] or "Opposite Account Type: Unknown("..value..")"
end

-- Dissect: Opposite Account Type
box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_account_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opposite Executing Broker: Populated with the Counterpart Executing Firm ID when the message is
-- sent to the Executing Broker Otherwise will be filled with ‘0000’.

box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker = {}

-- Size: Opposite Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size = 4

-- Display: Opposite Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.display = function(value)
  return "Opposite Executing Broker: "..value
end

-- Dissect: Opposite Executing Broker
box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_executing_broker, range, value, "Opposite Executing Broker: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_executing_broker, range, value, "Opposite Executing Broker: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Opposite Executing Broker is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.opposite_executing_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: C: Call P: Put Blank: If not an option

box_boxoptions_solatradereporting_atr_v4_5.option_type = {}

-- Size: Option Type
box_boxoptions_solatradereporting_atr_v4_5.option_type.size = 1

-- Parse: Option Type
box_boxoptions_solatradereporting_atr_v4_5.option_type.parse = TvbRange.string

-- Display: Option Type
box_boxoptions_solatradereporting_atr_v4_5.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put Blank If Not An Option (P)",
}

box_boxoptions_solatradereporting_atr_v4_5.option_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.option_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.option_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Parent Transaction Id: This field will be empty for Trade(30) and TradeCancel (31) Otherwise, it
-- identifies the Parent Transaction Id of of the Trade For example: For an Allocation, the Unique
-- Transaction Id is for the Allocation message, and the Parent Transaction Id refers to its parent
-- Trade under which the Allocation was created

box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id = {}

-- Size: Parent Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size = 10

-- Display: Parent Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.display = function(value)
  return "Parent Transaction Id: "..value
end

-- Dissect: Parent Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.parent_transaction_id, range, value, "Parent Transaction Id: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.parent_transaction_id, range, value, "Parent Transaction Id: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Parent Transaction Id is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.parent_transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Session Name: Session Name of the Participant who executed the trade Filled for
-- Regular (Trade, Trade Cancel, Allocation and Allocation Cancel) Empty for AsOf (Trade, Trade
-- Cancel, Allocation and Allocation Cancel) when TradeType is ‘A’ (AsOf)

box_boxoptions_solatradereporting_atr_v4_5.participant_session_name = {}

-- Size: Participant Session Name
box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size = 12

-- Display: Participant Session Name
box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.display = function(value)
  return "Participant Session Name: "..value
end

-- Dissect: Participant Session Name
box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.participant_session_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password Md 5 Encryption: Used when establishing an ATR Logical connection See Section 7 for
-- details on how to encode password. (Please contact BOX MOC for details about new password
-- procedure or password reset)

box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption = {}

-- Size: Password Md 5 Encryption
box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.size = 8

-- Parse: Password Md 5 Encryption
box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.parse = TvbRange.string

-- Display: Password Md 5 Encryption
box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.display = function(value)
  return "Password Md 5 Encryption: "..value
end

-- Dissect: Password Md 5 Encryption
box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.password_md_5_encryption, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Transaction price Right justified, Zero padded

box_boxoptions_solatradereporting_atr_v4_5.price = {}

-- Size: Price
box_boxoptions_solatradereporting_atr_v4_5.price.size = 8

-- Display: Price
box_boxoptions_solatradereporting_atr_v4_5.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, box_boxoptions_solatradereporting_atr_v4_5.price.size):string(), 4)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
box_boxoptions_solatradereporting_atr_v4_5.price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = box_boxoptions_solatradereporting_atr_v4_5.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: Protocol versions supported: A2, A3

box_boxoptions_solatradereporting_atr_v4_5.protocol_version = {}

-- Size: Protocol Version
box_boxoptions_solatradereporting_atr_v4_5.protocol_version.size = 2

-- Display: Protocol Version
box_boxoptions_solatradereporting_atr_v4_5.protocol_version.display = function(value)
  return "Protocol Version: "..value
end

-- Dissect: Protocol Version
box_boxoptions_solatradereporting_atr_v4_5.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.protocol_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.protocol_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Message Type: Message Type of the message which caused the error.

box_boxoptions_solatradereporting_atr_v4_5.reference_message_type = {}

-- Size: Reference Message Type
box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.size = 2

-- Display: Reference Message Type
box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.display = function(value)
  return "Reference Message Type: "..value
end

-- Dissect: Reference Message Type
box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_message_type, range, value, "Reference Message Type: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_message_type, range, value, "Reference Message Type: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Reference Message Type is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Trade Number: Identification of the Trade received from the Message Type 30 - Trade
-- This refers to the Trade Number under which a New Allocation (or Give-Up) is to be created or
-- under which an existing Allocation (or Give-Up) is to be modified.

box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number = {}

-- Size: Reference Trade Number
box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size = 15

-- Display: Reference Trade Number
box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.display = function(value)
  return "Reference Trade Number: "..value
end

-- Dissect: Reference Trade Number
box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Transaction Id: For Message Type 42 – New Allocation Identifies the Unique Transaction
-- ID of the parent Trade under which the Allocation is to be created. For Message Type 43 – Modify
-- Allocation Identifies the Unique Transaction ID of the original Allocation which is to be
-- modified. For Message Type 52 – New Give-Up Identifies the Unique Transaction ID of the parent
-- Trade under which the Give-Up is to be created. For Message Type 53 – Modify Give-Up Identifies
-- the Unique Transaction ID of the original Give- Up which is to be modified.

box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id = {}

-- Size: Reference Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size = 10

-- Display: Reference Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.display = function(value)
  return "Reference Transaction Id: "..value
end

-- Dissect: Reference Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_transaction_id, range, value, "Reference Transaction Id: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_transaction_id, range, value, "Reference Transaction Id: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Reference Transaction Id is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.reference_transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: If the sequence number is higher than any message number known to the ATR
-- Server, the Participant will receive the next message from the last sequence number which was
-- sent by the ATR Server. In the [1,99999999] range, right justified, zero padded

box_boxoptions_solatradereporting_atr_v4_5.sequence_number = {}

-- Size: Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.sequence_number.size = 8

-- Display: Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
box_boxoptions_solatradereporting_atr_v4_5.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sequence_number, range, value, "Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sequence_number, range, value, "Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sola Message End: End of text, an ascii character of 0x03, closing every Atr message

box_boxoptions_solatradereporting_atr_v4_5.sola_message_end = {}

-- Size: Sola Message End
box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.size = 1

-- Parse: Sola Message End
box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.parse = TvbRange.uint

-- Display: Sola Message End
box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.display = function(value)
  if value == 3 then
    return "Sola Message End: Etx (3)"
  end

  return "Sola Message End: Unknown("..value..")"
end

-- Dissect: Sola Message End
box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sola_message_end, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Contains the mnemonic of the message source

box_boxoptions_solatradereporting_atr_v4_5.source = {}

-- Size: Source
box_boxoptions_solatradereporting_atr_v4_5.source.size = 4

-- Display: Source
box_boxoptions_solatradereporting_atr_v4_5.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
box_boxoptions_solatradereporting_atr_v4_5.source.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Option Strike Price The format is defined by the new field ‘Strike Price Fraction
-- Indicator’. Filled with zero when the instrument is not an option Right justified, Zero padded

box_boxoptions_solatradereporting_atr_v4_5.strike_price = {}

-- Size: Strike Price
box_boxoptions_solatradereporting_atr_v4_5.strike_price.size = 8

-- Display: Strike Price
box_boxoptions_solatradereporting_atr_v4_5.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
box_boxoptions_solatradereporting_atr_v4_5.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.strike_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price, range, value, "Strike Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price, range, value, "Strike Price: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Strike Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Fraction Indicator: Define the number of decimal places or fraction positions

box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator = {}

-- Size: Strike Price Fraction Indicator
box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size = 1

-- Parse: Strike Price Fraction Indicator
box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.parse = TvbRange.string

-- Display: Strike Price Fraction Indicator
box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.labels = {
  ["0"] = "Strike Price Fraction Indicator: Whole (0)",
  ["1"] = "Strike Price Fraction Indicator: Ten (1)",
  ["2"] = "Strike Price Fraction Indicator: Hundred (2)",
  ["3"] = "Strike Price Fraction Indicator: Thousand (3)",
  ["4"] = "Strike Price Fraction Indicator: Ten Thousand (4)",
  ["5"] = "Strike Price Fraction Indicator: Hundred Thousand (5)",
  ["6"] = "Strike Price Fraction Indicator: Million (6)",
  ["7"] = "Strike Price Fraction Indicator: Ten Million (7)",
  ["8"] = "Strike Price Fraction Indicator: Hundred Million (8)",
  ["9"] = "Strike Price Fraction Indicator: Billion (9)",
  ["A"] = "Strike Price Fraction Indicator: Negative Whole (A)",
  ["B"] = "Strike Price Fraction Indicator: Negative Ten (B)",
  ["C"] = "Strike Price Fraction Indicator: Negative Hundred (C)",
  ["D"] = "Strike Price Fraction Indicator: Negative Thousand (D)",
  ["E"] = "Strike Price Fraction Indicator: Negative Ten Thousand (E)",
  ["F"] = "Strike Price Fraction Indicator: Negative Hundred Thousand (F)",
  ["G"] = "Strike Price Fraction Indicator: Negative Million (G)",
}

box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.labels[value] or "Strike Price Fraction Indicator: Unknown("..value..")"
end

-- Dissect: Strike Price Fraction Indicator
box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price_fraction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Trader Id: For Allocation (40) and Allocation Cancel (41) messages, the 'Sub-trader ID' field
-- contains the Market Maker OCC sub-account. For Trade (30) and Trade Cancel (31) messages, the
-- ‘Sub-trader ID’ field contains the last 2 digits of the Trader ID.

box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id = {}

-- Size: Sub Trader Id
box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size = 3

-- Display: Sub Trader Id
box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.display = function(value)
  return "Sub Trader Id: "..value
end

-- Dissect: Sub Trader Id
box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.sub_trader_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument symbol Left justified, Blank padded

box_boxoptions_solatradereporting_atr_v4_5.symbol = {}

-- Size: Symbol
box_boxoptions_solatradereporting_atr_v4_5.symbol.size = 30

-- Display: Symbol
box_boxoptions_solatradereporting_atr_v4_5.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Time at which the Client Signon is sent (HHMMSS)

box_boxoptions_solatradereporting_atr_v4_5.time = {}

-- Size: Time
box_boxoptions_solatradereporting_atr_v4_5.time.size = 6

-- Parse: Time
box_boxoptions_solatradereporting_atr_v4_5.time.parse = TvbRange.string

-- Display: Time
box_boxoptions_solatradereporting_atr_v4_5.time.display = function(value)
  if #value < 6 then
    return "Time: "..value
  end

  return "Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Time
box_boxoptions_solatradereporting_atr_v4_5.time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.time.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.time.display(value, buffer, offset, packet, parent)

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    display = "Time: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time at which the trade occurred (Eastern Time) HHMMSS

box_boxoptions_solatradereporting_atr_v4_5.timestamp = {}

-- Size: Timestamp
box_boxoptions_solatradereporting_atr_v4_5.timestamp.size = 6

-- Display: Timestamp
box_boxoptions_solatradereporting_atr_v4_5.timestamp.display = function(value)
  if #value < 6 then
    return "Timestamp: "..value
  end

  return "Timestamp: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Timestamp
box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.timestamp.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Number: Standard TradeId consisting of: Side field: only the first letter of the verb,
-- i.e., "B" for Buy and "S" for Sell InstrumentId and GroupId field TradeId field

box_boxoptions_solatradereporting_atr_v4_5.trade_number = {}

-- Size: Trade Number
box_boxoptions_solatradereporting_atr_v4_5.trade_number.size = 15

-- Display: Trade Number
box_boxoptions_solatradereporting_atr_v4_5.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.trade_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solatradereporting_atr_v4_5.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Possible values: N: Normal – A regular trade O: CrossedOrders – A trade with the same
-- Firm ID on both sides T: TraderCrossedOrders – A trade with the same Trader ID on both sides M:
-- TPR Trade – A trade done by a Third Party Router P: PIP – A trade done at the end of a PIP
-- auction F: FirmDo – A trade resulting from a Directed Order A: AsOf – A trade entered by the BOX
-- MOC to correct a trade executed on a previous day E: Late – A trade entered by the BOX MOC to
-- correct a trade executed on the same day S: Solicitation – A trade done as part of a Solicitation
-- auction I: Facilitation – A trade done as part of a Facilitation auction R: FloorTrade C:
-- Customer Cross Orders or Qualified Contingent Cross Orders

box_boxoptions_solatradereporting_atr_v4_5.trade_type = {}

-- Size: Trade Type
box_boxoptions_solatradereporting_atr_v4_5.trade_type.size = 1

-- Parse: Trade Type
box_boxoptions_solatradereporting_atr_v4_5.trade_type.parse = TvbRange.string

-- Display: Trade Type
box_boxoptions_solatradereporting_atr_v4_5.trade_type.labels = {
  ["O"] = "Trade Type: Crossed Orders A Trade With The Same Firm Id On Both Sides (O)",
  ["T"] = "Trade Type: Trader Crossed Orders A Trade With The Same Trader Id On Both Sides (T)",
  ["M"] = "Trade Type: Tpr Trade A Trade Done By A Third Party Router (M)",
  ["P"] = "Trade Type: Pip A Trade Done At The End Of A Pip Auction (P)",
  ["F"] = "Trade Type: Firm Do A Trade Resulting From A Directed Order (F)",
  ["A"] = "Trade Type: As Of A Trade Entered By The Box Moc To Correct A Trade Executed On A Previous Day (A)",
  ["E"] = "Trade Type: Late A Trade Entered By The Box Moc To Correct A Trade Executed On The Same Day (E)",
  ["S"] = "Trade Type: Solicitation A Trade Done As Part Of A Solicitation Auction (S)",
  ["I"] = "Trade Type: Facilitation A Trade Done As Part Of A Facilitation Auction (I)",
  ["R"] = "Trade Type: Floor Trade (R)",
  ["C"] = "Trade Type: Customer Cross Orders Or Qualified Contingent Cross Orders (C)",
}

box_boxoptions_solatradereporting_atr_v4_5.trade_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.trade_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.trade_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Type: Side of the trader in the present trade B: Buy S: Sell

box_boxoptions_solatradereporting_atr_v4_5.transaction_type = {}

-- Size: Transaction Type
box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size = 1

-- Parse: Transaction Type
box_boxoptions_solatradereporting_atr_v4_5.transaction_type.parse = TvbRange.string

-- Display: Transaction Type
box_boxoptions_solatradereporting_atr_v4_5.transaction_type.labels = {
  ["B"] = "Transaction Type: Buy (B)",
  ["S"] = "Transaction Type: Sell (S)",
}

box_boxoptions_solatradereporting_atr_v4_5.transaction_type.display = function(value)
  return box_boxoptions_solatradereporting_atr_v4_5.transaction_type.labels[value] or "Transaction Type: Unknown("..value..")"
end

-- Dissect: Transaction Type
box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.transaction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unique Transaction Id: Unique Identification for this message. Applies to: Trade (30) Trade
-- Cancel (31) Allocation (40) Allocation Cancel (41)

box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id = {}

-- Size: Unique Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size = 10

-- Display: Unique Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.display = function(value)
  return "Unique Transaction Id: "..value
end

-- Dissect: Unique Transaction Id
box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.unique_transaction_id, range, value, "Unique Transaction Id: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.unique_transaction_id, range, value, "Unique Transaction Id: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Unique Transaction Id is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.unique_transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Identifies the User for a connection. The Username must be configured by BOX MOC
-- (Please contact BOX MOC for details)

box_boxoptions_solatradereporting_atr_v4_5.username = {}

-- Size: Username
box_boxoptions_solatradereporting_atr_v4_5.username.size = 8

-- Parse: Username
box_boxoptions_solatradereporting_atr_v4_5.username.parse = TvbRange.string

-- Display: Username
box_boxoptions_solatradereporting_atr_v4_5.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
box_boxoptions_solatradereporting_atr_v4_5.username.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.username.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solatradereporting_atr_v4_5.username.parse(range)
  local display = box_boxoptions_solatradereporting_atr_v4_5.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Volume of the trade Right justified, Zero padded

box_boxoptions_solatradereporting_atr_v4_5.volume = {}

-- Size: Volume
box_boxoptions_solatradereporting_atr_v4_5.volume.size = 8

-- Display: Volume
box_boxoptions_solatradereporting_atr_v4_5.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
box_boxoptions_solatradereporting_atr_v4_5.volume.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.volume.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.volume, range, value, "Volume: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.volume, range, value, "Volume: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.not_a_number, "Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solatradereporting_atr_v4_5.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Strike Price

box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price = {}

-- Display: Scaled Strike Price
box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike Price with an unrecognised code
box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display_uncoded = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike Price
box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solatradereporting_atr_v4_5.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:string()
  local strike_price_fraction_indicator_range = buffer(offset + length, box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size)
  local strike_price_fraction_indicator = strike_price_fraction_indicator_range:string()

  local value
  local display
  if strike_price_fraction_indicator == "0" then
    value = mantissa
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "1" then
    value = mantissa / (10 ^ 1)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "2" then
    value = mantissa / (10 ^ 2)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "3" then
    value = mantissa / (10 ^ 3)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "4" then
    value = mantissa / (10 ^ 4)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "5" then
    value = mantissa / (10 ^ 5)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "6" then
    value = mantissa / (10 ^ 6)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "7" then
    value = mantissa / (10 ^ 7)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "8" then
    value = mantissa / (10 ^ 8)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "9" then
    value = mantissa / (10 ^ 9)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "A" then
    value = -mantissa
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "B" then
    value = -mantissa / (10 ^ 1)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "C" then
    value = -mantissa / (10 ^ 2)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "D" then
    value = -mantissa / (10 ^ 3)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "E" then
    value = -mantissa / (10 ^ 4)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "F" then
    value = -mantissa / (10 ^ 5)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  elseif strike_price_fraction_indicator == "G" then
    value = -mantissa / (10 ^ 6)
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display(value)
  else
    value = mantissa
    display = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.scaled_strike_price, buffer(offset, length + box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size), value, display)
  local mantissa_display = box_boxoptions_solatradereporting_atr_v4_5.strike_price.display(mantissa)
  local strike_price_fraction_indicator_display = box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.display(strike_price_fraction_indicator)

  tree.add(field_tree, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price, range, mantissa, mantissa_display)
  tree.add(field_tree, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.strike_price_fraction_indicator, strike_price_fraction_indicator_range, strike_price_fraction_indicator, strike_price_fraction_indicator_display)

  return offset + length + box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size, value
end


-----------------------------------------------------------------------
-- Dissect Box BoxOptions SolaTradeReporting Atr 4.5
-----------------------------------------------------------------------

-- ***********************************************************************
-- Error Message: The guide heads this message up to 112 bytes, while the fields it states measure
-- 114 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.error_message = {}

-- Size: Error Message
box_boxoptions_solatradereporting_atr_v4_5.error_message.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.error_code.size + 
  box_boxoptions_solatradereporting_atr_v4_5.error_text.size

-- Display: Error Message
box_boxoptions_solatradereporting_atr_v4_5.error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Message
box_boxoptions_solatradereporting_atr_v4_5.error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Message Type: N
  index, reference_message_type = box_boxoptions_solatradereporting_atr_v4_5.reference_message_type.dissect(buffer, index, packet, parent)

  -- Error Code: N
  index, error_code = box_boxoptions_solatradereporting_atr_v4_5.error_code.dissect(buffer, index, packet, parent)

  -- Error Text: A
  index, error_text = box_boxoptions_solatradereporting_atr_v4_5.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Message
box_boxoptions_solatradereporting_atr_v4_5.error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.error_message, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Acknowledgement Message: Action

box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_message = {}

-- Display: Acknowledgement Message
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_message.display = function(packet, parent, length)
  return "Acknowledgement Message"
end


-- Dissect: Acknowledgement Message
box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Give Up Cancel: The guide states this message as having the same structure as message type 50,
-- whose fields are written out here. The guide heads this message 216 bytes, while the fields it
-- states measure 236 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel = {}

-- Size: Give Up Cancel
box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_source.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Give Up Cancel
box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Give Up Cancel
box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Give Up Source: A
  index, give_up_source = box_boxoptions_solatradereporting_atr_v4_5.give_up_source.dissect(buffer, index, packet, parent)

  -- Give Up Destination: A
  index, give_up_destination = box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Give Up Cancel
box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up_cancel, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Give Up: The guide heads this message 220 bytes, while the fields it states measure 236 including
-- the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.give_up = {}

-- Size: Give Up
box_boxoptions_solatradereporting_atr_v4_5.give_up.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_source.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Give Up
box_boxoptions_solatradereporting_atr_v4_5.give_up.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Give Up
box_boxoptions_solatradereporting_atr_v4_5.give_up.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Give Up Source: A
  index, give_up_source = box_boxoptions_solatradereporting_atr_v4_5.give_up_source.dissect(buffer, index, packet, parent)

  -- Give Up Destination: A
  index, give_up_destination = box_boxoptions_solatradereporting_atr_v4_5.give_up_destination.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Give Up
box_boxoptions_solatradereporting_atr_v4_5.give_up.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.give_up, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.give_up.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.give_up.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.give_up.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Allocation Cancel: The guide states this message as having the same structure as message type 30,
-- whose fields are written out here. The guide heads this message 212 bytes, while the fields it
-- states measure 228 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel = {}

-- Size: Allocation Cancel
box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Allocation Cancel
box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation Cancel
box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation Cancel
box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.allocation_cancel, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Allocation: The guide states this message as having the same structure as message type 30, whose
-- fields are written out here. The guide heads this message 212 bytes, while the fields it states
-- measure 228 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.allocation = {}

-- Size: Allocation
box_boxoptions_solatradereporting_atr_v4_5.allocation.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Allocation
box_boxoptions_solatradereporting_atr_v4_5.allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation
box_boxoptions_solatradereporting_atr_v4_5.allocation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation
box_boxoptions_solatradereporting_atr_v4_5.allocation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.allocation, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.allocation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.allocation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel: The guide states this message as having the same structure as message type 30,
-- whose fields are written out here. The guide heads this message 212 bytes, while the fields it
-- states measure 228 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.trade_cancel = {}

-- Size: Trade Cancel
box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Trade Cancel
box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel
box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel
box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade_cancel, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade: The guide heads this message 212 bytes, while the fields it states measure 228 including
-- the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.trade = {}

-- Size: Trade
box_boxoptions_solatradereporting_atr_v4_5.trade.size =
  box_boxoptions_solatradereporting_atr_v4_5.trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.transaction_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.timestamp.size + 
  box_boxoptions_solatradereporting_atr_v4_5.symbol.size + 
  box_boxoptions_solatradereporting_atr_v4_5.expiration_date.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.strike_price_fraction_indicator.size + 
  box_boxoptions_solatradereporting_atr_v4_5.option_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.price.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_order_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.size + 
  box_boxoptions_solatradereporting_atr_v4_5.trade_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.size + 
  box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Trade
box_boxoptions_solatradereporting_atr_v4_5.trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade
box_boxoptions_solatradereporting_atr_v4_5.trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Number: A
  index, trade_number = box_boxoptions_solatradereporting_atr_v4_5.trade_number.dissect(buffer, index, packet, parent)

  -- Transaction Type: A
  index, transaction_type = box_boxoptions_solatradereporting_atr_v4_5.transaction_type.dissect(buffer, index, packet, parent)

  -- Timestamp: A
  index, timestamp = box_boxoptions_solatradereporting_atr_v4_5.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: A
  index, symbol = box_boxoptions_solatradereporting_atr_v4_5.symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: A
  index, expiration_date = box_boxoptions_solatradereporting_atr_v4_5.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: N
  index, strike_price = box_boxoptions_solatradereporting_atr_v4_5.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Fraction Indicator: A (read by Strike Price)

  -- Option Type: A
  index, option_type = box_boxoptions_solatradereporting_atr_v4_5.option_type.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Price: Decimal:4
  index, price = box_boxoptions_solatradereporting_atr_v4_5.price.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Executing Broker: N
  index, executing_broker = box_boxoptions_solatradereporting_atr_v4_5.executing_broker.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Client Order Id: A
  index, client_order_id = box_boxoptions_solatradereporting_atr_v4_5.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Liquidity Status: A
  index, liquidity_status = box_boxoptions_solatradereporting_atr_v4_5.liquidity_status.dissect(buffer, index, packet, parent)

  -- Trade Type: A
  index, trade_type = box_boxoptions_solatradereporting_atr_v4_5.trade_type.dissect(buffer, index, packet, parent)

  -- Opposite Account Type: A
  index, opposite_account_type = box_boxoptions_solatradereporting_atr_v4_5.opposite_account_type.dissect(buffer, index, packet, parent)

  -- Participant Session Name: A
  index, participant_session_name = box_boxoptions_solatradereporting_atr_v4_5.participant_session_name.dissect(buffer, index, packet, parent)

  -- Unique Transaction Id: N
  index, unique_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.unique_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Transaction Id: N
  index, parent_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.parent_transaction_id.dissect(buffer, index, packet, parent)

  -- Opposite Executing Broker: N
  index, opposite_executing_broker = box_boxoptions_solatradereporting_atr_v4_5.opposite_executing_broker.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade
box_boxoptions_solatradereporting_atr_v4_5.trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.trade, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Signon Acknowledgment

box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment = {}

-- Size: Client Signon Acknowledgment
box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.size =
  box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.size

-- Display: Client Signon Acknowledgment
box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Signon Acknowledgment
box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last User Sequence Number: N
  index, last_user_sequence_number = box_boxoptions_solatradereporting_atr_v4_5.last_user_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Signon Acknowledgment
box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_signon_acknowledgment, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Trading: Action

box_boxoptions_solatradereporting_atr_v4_5.end_of_trading = {}

-- Display: End Of Trading
box_boxoptions_solatradereporting_atr_v4_5.end_of_trading.display = function(packet, parent, length)
  return "End Of Trading"
end


-- Dissect: End Of Trading
box_boxoptions_solatradereporting_atr_v4_5.end_of_trading.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.end_of_trading.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Restart Accepted: Action

box_boxoptions_solatradereporting_atr_v4_5.restart_accepted = {}

-- Display: Restart Accepted
box_boxoptions_solatradereporting_atr_v4_5.restart_accepted.display = function(packet, parent, length)
  return "Restart Accepted"
end


-- Dissect: Restart Accepted
box_boxoptions_solatradereporting_atr_v4_5.restart_accepted.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.restart_accepted.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Circuit Assurance: Action

box_boxoptions_solatradereporting_atr_v4_5.circuit_assurance = {}

-- Display: Circuit Assurance
box_boxoptions_solatradereporting_atr_v4_5.circuit_assurance.display = function(packet, parent, length)
  return "Circuit Assurance"
end


-- Dissect: Circuit Assurance
box_boxoptions_solatradereporting_atr_v4_5.circuit_assurance.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.circuit_assurance.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Day: Action

box_boxoptions_solatradereporting_atr_v4_5.start_of_day = {}

-- Display: Start Of Day
box_boxoptions_solatradereporting_atr_v4_5.start_of_day.display = function(packet, parent, length)
  return "Start Of Day"
end


-- Dissect: Start Of Day
box_boxoptions_solatradereporting_atr_v4_5.start_of_day.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.start_of_day.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Message: The message the header dispatches to, chosen by its message type.

box_boxoptions_solatradereporting_atr_v4_5.server_message = {}

-- Dispatch: Server Message
box_boxoptions_solatradereporting_atr_v4_5.server_message.dispatch = {
  ["00"] = box_boxoptions_solatradereporting_atr_v4_5.start_of_day.dissect,
  ["02"] = box_boxoptions_solatradereporting_atr_v4_5.circuit_assurance.dissect,
  ["05"] = box_boxoptions_solatradereporting_atr_v4_5.restart_accepted.dissect,
  ["08"] = box_boxoptions_solatradereporting_atr_v4_5.end_of_trading.dissect,
  ["10"] = box_boxoptions_solatradereporting_atr_v4_5.client_signon_acknowledgment.dissect,
  ["30"] = box_boxoptions_solatradereporting_atr_v4_5.trade.dissect,
  ["31"] = box_boxoptions_solatradereporting_atr_v4_5.trade_cancel.dissect,
  ["40"] = box_boxoptions_solatradereporting_atr_v4_5.allocation.dissect,
  ["41"] = box_boxoptions_solatradereporting_atr_v4_5.allocation_cancel.dissect,
  ["50"] = box_boxoptions_solatradereporting_atr_v4_5.give_up.dissect,
  ["51"] = box_boxoptions_solatradereporting_atr_v4_5.give_up_cancel.dissect,
  ["98"] = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_message.dissect,
  ["99"] = box_boxoptions_solatradereporting_atr_v4_5.error_message.dissect,
}

-- Dissect: Server Message
box_boxoptions_solatradereporting_atr_v4_5.server_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = box_boxoptions_solatradereporting_atr_v4_5.server_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Atr message header, twenty eight bytes opening every message either way

box_boxoptions_solatradereporting_atr_v4_5.message_header = {}

-- Size: Message Header
box_boxoptions_solatradereporting_atr_v4_5.message_header.size =
  box_boxoptions_solatradereporting_atr_v4_5.source.size + 
  box_boxoptions_solatradereporting_atr_v4_5.destination.size + 
  box_boxoptions_solatradereporting_atr_v4_5.message_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.message_flag.size + 
  box_boxoptions_solatradereporting_atr_v4_5.control_byte.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sequence_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.size

-- Display: Message Header
box_boxoptions_solatradereporting_atr_v4_5.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
box_boxoptions_solatradereporting_atr_v4_5.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source: A
  index, source = box_boxoptions_solatradereporting_atr_v4_5.source.dissect(buffer, index, packet, parent)

  -- Destination: A
  index, destination = box_boxoptions_solatradereporting_atr_v4_5.destination.dissect(buffer, index, packet, parent)

  -- Message Type: N
  index, message_type = box_boxoptions_solatradereporting_atr_v4_5.message_type.dissect(buffer, index, packet, parent)

  -- Message Flag: A
  index, message_flag = box_boxoptions_solatradereporting_atr_v4_5.message_flag.dissect(buffer, index, packet, parent)

  -- Control Byte: A
  index, control_byte = box_boxoptions_solatradereporting_atr_v4_5.control_byte.dissect(buffer, index, packet, parent)

  -- Sequence Number: N
  index, sequence_number = box_boxoptions_solatradereporting_atr_v4_5.sequence_number.dissect(buffer, index, packet, parent)

  -- Acknowledgement Sequence Number: N
  index, acknowledgement_sequence_number = box_boxoptions_solatradereporting_atr_v4_5.acknowledgement_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
box_boxoptions_solatradereporting_atr_v4_5.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.message_header, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Sola Frame: One Atr message sent by the Atr server, opened by the header and closed by an
-- end of text

box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame = {}

-- Display: Server Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.fields = function(buffer, offset, packet, parent, size_of_server_sola_frame)
  local index = offset

  -- Message Header: Struct of 7 fields
  index, message_header = box_boxoptions_solatradereporting_atr_v4_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 20, 2):string()

  -- Server Message: Runtime Type with 13 branches
  index = box_boxoptions_solatradereporting_atr_v4_5.server_message.dissect(buffer, index, packet, parent, message_type)

  -- Sola Message End: A
  if show.delimiters then
    index, sola_message_end = box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.size
  end

  return index
end

-- Dissect: Server Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.dissect = function(buffer, offset, packet, parent, size_of_server_sola_frame)
  local index = offset + size_of_server_sola_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.server_sola_frame, buffer(offset, 0))
    local decoded, failure = pcall(box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.fields, bounded, offset, packet, parent, size_of_server_sola_frame)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_solatradereporting_atr_v4_5.experts.undecoded, "Server Sola Frame does not decode within its "..size_of_server_sola_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sola Frame reads "..(failure - offset).." of its "..size_of_server_sola_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_sola_frame)
    local display = box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.fields, bounded, offset, packet, parent, size_of_server_sola_frame)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_solatradereporting_atr_v4_5.experts.undecoded, "Server Sola Frame does not decode within its "..size_of_server_sola_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sola Frame reads "..(failure - offset).." of its "..size_of_server_sola_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Sola Frame
local server_sola_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 3
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: Atr message sent by the Atr server, opened by the header and closed by an end of
-- text

box_boxoptions_solatradereporting_atr_v4_5.server_packet = {}

-- Verify required size of Tcp packet
box_boxoptions_solatradereporting_atr_v4_5.server_packet.requiredsize = function(buffer)
  return buffer:len() >= box_boxoptions_solatradereporting_atr_v4_5.message_header.size
end

-- Dissect Server Packet
box_boxoptions_solatradereporting_atr_v4_5.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Sola Frame
  local end_of_payload = buffer:len()

  -- Server Sola Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_sola_frame = server_sola_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_sola_frame):tvb()
      index = box_boxoptions_solatradereporting_atr_v4_5.server_sola_frame.dissect(frame, index, packet, parent, size_of_server_sola_frame)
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
-- Delete Give Up: The guide states this message as having the same structure as message type 44,
-- whose fields are written out here.

box_boxoptions_solatradereporting_atr_v4_5.delete_give_up = {}

-- Size: Delete Give Up
box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size

-- Display: Delete Give Up
box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Give Up
box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Give Up
box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.delete_give_up, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Give Up: The guide states this message as having the same structure as message type 42,
-- whose fields are written out here. The guide heads this message 106 bytes, while the fields it
-- states measure 122 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.modify_give_up = {}

-- Size: Modify Give Up
box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Modify Give Up
box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Give Up
box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  -- Give Up Firm: A
  index, give_up_firm = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Additional Firm: N
  index, additional_firm = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Give Up
box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.modify_give_up, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Give Up: The guide states this message as having the same structure as message type 42, whose
-- fields are written out here. The guide heads this message 106 bytes, while the fields it states
-- measure 122 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.new_give_up = {}

-- Size: New Give Up
box_boxoptions_solatradereporting_atr_v4_5.new_give_up.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: New Give Up
box_boxoptions_solatradereporting_atr_v4_5.new_give_up.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Give Up
box_boxoptions_solatradereporting_atr_v4_5.new_give_up.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  -- Give Up Firm: A
  index, give_up_firm = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Additional Firm: N
  index, additional_firm = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Give Up
box_boxoptions_solatradereporting_atr_v4_5.new_give_up.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.new_give_up, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.new_give_up.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.new_give_up.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.new_give_up.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Allocation

box_boxoptions_solatradereporting_atr_v4_5.delete_allocation = {}

-- Size: Delete Allocation
box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size

-- Display: Delete Allocation
box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Allocation
box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Allocation
box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.delete_allocation, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Allocation: The guide states this message as having the same structure as message type 42,
-- whose fields are written out here. The guide heads this message 106 bytes, while the fields it
-- states measure 122 including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.modify_allocation = {}

-- Size: Modify Allocation
box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: Modify Allocation
box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Allocation
box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  -- Give Up Firm: A
  index, give_up_firm = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Additional Firm: N
  index, additional_firm = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Allocation
box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.modify_allocation, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Allocation: The guide heads this message 106 bytes, while the fields it states measure 122
-- including the 28 byte header.

box_boxoptions_solatradereporting_atr_v4_5.new_allocation = {}

-- Size: New Allocation
box_boxoptions_solatradereporting_atr_v4_5.new_allocation.size =
  box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.volume.size + 
  box_boxoptions_solatradereporting_atr_v4_5.account_type.size + 
  box_boxoptions_solatradereporting_atr_v4_5.open_close.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_account_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.size + 
  box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.size + 
  box_boxoptions_solatradereporting_atr_v4_5.client_memo.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_firm.size + 
  box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.size

-- Display: New Allocation
box_boxoptions_solatradereporting_atr_v4_5.new_allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Allocation
box_boxoptions_solatradereporting_atr_v4_5.new_allocation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Transaction Id: N
  index, reference_transaction_id = box_boxoptions_solatradereporting_atr_v4_5.reference_transaction_id.dissect(buffer, index, packet, parent)

  -- Reference Trade Number: A
  index, reference_trade_number = box_boxoptions_solatradereporting_atr_v4_5.reference_trade_number.dissect(buffer, index, packet, parent)

  -- Give Up Firm: A
  index, give_up_firm = box_boxoptions_solatradereporting_atr_v4_5.give_up_firm.dissect(buffer, index, packet, parent)

  -- Volume: N
  index, volume = box_boxoptions_solatradereporting_atr_v4_5.volume.dissect(buffer, index, packet, parent)

  -- Account Type: A
  index, account_type = box_boxoptions_solatradereporting_atr_v4_5.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: A
  index, open_close = box_boxoptions_solatradereporting_atr_v4_5.open_close.dissect(buffer, index, packet, parent)

  -- Client Account Number: A
  index, client_account_number = box_boxoptions_solatradereporting_atr_v4_5.client_account_number.dissect(buffer, index, packet, parent)

  -- Sub Trader Id: A
  index, sub_trader_id = box_boxoptions_solatradereporting_atr_v4_5.sub_trader_id.dissect(buffer, index, packet, parent)

  -- Cmta Broker: N
  index, cmta_broker = box_boxoptions_solatradereporting_atr_v4_5.cmta_broker.dissect(buffer, index, packet, parent)

  -- Client Memo: A
  index, client_memo = box_boxoptions_solatradereporting_atr_v4_5.client_memo.dissect(buffer, index, packet, parent)

  -- Additional Firm: N
  index, additional_firm = box_boxoptions_solatradereporting_atr_v4_5.additional_firm.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: A
  index, additional_client_memo = box_boxoptions_solatradereporting_atr_v4_5.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Allocation
box_boxoptions_solatradereporting_atr_v4_5.new_allocation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.new_allocation, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.new_allocation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.new_allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.new_allocation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Signon

box_boxoptions_solatradereporting_atr_v4_5.client_signon = {}

-- Size: Client Signon
box_boxoptions_solatradereporting_atr_v4_5.client_signon.size =
  box_boxoptions_solatradereporting_atr_v4_5.member_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.size + 
  box_boxoptions_solatradereporting_atr_v4_5.protocol_version.size + 
  box_boxoptions_solatradereporting_atr_v4_5.time.size + 
  box_boxoptions_solatradereporting_atr_v4_5.username.size + 
  box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.size

-- Display: Client Signon
box_boxoptions_solatradereporting_atr_v4_5.client_signon.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Signon
box_boxoptions_solatradereporting_atr_v4_5.client_signon.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Member Number: N
  index, member_number = box_boxoptions_solatradereporting_atr_v4_5.member_number.dissect(buffer, index, packet, parent)

  -- Initial Sequence Number: N
  index, initial_sequence_number = box_boxoptions_solatradereporting_atr_v4_5.initial_sequence_number.dissect(buffer, index, packet, parent)

  -- Protocol Version: A
  index, protocol_version = box_boxoptions_solatradereporting_atr_v4_5.protocol_version.dissect(buffer, index, packet, parent)

  -- Time: N
  index, time = box_boxoptions_solatradereporting_atr_v4_5.time.dissect(buffer, index, packet, parent)

  -- Username: X
  index, username = box_boxoptions_solatradereporting_atr_v4_5.username.dissect(buffer, index, packet, parent)

  -- Password Md 5 Encryption: X
  index, password_md_5_encryption = box_boxoptions_solatradereporting_atr_v4_5.password_md_5_encryption.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Signon
box_boxoptions_solatradereporting_atr_v4_5.client_signon.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_signon, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.client_signon.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.client_signon.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.client_signon.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Restart Request

box_boxoptions_solatradereporting_atr_v4_5.restart_request = {}

-- Size: Restart Request
box_boxoptions_solatradereporting_atr_v4_5.restart_request.size =
  box_boxoptions_solatradereporting_atr_v4_5.sequence_number.size

-- Display: Restart Request
box_boxoptions_solatradereporting_atr_v4_5.restart_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Restart Request
box_boxoptions_solatradereporting_atr_v4_5.restart_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: N
  index, sequence_number = box_boxoptions_solatradereporting_atr_v4_5.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Restart Request
box_boxoptions_solatradereporting_atr_v4_5.restart_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.restart_request, buffer(offset, 0))
    local index = box_boxoptions_solatradereporting_atr_v4_5.restart_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solatradereporting_atr_v4_5.restart_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solatradereporting_atr_v4_5.restart_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Circuit Response: Action

box_boxoptions_solatradereporting_atr_v4_5.circuit_response = {}

-- Display: Circuit Response
box_boxoptions_solatradereporting_atr_v4_5.circuit_response.display = function(packet, parent, length)
  return "Circuit Response"
end


-- Dissect: Circuit Response
box_boxoptions_solatradereporting_atr_v4_5.circuit_response.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.circuit_response.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Day Acknowledgement: Action

box_boxoptions_solatradereporting_atr_v4_5.start_of_day_acknowledgement = {}

-- Display: Start Of Day Acknowledgement
box_boxoptions_solatradereporting_atr_v4_5.start_of_day_acknowledgement.display = function(packet, parent, length)
  return "Start Of Day Acknowledgement"
end


-- Dissect: Start Of Day Acknowledgement
box_boxoptions_solatradereporting_atr_v4_5.start_of_day_acknowledgement.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solatradereporting_atr_v4_5.start_of_day_acknowledgement.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Message: The message the header dispatches to, chosen by its message type.

box_boxoptions_solatradereporting_atr_v4_5.client_message = {}

-- Dispatch: Client Message
box_boxoptions_solatradereporting_atr_v4_5.client_message.dispatch = {
  ["01"] = box_boxoptions_solatradereporting_atr_v4_5.start_of_day_acknowledgement.dissect,
  ["03"] = box_boxoptions_solatradereporting_atr_v4_5.circuit_response.dissect,
  ["04"] = box_boxoptions_solatradereporting_atr_v4_5.restart_request.dissect,
  ["09"] = box_boxoptions_solatradereporting_atr_v4_5.client_signon.dissect,
  ["42"] = box_boxoptions_solatradereporting_atr_v4_5.new_allocation.dissect,
  ["43"] = box_boxoptions_solatradereporting_atr_v4_5.modify_allocation.dissect,
  ["44"] = box_boxoptions_solatradereporting_atr_v4_5.delete_allocation.dissect,
  ["52"] = box_boxoptions_solatradereporting_atr_v4_5.new_give_up.dissect,
  ["53"] = box_boxoptions_solatradereporting_atr_v4_5.modify_give_up.dissect,
  ["54"] = box_boxoptions_solatradereporting_atr_v4_5.delete_give_up.dissect,
}

-- Dissect: Client Message
box_boxoptions_solatradereporting_atr_v4_5.client_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = box_boxoptions_solatradereporting_atr_v4_5.client_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Sola Frame: One Atr message sent by the participant, opened by the header and closed by an
-- end of text

box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame = {}

-- Display: Client Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.fields = function(buffer, offset, packet, parent, size_of_client_sola_frame)
  local index = offset

  -- Message Header: Struct of 7 fields
  index, message_header = box_boxoptions_solatradereporting_atr_v4_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 20, 2):string()

  -- Client Message: Runtime Type with 10 branches
  index = box_boxoptions_solatradereporting_atr_v4_5.client_message.dissect(buffer, index, packet, parent, message_type)

  -- Sola Message End: A
  if show.delimiters then
    index, sola_message_end = box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solatradereporting_atr_v4_5.sola_message_end.size
  end

  return index
end

-- Dissect: Client Sola Frame
box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.dissect = function(buffer, offset, packet, parent, size_of_client_sola_frame)
  local index = offset + size_of_client_sola_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5.fields.client_sola_frame, buffer(offset, 0))
    local decoded, failure = pcall(box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.fields, bounded, offset, packet, parent, size_of_client_sola_frame)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_solatradereporting_atr_v4_5.experts.undecoded, "Client Sola Frame does not decode within its "..size_of_client_sola_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sola Frame reads "..(failure - offset).." of its "..size_of_client_sola_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_sola_frame)
    local display = box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.fields, bounded, offset, packet, parent, size_of_client_sola_frame)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_solatradereporting_atr_v4_5.experts.undecoded, "Client Sola Frame does not decode within its "..size_of_client_sola_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_solatradereporting_atr_v4_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sola Frame reads "..(failure - offset).." of its "..size_of_client_sola_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Sola Frame
local client_sola_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 3
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: Atr message sent by the participant, opened by the header and closed by an end of
-- text

box_boxoptions_solatradereporting_atr_v4_5.client_packet = {}

-- Verify required size of Tcp packet
box_boxoptions_solatradereporting_atr_v4_5.client_packet.requiredsize = function(buffer)
  return buffer:len() >= box_boxoptions_solatradereporting_atr_v4_5.message_header.size
end

-- Dissect Client Packet
box_boxoptions_solatradereporting_atr_v4_5.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Sola Frame
  local end_of_payload = buffer:len()

  -- Client Sola Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_sola_frame = client_sola_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_sola_frame):tvb()
      index = box_boxoptions_solatradereporting_atr_v4_5.client_sola_frame.dissect(frame, index, packet, parent, size_of_client_sola_frame)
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
function omi_box_boxoptions_solatradereporting_atr_v4_5.init()
end

-- Connection roles for Box BoxOptions SolaTradeReporting Atr 4.5: Client is the initiator, Server is the acceptor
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
box_boxoptions_solatradereporting_atr_v4_5.role = function(packet, buffer)
  if omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.acceptor_port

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
    if buffer ~= nil and not box_boxoptions_solatradereporting_atr_v4_5.client_packet.fingerprint(buffer) and box_boxoptions_solatradereporting_atr_v4_5.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_box_boxoptions_solatradereporting_atr_v4_5.prefs.swap_sides then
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
box_boxoptions_solatradereporting_atr_v4_5.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Box BoxOptions SolaTradeReporting Atr 4.5
function omi_box_boxoptions_solatradereporting_atr_v4_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_box_boxoptions_solatradereporting_atr_v4_5.name

  local role = box_boxoptions_solatradereporting_atr_v4_5.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5, buffer(), omi_box_boxoptions_solatradereporting_atr_v4_5.description, "("..buffer:len().." Bytes)")
    return box_boxoptions_solatradereporting_atr_v4_5.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_box_boxoptions_solatradereporting_atr_v4_5, buffer(), omi_box_boxoptions_solatradereporting_atr_v4_5.description, "("..buffer:len().." Bytes)")
  return box_boxoptions_solatradereporting_atr_v4_5.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
box_boxoptions_solatradereporting_atr_v4_5.client_packet.fingerprint = function(buffer)
  if buffer:len() < 10 then
    return false
  end

  local message_type = buffer(8, 2):string()

  -- Start Of Day Acknowledgement
  if message_type == "01" then
    return true
  end

  -- Circuit Response
  if message_type == "03" then
    return true
  end

  -- Restart Request
  if message_type == "04" then
    return true
  end

  -- Client Signon
  if message_type == "09" then
    return true
  end

  -- New Allocation
  if message_type == "42" then
    return true
  end

  -- Modify Allocation
  if message_type == "43" then
    return true
  end

  -- Delete Allocation
  if message_type == "44" then
    return true
  end

  -- New Give Up
  if message_type == "52" then
    return true
  end

  -- Modify Give Up
  if message_type == "53" then
    return true
  end

  -- Delete Give Up
  if message_type == "54" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
box_boxoptions_solatradereporting_atr_v4_5.server_packet.fingerprint = function(buffer)
  if buffer:len() < 10 then
    return false
  end

  local message_type = buffer(8, 2):string()

  -- Start Of Day
  if message_type == "00" then
    return true
  end

  -- Circuit Assurance
  if message_type == "02" then
    return true
  end

  -- Restart Accepted
  if message_type == "05" then
    return true
  end

  -- End Of Trading
  if message_type == "08" then
    return true
  end

  -- Client Signon Acknowledgment
  if message_type == "10" then
    return true
  end

  -- Trade
  if message_type == "30" then
    return true
  end

  -- Trade Cancel
  if message_type == "31" then
    return true
  end

  -- Allocation
  if message_type == "40" then
    return true
  end

  -- Allocation Cancel
  if message_type == "41" then
    return true
  end

  -- Give Up
  if message_type == "50" then
    return true
  end

  -- Give Up Cancel
  if message_type == "51" then
    return true
  end

  -- Acknowledgement Message
  if message_type == "98" then
    return true
  end

  -- Error Message
  if message_type == "99" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Box BoxOptions SolaTradeReporting Atr 4.5 (Tcp)
local function omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not box_boxoptions_solatradereporting_atr_v4_5.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not box_boxoptions_solatradereporting_atr_v4_5.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_box_boxoptions_solatradereporting_atr_v4_5
  omi_box_boxoptions_solatradereporting_atr_v4_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Box BoxOptions SolaTradeReporting Atr 4.5 (Tcp)
local function omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not box_boxoptions_solatradereporting_atr_v4_5.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not box_boxoptions_solatradereporting_atr_v4_5.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_box_boxoptions_solatradereporting_atr_v4_5
  omi_box_boxoptions_solatradereporting_atr_v4_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Box BoxOptions SolaTradeReporting Atr 4.5 (Tcp): apply the heuristic of the sender's connection role
local function omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_heuristic(buffer, packet, parent)
  local role = box_boxoptions_solatradereporting_atr_v4_5.role(packet)
  local initiator = omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_initiator_heuristic
  local acceptor = omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  box_boxoptions_solatradereporting_atr_v4_5.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  box_boxoptions_solatradereporting_atr_v4_5.swap(packet)

  return false
end

-- Register Heuristics for Box BoxOptions SolaTradeReporting Atr 4.5
omi_box_boxoptions_solatradereporting_atr_v4_5:register_heuristic("tcp", omi_box_boxoptions_solatradereporting_atr_v4_5_tcp_heuristic)

-- Register Box BoxOptions SolaTradeReporting Atr 4.5 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_box_boxoptions_solatradereporting_atr_v4_5)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Box Options Market
--   Version: 4.5
--   Date: Tuesday, November 5, 2024
--   Specification: ATR-BX-001E-BOX-SOLA-ATR-Specifications-v4.5.pdf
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
