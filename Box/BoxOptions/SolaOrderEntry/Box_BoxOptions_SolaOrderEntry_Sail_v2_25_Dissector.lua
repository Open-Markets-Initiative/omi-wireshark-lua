-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Box BoxOptions SolaOrderEntry Sail 2.25 Protocol
local omi_box_boxoptions_solaorderentry_sail_v2_25 = Proto("Omi.Box.BoxOptions.SolaOrderEntry.Sail.v2.25", "Box BoxOptions SolaOrderEntry Sail 2.25")

-- Protocol table
local box_boxoptions_solaorderentry_sail_v2_25 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Box BoxOptions SolaOrderEntry Sail 2.25 Fields
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.account_type = ProtoField.new("Account Type", "box.boxoptions.solaorderentry.sail.v2.25.accounttype", ftypes.STRING, nil, nil, nil, "6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional Customer W: Broker Dealer cleared as Customer X: Away Market Maker")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.account_type_filter = ProtoField.new("Account Type Filter", "box.boxoptions.solaorderentry.sail.v2.25.accounttypefilter", ftypes.STRING, nil, nil, nil, "Stated inline as String (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.action = ProtoField.new("Action", "box.boxoptions.solaorderentry.sail.v2.25.action", ftypes.STRING, nil, nil, nil, "Q: Quantity Update S: Shelved U: Un-shelved")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.active_y_on_n_off = ProtoField.new("Active Y On N Off", "box.boxoptions.solaorderentry.sail.v2.25.activeyonnoff", ftypes.STRING, nil, nil, nil, "Y: Yes N: No")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_client_memo = ProtoField.new("Additional Client Memo", "box.boxoptions.solaorderentry.sail.v2.25.additionalclientmemo", ftypes.STRING, nil, nil, nil, "Free format text string can be used to transmit additional information for processing. Left justified, right blank filled Format rules: None of the following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31 and 127 and up are not permitted.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_price = ProtoField.new("Additional Price", "box.boxoptions.solaorderentry.sail.v2.25.additionalprice", ftypes.STRING, nil, nil, nil, "Must be left empty for Solicitation")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_quantity = ProtoField.new("Additional Quantity", "box.boxoptions.solaorderentry.sail.v2.25.additionalquantity", ftypes.UINT32, nil, nil, nil, "For OA Auction Entry, indicates the number of contracts the InitO is willing to surrender. For Solicitation, Facilitation and Floor Trade it is used when the field Quantity Term is set to ’B’. It must contain a quantity less than or equal to the quantity being auctioned.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.assigned_price = ProtoField.new("Assigned Price", "box.boxoptions.solaorderentry.sail.v2.25.assignedprice", ftypes.STRING, nil, nil, nil, "Price assigned by the Trading System. Refer toPrice for format details.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id = ProtoField.new("Auction ID", "box.boxoptions.solaorderentry.sail.v2.25.auctionid", ftypes.UINT24, nil, nil, nil, "Identifies the number of an auction (Improvement Phase). It is a sequential number which is unique per Instrument and per Trading Day. Current Auction identifier if the trade occurred during an auction.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id_optional = ProtoField.new("Auction ID Optional", "box.boxoptions.solaorderentry.sail.v2.25.auctionidoptional", ftypes.UINT24, nil, nil, nil, "Identifies the number of an auction (Improvement Phase). It is a sequential number which is unique per Instrument and per Trading Day. Current Auction identifier if the trade occurred during an auction.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_price = ProtoField.new("Auction Price", "box.boxoptions.solaorderentry.sail.v2.25.auctionprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_quantity = ProtoField.new("Auction Quantity", "box.boxoptions.solaorderentry.sail.v2.25.auctionquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_starting_price = ProtoField.new("Auction Starting Price", "box.boxoptions.solaorderentry.sail.v2.25.auctionstartingprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement_occurrence = ProtoField.new("Bulk Quote Acknowledgement Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.bulkquoteacknowledgementoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 1 to 280 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_occurrence = ProtoField.new("Bulk Quote Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.bulkquoteoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 1 to 280 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_additional_client_memo = ProtoField.new("Buying Additional Client Memo", "box.boxoptions.solaorderentry.sail.v2.25.buyingadditionalclientmemo", ftypes.STRING, nil, nil, nil, "Free format text string can be used to transmit additional information for processing. Left justified, right blank filled Format rules: None of the following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31 and 127 and up are not permitted.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_clearing_data = ProtoField.new("Buying Clearing Data", "box.boxoptions.solaorderentry.sail.v2.25.buyingclearingdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Clearing Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_owner_data = ProtoField.new("Buying Owner Data", "box.boxoptions.solaorderentry.sail.v2.25.buyingownerdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Owner Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_post_trading_instruction = ProtoField.new("Buying Post Trading Instruction", "box.boxoptions.solaorderentry.sail.v2.25.buyingposttradinginstruction", ftypes.STRING, nil, nil, nil, "String of characters This field is used for 4 reasons: Specify a CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example: \"C950CG980G#ABC#POOCCOCOCCCP\" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open . Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8: Close . Leg 9: Close . Leg 10: Close")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.calculation_time_interval = ProtoField.new("Calculation Time Interval", "box.boxoptions.solaorderentry.sail.v2.25.calculationtimeinterval", ftypes.UINT32, nil, nil, nil, "Expressed in number of milliseconds")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.cancelled_order_id = ProtoField.new("Cancelled Order Id", "box.boxoptions.solaorderentry.sail.v2.25.cancelledorderid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_data = ProtoField.new("Clearing Data", "box.boxoptions.solaorderentry.sail.v2.25.clearingdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Clearing Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_data_dealer = ProtoField.new("Clearing Data Dealer", "box.boxoptions.solaorderentry.sail.v2.25.clearingdatadealer", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Clearing Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_destination = ProtoField.new("Clearing Destination", "box.boxoptions.solaorderentry.sail.v2.25.clearingdestination", ftypes.STRING, nil, nil, nil, "Identifies a firm referenced in the SOLA® database")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_instruction = ProtoField.new("Clearing Instruction", "box.boxoptions.solaorderentry.sail.v2.25.clearinginstruction", ftypes.STRING, nil, nil, nil, "Client Account Number Following characters are accepted but are not transferred to OCC on trade submissions: > (greater than), < (less than), ‘ (single quote), “ (double quote), & (ampersand)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_operation_mode = ProtoField.new("Clearing Operation Mode", "box.boxoptions.solaorderentry.sail.v2.25.clearingoperationmode", ftypes.STRING, nil, nil, nil, "Indicates the pre-posting action to be taken by the clearing system when a trade has occurred. When this field is filled, the field 'Clearing Destination' must also be filled. Space: No clearing operation C: CMTA (Clearing Member Trading Agreement), firm will be defined in the Clearing Destination field G: Give-Up Firm will be defined in the Clearing Destination field I: Both CMTA and Give-Up firms will be defined in the Post Trading Instruction field The guide states no width for this type. One character is inferred from the values it states, each of which is one character wide.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.client_order_id = ProtoField.new("Client Order Id", "box.boxoptions.solaorderentry.sail.v2.25.clientorderid", ftypes.STRING, nil, nil, nil, "Client Order Id Unique identifier for orders as assigned by participants. Trailing blanks are not significant.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry_occurrence = ProtoField.new("Complex Order Auction Entry Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.complexorderauctionentryoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 2 to 16 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.counterpart_account_type = ProtoField.new("Counterpart Account Type", "box.boxoptions.solaorderentry.sail.v2.25.counterpartaccounttype", ftypes.STRING, nil, nil, nil, "6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional Customer W: Broker Dealer cleared as Customer X: Away Market Maker")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.creation_status = ProtoField.new("Creation Status", "box.boxoptions.solaorderentry.sail.v2.25.creationstatus", ftypes.STRING, nil, nil, nil, "Stated inline as String (1)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.current_session_id = ProtoField.new("Current Session Id", "box.boxoptions.solaorderentry.sail.v2.25.currentsessionid", ftypes.STRING, nil, nil, nil, "Identifies current session ID If set to blank spaces, this means the Participant wants to connect to the current session ID.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_note_cancel_quotes_only_q_quotes_only = ProtoField.new("Disconnection Instruction Note Cancel Quotes Only Q Quotes Only", "box.boxoptions.solaorderentry.sail.v2.25.disconnectioninstructionnotecancelquotesonlyqquotesonly", ftypes.STRING, nil, nil, nil, "Type of cancellation A: All L: Locked O: OrdersOnly Q: QuotesOnly")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_occurrence = ProtoField.new("Disconnection Instruction Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.disconnectioninstructionoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 1 to 99 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.duration_type = ProtoField.new("Duration Type", "box.boxoptions.solaorderentry.sail.v2.25.durationtype", ftypes.STRING, nil, nil, nil, "A: Auction or Kill D: Order is Valid until GTD date (GTD) E: Immediate order, cannot be booked (FAK) F: Valid until instrument expiration (GTC) J: Valid for the current Day only (Day) W: Valid for the current session order only")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.enabled_y_yes_n_no = ProtoField.new("Enabled Y Yes N No", "box.boxoptions.solaorderentry.sail.v2.25.enabledyyesnno", ftypes.STRING, nil, nil, nil, "Y: Yes N: No")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.end_of_text = ProtoField.new("End Of Text", "box.boxoptions.solaorderentry.sail.v2.25.endoftext", ftypes.UINT8, nil, nil, nil, "End of text, a byte of binary 3, closing every Sail message")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.ended_session_id = ProtoField.new("Ended Session Id", "box.boxoptions.solaorderentry.sail.v2.25.endedsessionid", ftypes.STRING, nil, nil, nil, "Identifies current session ID If set to blank spaces, this means the Participant wants to connect to the current session ID.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_code = ProtoField.new("Error Code", "box.boxoptions.solaorderentry.sail.v2.25.errorcode", ftypes.UINT16, nil, nil, nil, "Refer to Error Codes for error code definitions.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_description = ProtoField.new("Error Description", "box.boxoptions.solaorderentry.sail.v2.25.errordescription", ftypes.STRING, nil, nil, nil, "Stated inline as String (100)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_detail = ProtoField.new("Error Detail", "box.boxoptions.solaorderentry.sail.v2.25.errordetail", ftypes.STRING, nil, nil, nil, "Free format text string used to provide additional detail on errors. Left justified, right blank filled Format rules: None of the following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31 and 127 and up.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_message = ProtoField.new("Error Message", "box.boxoptions.solaorderentry.sail.v2.25.errormessage", ftypes.STRING, nil, nil, nil, "Stated inline as String (100)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_position = ProtoField.new("Error Position", "box.boxoptions.solaorderentry.sail.v2.25.errorposition", ftypes.UINT16, nil, nil, nil, "Stated inline as Numeric (4)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.exchange_message_id = ProtoField.new("Exchange Message Id", "box.boxoptions.solaorderentry.sail.v2.25.exchangemessageid", ftypes.STRING, nil, nil, nil, "Identifies a message sent by the exchange for a Participant connection. It represents the exchange identifier of the message for the current session. It is used in a Connection message as a retransmission starting point. If equal to zeroes: start from 1st message of the session. If equal to blanks: start from next message for Participant. If valid Exchange Message ID: start at this message ID or the next message for the Participant. If it contains spaces, it means that this field is not subject to re-transmission.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.executing_participant = ProtoField.new("Executing Participant", "box.boxoptions.solaorderentry.sail.v2.25.executingparticipant", ftypes.STRING, nil, nil, nil, "Contains the digit portion of the Participant ID of the Participant to whom the")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.expected_last_user_sequence_id = ProtoField.new("Expected Last User Sequence Id", "box.boxoptions.solaorderentry.sail.v2.25.expectedlastusersequenceid", ftypes.UINT32, nil, nil, nil, "Identifies all the incoming business messages for one connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required to reset back to 0 (zero), and then increment by 1 for each new business message sent to the Exchange. The same reset is required when the Participant reaches the next maximum User Sequence ID of 99999999 and so on.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.firm_id = ProtoField.new("Firm Id", "box.boxoptions.solaorderentry.sail.v2.25.firmid", ftypes.STRING, nil, nil, nil, "Identifies a firm referenced in the SOLA® database")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.first_user_sequence_id = ProtoField.new("First User Sequence ID", "box.boxoptions.solaorderentry.sail.v2.25.firstusersequenceid", ftypes.UINT32, nil, nil, nil, "Identifies all the incoming business messages for one connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required to reset back to 0 (zero), and then increment by 1 for each new business message sent to the Exchange. The same reset is required when the Participant reaches the next maximum User Sequence ID of 99999999 and so on.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gap_sequence_id = ProtoField.new("Gap Sequence ID", "box.boxoptions.solaorderentry.sail.v2.25.gapsequenceid", ftypes.UINT8, nil, nil, nil, "States a gap in the exchange message sequence")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group = ProtoField.new("Group", "box.boxoptions.solaorderentry.sail.v2.25.group", ftypes.STRING, nil, nil, nil, "Group Identification within the system. A Group is composed of instruments and is usually associated with a specific underlying.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group_state = ProtoField.new("Group State", "box.boxoptions.solaorderentry.sail.v2.25.groupstate", ftypes.STRING, nil, nil, nil, "This parameter indicates the new status of the group. For message type NG, it contains one of the following values: B: Post session C: Consultation Start F: Consultation End I: Prohibited M: Mini-batch N: Market Operation Center Intervention O: Opening P: Pre-opening S: Continuous Trading Session Z: Interrupted")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gtd_date = ProtoField.new("Gtd Date", "box.boxoptions.solaorderentry.sail.v2.25.gtddate", ftypes.STRING, nil, nil, nil, "Must be present if Duration Type is D. Represents the order's last active day.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.hedge_spec = ProtoField.new("Hedge Spec", "box.boxoptions.solaorderentry.sail.v2.25.hedgespec", ftypes.STRING, nil, nil, nil, "H: Hedger S: Speculator")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.id_code_for_the_counterpart_participant = ProtoField.new("Id Code For The Counterpart Participant", "box.boxoptions.solaorderentry.sail.v2.25.idcodeforthecounterpartparticipant", ftypes.STRING, nil, nil, nil, "Identifies a firm referenced in the SOLA® database")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.iml_handling = ProtoField.new("Iml Handling", "box.boxoptions.solaorderentry.sail.v2.25.imlhandling", ftypes.STRING, nil, nil, nil, "All Public Customer Orders sent to BOX must include NBBO filtering instructions: 1. NBBO Filtering and IML Routing: The order is filtered for NBBO and is routed to the best away Exchange if it is executed and BOX is not at NBBO. 2. No NBBO Filtering: The order is not filtered for NBBO. This type of filtering is not acceptable for Public Customer and Broker Dealer origin orders, regardless of whether they are for BOX Participants or not. 3. NBBO Filtering and No IML Routing: Order filtered against NBBO without Inter-Market Linkage routing instructions, the Order being rejected back to the sender if it is marketable at the time of reception and BOX is not at NBBO. For Complex Order, this is the only valid value. 4. InBound ISO order. The order is a Limit and IOC order. It is not filtered against NBBO and not routed away. 5. Contingent Orders: Specifies that the Auction or Floor Trade is contingent and should not be controlled against the NBBO for the execution price. Only used for Solicitation, Facilitation and Floor Trades. The only values supported for Solicitation and Facilitation are 3 and 5. 6. No Exposure for Complex Order Instrument upon entry. Default behaviour for Complex Order Instrument is to be exposed upon entry. Only valid for Complex Order.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.inactivity_interval = ProtoField.new("Inactivity Interval", "box.boxoptions.solaorderentry.sail.v2.25.inactivityinterval", ftypes.UINT8, nil, nil, nil, "Number of missed heartbeats before considering the user disconnected. If set to 0, the user is never considered as disconnected by the system.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.instrument = ProtoField.new("Instrument", "box.boxoptions.solaorderentry.sail.v2.25.instrument", ftypes.STRING, nil, nil, nil, "Instrument identification within a Group")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.instrument_optional = ProtoField.new("Instrument Optional", "box.boxoptions.solaorderentry.sail.v2.25.instrumentoptional", ftypes.STRING, nil, nil, nil, "Instrument identification within a Group")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_exchange_message_id_sent_to_participant = ProtoField.new("Last Exchange Message Id Sent To Participant", "box.boxoptions.solaorderentry.sail.v2.25.lastexchangemessageidsenttoparticipant", ftypes.STRING, nil, nil, nil, "Identifies a message sent by the exchange for a Participant connection. It represents the exchange identifier of the message for the current session. It is used in a Connection message as a retransmission starting point. If equal to zeroes: start from 1st message of the session. If equal to blanks: start from next message for Participant. If valid Exchange Message ID: start at this message ID or the next message for the Participant. If it contains spaces, it means that this field is not subject to re-transmission.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_user_sequence_id_received = ProtoField.new("Last User Sequence Id Received", "box.boxoptions.solaorderentry.sail.v2.25.lastusersequenceidreceived", ftypes.UINT32, nil, nil, nil, "Identifies all the incoming business messages for one connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required to reset back to 0 (zero), and then increment by 1 for each new business message sent to the Exchange. The same reset is required when the Participant reaches the next maximum User Sequence ID of 99999999 and so on.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_group = ProtoField.new("Leg Group", "box.boxoptions.solaorderentry.sail.v2.25.leggroup", ftypes.STRING, nil, nil, nil, "Group Identification within the system. A Group is composed of instruments and is usually associated with a specific underlying.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_instrument = ProtoField.new("Leg Instrument", "box.boxoptions.solaorderentry.sail.v2.25.leginstrument", ftypes.STRING, nil, nil, nil, "Instrument identification within a Group")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "box.boxoptions.solaorderentry.sail.v2.25.leginstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identification within a Group")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_number = ProtoField.new("Leg Number", "box.boxoptions.solaorderentry.sail.v2.25.legnumber", ftypes.UINT8, nil, nil, nil, "ID of the leg of the Complex Order Instrument. Maximum value of 16.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_quantity_ratio = ProtoField.new("Leg Quantity Ratio", "box.boxoptions.solaorderentry.sail.v2.25.legquantityratio", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_verb = ProtoField.new("Leg Verb", "box.boxoptions.solaorderentry.sail.v2.25.legverb", ftypes.STRING, nil, nil, nil, "Identifies an order/quote side B: Buy S: Sell")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.liquidity_status = ProtoField.new("Liquidity Status", "box.boxoptions.solaorderentry.sail.v2.25.liquiditystatus", ftypes.STRING, nil, nil, nil, "Indicates if the trade adds or removes liquidity M: Maker T: Taker [ ]: Trade is not eligible for Make or Take fee pricing structure")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_value = ProtoField.new("Maximum Delta Value", "box.boxoptions.solaorderentry.sail.v2.25.maximumdeltavalue", ftypes.UINT32, nil, nil, nil, "Stated inline as Numeric (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_volume = ProtoField.new("Maximum Delta Volume", "box.boxoptions.solaorderentry.sail.v2.25.maximumdeltavolume", ftypes.UINT32, nil, nil, nil, "Stated inline as Numeric (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_value = ProtoField.new("Maximum Total Value", "box.boxoptions.solaorderentry.sail.v2.25.maximumtotalvalue", ftypes.UINT32, nil, nil, nil, "Stated inline as Numeric (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_volume = ProtoField.new("Maximum Total Volume", "box.boxoptions.solaorderentry.sail.v2.25.maximumtotalvolume", ftypes.UINT32, nil, nil, nil, "Stated inline as Numeric (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.memo = ProtoField.new("Memo", "box.boxoptions.solaorderentry.sail.v2.25.memo", ftypes.STRING, nil, nil, nil, "Free text zone can be used to transmit additional information for processing. No validations are carried out on this field.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_length = ProtoField.new("Message Length", "box.boxoptions.solaorderentry.sail.v2.25.messagelength", ftypes.UINT32, nil, nil, nil, "Length of the Sail message, little endian, right justified and left filled with zeroes, ahead of the message itself")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_time_local = ProtoField.new("Message Time Local", "box.boxoptions.solaorderentry.sail.v2.25.messagetimelocal", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_timestamp = ProtoField.new("Message Timestamp", "box.boxoptions.solaorderentry.sail.v2.25.messagetimestamp", ftypes.UINT24, nil, nil, nil, "Time of day the trading engine states, HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_type = ProtoField.new("Message Type", "box.boxoptions.solaorderentry.sail.v2.25.messagetype", ftypes.STRING, nil, nil, nil, "The two characters naming which message follows the header")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_types_to_be_received = ProtoField.new("Message Types To Be Received", "box.boxoptions.solaorderentry.sail.v2.25.messagetypestobereceived", ftypes.STRING, nil, nil, nil, "List of message types requested by the Participant.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.mm_cat_user_time = ProtoField.new("Mm Cat User Time", "box.boxoptions.solaorderentry.sail.v2.25.mmcatusertime", ftypes.STRING, nil, nil, nil, "Time at which Market Maker sent their Bulk Quote message to BOX, represented in number of nanoseconds since midnight of the current day, use Eastern Time zone. Must be left blank if not used. BOX will not do any validation of the value provided. The Base62 character set is: “0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz” Any other character is evaluated as 0.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.modified_order_id = ProtoField.new("Modified Order Id", "box.boxoptions.solaorderentry.sail.v2.25.modifiedorderid", ftypes.STRING, nil, nil, nil, "Order ID of the order being modified.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_legs = ProtoField.new("Nb Legs", "box.boxoptions.solaorderentry.sail.v2.25.nblegs", ftypes.UINT8, nil, nil, nil, "Stated inline as Numeric (2)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_of_instruments = ProtoField.new("Nb Of Instruments", "box.boxoptions.solaorderentry.sail.v2.25.nbofinstruments", ftypes.UINT16, nil, nil, nil, "Stated inline as Numeric (4)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement_occurrence = ProtoField.new("New Complex Order Instrument Acknowledgement Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrumentacknowledgementoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 2 to 16 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_occurrence = ProtoField.new("New Complex Order Instrument Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrumentoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as 2 to 16 occurrences.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_price = ProtoField.new("New Price", "box.boxoptions.solaorderentry.sail.v2.25.newprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_quantity = ProtoField.new("New Quantity", "box.boxoptions.solaorderentry.sail.v2.25.newquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_instructions_present_in_the_message = ProtoField.new("Number Of Instructions Present In The Message", "box.boxoptions.solaorderentry.sail.v2.25.numberofinstructionspresentinthemessage", ftypes.UINT8, nil, nil, nil, "Stated inline as Numeric (2)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_legs = ProtoField.new("Number Of Legs", "box.boxoptions.solaorderentry.sail.v2.25.numberoflegs", ftypes.UINT8, nil, nil, nil, "Stated inline as Numeric (2)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_message_types_to_be_received = ProtoField.new("Number Of Message Types To Be Received", "box.boxoptions.solaorderentry.sail.v2.25.numberofmessagetypestobereceived", ftypes.UINT8, nil, nil, nil, "Indicates the number of message types (specified further in the message) the")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes = ProtoField.new("Number Of Quotes", "box.boxoptions.solaorderentry.sail.v2.25.numberofquotes", ftypes.UINT16, nil, nil, nil, "Stated inline as Numeric (3)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes_in_error = ProtoField.new("Number Of Quotes In Error", "box.boxoptions.solaorderentry.sail.v2.25.numberofquotesinerror", ftypes.UINT16, nil, nil, nil, "Stated inline as Numeric (3)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.open_close = ProtoField.new("Open Close", "box.boxoptions.solaorderentry.sail.v2.25.openclose", ftypes.STRING, nil, nil, nil, "Indicates how the Participant's position will be handled by the clearing system. Valid Values for options and individual leg of a Complex Order instrument: C: Close (all legs or single instrument) O: Open (all legs or single instrument) For Complex Orders, ' ' must be used. It indicates that the OpenClose positions are specified in the Post Trading Instruction field. For Legacy support, the following values are still supported for Complex Orders: 1: 1st leg Open, 2nd leg Close 2: 1st leg Close, 2nd leg Open 3: 1st leg Open, 2nd leg Open, 3rd leg Close 4: 1st leg Open, 2nd leg Close, 3rd leg Open 5: 1st leg Open, 2nd leg Close, 3rd leg Close 6: 1st leg Close, 2nd leg Open, 3rd leg Open 7: 1st leg Close, 2nd leg Open, 3rd leg Close 8: 1st leg Close, 2nd leg Close, 3rd leg Open A: 1st leg Open, 2nd leg Open, 3rd leg Open, 4th leg Close B: 1st leg Open, 2nd leg Open, 3rd leg Close, 4th leg Open D: 1st leg Open, 2nd leg Open, 3rd leg Close, 4th leg Close E: 1st leg Open, 2nd leg Close, 3rd leg Open, 4th leg Open F: 1st leg Open, 2nd leg Close, 3rd leg Open, 4th leg Close G: 1st leg Open, 2nd leg Close, 3rd leg Close, 4th leg Open H: 1st leg Open, 2nd leg Close, 3rd leg Close, 4th leg Close I: 1st leg Close, 2nd leg Open, 3rd leg Open, 4th leg Open J: 1st leg Close, 2nd leg Open, 3rd leg Open, 4th leg Close K: 1st leg Close, 2nd leg Open, 3rd leg Close, 4th leg Open L: 1st leg Close, 2nd leg Open, 3rd leg Close, 4th leg Close M: 1st leg Close, 2nd leg Close, 3rd leg Open, 4th leg Open N: 1st leg Close, 2nd leg Close, 3rd leg Open, 4th leg Close P: 1st leg Close, 2nd leg Close, 3rd leg Close, 4th leg Open")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_id = ProtoField.new("Order Id", "box.boxoptions.solaorderentry.sail.v2.25.orderid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_id_error_notice = ProtoField.new("Order Id Error Notice", "box.boxoptions.solaorderentry.sail.v2.25.orderiderrornotice", ftypes.STRING, nil, nil, nil, "Client Order Id Unique identifier for orders as assigned by participants. Trailing blanks are not significant.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_type = ProtoField.new("Order Type", "box.boxoptions.solaorderentry.sail.v2.25.ordertype", ftypes.STRING, nil, nil, nil, "O: Order Q: Quote")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_message_type = ProtoField.new("Original Message Type", "box.boxoptions.solaorderentry.sail.v2.25.originalmessagetype", ftypes.STRING, nil, nil, nil, "Type of Message")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_order_id = ProtoField.new("Original Order Id", "box.boxoptions.solaorderentry.sail.v2.25.originalorderid", ftypes.STRING, nil, nil, nil, "First Order ID assigned to the order by the trading system")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_reference_id = ProtoField.new("Original Reference Id", "box.boxoptions.solaorderentry.sail.v2.25.originalreferenceid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_reference_id_quote_or_order_id = ProtoField.new("Original Reference Id Quote Or Order Id", "box.boxoptions.solaorderentry.sail.v2.25.originalreferenceidquoteororderid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.owner_data = ProtoField.new("Owner Data", "box.boxoptions.solaorderentry.sail.v2.25.ownerdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Owner Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.owner_data_dealer = ProtoField.new("Owner Data Dealer", "box.boxoptions.solaorderentry.sail.v2.25.ownerdatadealer", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Owner Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.password_md_5_encryption = ProtoField.new("Password Md 5 Encryption", "box.boxoptions.solaorderentry.sail.v2.25.passwordmd5encryption", ftypes.STRING, nil, nil, nil, "Contact Technical Help Desk for details Used when establishing a SAIL Logical connection See section 7 for details on how to encode it.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.percent_of_quote = ProtoField.new("Percent Of Quote", "box.boxoptions.solaorderentry.sail.v2.25.percentofquote", ftypes.UINT32, nil, nil, nil, "Stated inline as Numeric (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.post_trading_instruction = ProtoField.new("Post Trading Instruction", "box.boxoptions.solaorderentry.sail.v2.25.posttradinginstruction", ftypes.STRING, nil, nil, nil, "String of characters This field is used for 4 reasons: Specify a CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example: \"C950CG980G#ABC#POOCCOCOCCCP\" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open . Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8: Close . Leg 9: Close . Leg 10: Close")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.post_trading_instructions = ProtoField.new("Post Trading Instructions", "box.boxoptions.solaorderentry.sail.v2.25.posttradinginstructions", ftypes.STRING, nil, nil, nil, "String of characters This field is used for 4 reasons: Specify a CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example: \"C950CG980G#ABC#POOCCOCOCCCP\" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open . Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8: Close . Leg 9: Close . Leg 10: Close")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.pound_sign = ProtoField.new("Pound Sign", "box.boxoptions.solaorderentry.sail.v2.25.poundsign", ftypes.STRING, nil, nil, nil, "Printed by the guide as a field named #. Separates the ClientOrderId from the Memo within Owner Data: anything before it is the ClientOrderId, anything after it the Memo. # Pound sign")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.preceding_user_sequence_id_received = ProtoField.new("Preceding User Sequence ID Received", "box.boxoptions.solaorderentry.sail.v2.25.precedingusersequenceidreceived", ftypes.UINT32, nil, nil, nil, "Identifies all the incoming business messages for one connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required to reset back to 0 (zero), and then increment by 1 for each new business message sent to the Exchange. The same reset is required when the Participant reaches the next maximum User Sequence ID of 99999999 and so on.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_price = ProtoField.new("Previous Price", "box.boxoptions.solaorderentry.sail.v2.25.previousprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_quantity = ProtoField.new("Previous Quantity", "box.boxoptions.solaorderentry.sail.v2.25.previousquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.price = ProtoField.new("Price", "box.boxoptions.solaorderentry.sail.v2.25.price", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.price_type = ProtoField.new("Price Type", "box.boxoptions.solaorderentry.sail.v2.25.pricetype", ftypes.STRING, nil, nil, nil, "For regular order: L: Limit (price set in message) O: At Opening price W: At any price (Market Order)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.protection_type_advanced_normal = ProtoField.new("Protection Type Advanced Normal", "box.boxoptions.solaorderentry.sail.v2.25.protectiontypeadvancednormal", ftypes.STRING, nil, nil, nil, "Type of protection requested by the Market Maker A: Advanced Protection C: Functionally equivalent to N N: Standard Protection Note: If no Market Maker Protection Subscription message is sent, BOX will assume the Participant requested standard protection (N). BOX will reset the selected protection to standard every morning before the pre-opening phase. A new Market Maker Protection Subscription message will be required to activate advanced protection.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.protocol_version = ProtoField.new("Protocol Version", "box.boxoptions.solaorderentry.sail.v2.25.protocolversion", ftypes.STRING, nil, nil, nil, "Protocol ID: Versions A0, A1, A2, and A5 are no longer supported. A6 (includes Complex Order), A7, A8, B1, B3")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.qualified_quantity = ProtoField.new("Qualified Quantity", "box.boxoptions.solaorderentry.sail.v2.25.qualifiedquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity = ProtoField.new("Quantity", "box.boxoptions.solaorderentry.sail.v2.25.quantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_1 = ProtoField.new("Quantity 1", "box.boxoptions.solaorderentry.sail.v2.25.quantity1", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_sign = ProtoField.new("Quantity Sign", "box.boxoptions.solaorderentry.sail.v2.25.quantitysign", ftypes.STRING, nil, nil, nil, "For a quote or an order update, it identifies how to handle the quantity: \"+\": Add the incoming quantity to the booked quantity \"-\": Subtract the incoming quantity from the booked quantity \"=\": Replace the booked quantity with the incoming quantity Participants are able to modify the quantity of an order by specifying the quantity variation from the original value (+, - signs) instead of being limited to specifying only the remaining quantity.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_term = ProtoField.new("Quantity Term", "box.boxoptions.solaorderentry.sail.v2.25.quantityterm", ftypes.STRING, nil, nil, nil, "B: Surrender Quantity for Solicitation, Facilitation and Floor Trade J: Indicates that the Auction type as MIP Space: None The above value indicates that the InitO is willing to surrender a portion of the total number of contracts")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_traded = ProtoField.new("Quantity Traded", "box.boxoptions.solaorderentry.sail.v2.25.quantitytraded", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_cancel_reason = ProtoField.new("Quote Cancel Reason", "box.boxoptions.solaorderentry.sail.v2.25.quotecancelreason", ftypes.STRING, nil, nil, nil, "Identifies the type of quote cancellation A: Cancelled by the Trader D: MMP – Percent Of Quote has been reached E: Maximum Triggers Protection Limit Exceeded G: Cancelled By Supervisor I: Eliminated on Disconnect L: Traded Activity Protection Limit Exceeded M: Cancelled by the BOX Market Operations Center (MOC) O: Eliminated Due To Drill Through Protection P: MMP - Max number of trades has been reached Q: Quotes Cancelled R: MMP - Max value has been reached S: Cancelled by the System T: MMP - Max Volume has been reached N: MMP - Max Delta Volume has been reached V: MMP - Max Delta Value has been reached W: Cancel Pending")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_id = ProtoField.new("Quote ID", "box.boxoptions.solaorderentry.sail.v2.25.quoteid", ftypes.STRING, nil, nil, nil, "If entered by Participant Quote ID is validated against the Quote ID received in the KD “Sail Bulk Quote Acknowledgment message”, On failed validation the system returns an ER “Sail Error Notice” message with the expected Quote ID. An empty Quote ID is accepted and not validated by the system. An empty Quote ID is defined as follows: All ‘ ‘ (blank) spaces 00000000 On all outbound messages with Quote ID, the Quote ID corresponds to the Quote ID referenced in the KD message.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_number = ProtoField.new("Quote Number", "box.boxoptions.solaorderentry.sail.v2.25.quotenumber", ftypes.UINT16, nil, nil, nil, "Stated inline as Numeric (3)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_price = ProtoField.new("Quote Price", "box.boxoptions.solaorderentry.sail.v2.25.quoteprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_quantity = ProtoField.new("Quote Quantity", "box.boxoptions.solaorderentry.sail.v2.25.quotequantity", ftypes.UINT32, nil, nil, nil, "Number of contracts or shares")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_message_type = ProtoField.new("Received Message Type", "box.boxoptions.solaorderentry.sail.v2.25.receivedmessagetype", ftypes.STRING, nil, nil, nil, "Received Message type in Error")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_user_sequence_id = ProtoField.new("Received User Sequence Id", "box.boxoptions.solaorderentry.sail.v2.25.receivedusersequenceid", ftypes.UINT32, nil, nil, nil, "Identifies all the incoming business messages for one connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required to reset back to 0 (zero), and then increment by 1 for each new business message sent to the Exchange. The same reset is required when the Participant reaches the next maximum User Sequence ID of 99999999 and so on.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reference_id = ProtoField.new("Reference Id", "box.boxoptions.solaorderentry.sail.v2.25.referenceid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reference_id_quote = ProtoField.new("Reference Id Quote", "box.boxoptions.solaorderentry.sail.v2.25.referenceidquote", ftypes.STRING, nil, nil, nil, "If entered by Participant Quote ID is validated against the Quote ID received in the KD “Sail Bulk Quote Acknowledgment message”, On failed validation the system returns an ER “Sail Error Notice” message with the expected Quote ID. An empty Quote ID is accepted and not validated by the system. An empty Quote ID is defined as follows: All ‘ ‘ (blank) spaces 00000000 On all outbound messages with Quote ID, the Quote ID corresponds to the Quote ID referenced in the KD message.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.referenced_order_id = ProtoField.new("Referenced Order Id", "box.boxoptions.solaorderentry.sail.v2.25.referencedorderid", ftypes.STRING, nil, nil, nil, "Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.rejection_code = ProtoField.new("Rejection Code", "box.boxoptions.solaorderentry.sail.v2.25.rejectioncode", ftypes.UINT16, nil, nil, nil, "0001: Executing Participant Discretion 0002: Auction Order failed")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_1 = ProtoField.new("Reserved 1", "box.boxoptions.solaorderentry.sail.v2.25.reserved1", ftypes.BYTES, nil, nil, nil, "Stated inline as String (1)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_10 = ProtoField.new("Reserved 10", "box.boxoptions.solaorderentry.sail.v2.25.reserved10", ftypes.BYTES, nil, nil, nil, "Stated inline as String (10)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_17 = ProtoField.new("Reserved 17", "box.boxoptions.solaorderentry.sail.v2.25.reserved17", ftypes.BYTES, nil, nil, nil, "Stated inline as String (17)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_2 = ProtoField.new("Reserved 2", "box.boxoptions.solaorderentry.sail.v2.25.reserved2", ftypes.BYTES, nil, nil, nil, "Stated inline as String (2)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_4 = ProtoField.new("Reserved 4", "box.boxoptions.solaorderentry.sail.v2.25.reserved4", ftypes.BYTES, nil, nil, nil, "Stated inline as String (4)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_6 = ProtoField.new("Reserved 6", "box.boxoptions.solaorderentry.sail.v2.25.reserved6", ftypes.BYTES, nil, nil, nil, "Stated inline as Numeric (6)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_8 = ProtoField.new("Reserved 8", "box.boxoptions.solaorderentry.sail.v2.25.reserved8", ftypes.BYTES, nil, nil, nil, "Stated inline as String (8)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.risk_team_lock_out = ProtoField.new("Risk Team Lock Out", "box.boxoptions.solaorderentry.sail.v2.25.riskteamlockout", ftypes.STRING, nil, nil, nil, "L: Locked U: Unlocked The guide states no width for this type. One character is inferred from the values it states, each of which is one character wide.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.second_reserved_2 = ProtoField.new("Second Reserved 2", "box.boxoptions.solaorderentry.sail.v2.25.secondreserved2", ftypes.BYTES, nil, nil, nil, "Stated inline as String (2)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_additional_client_memo = ProtoField.new("Selling Additional Client Memo", "box.boxoptions.solaorderentry.sail.v2.25.sellingadditionalclientmemo", ftypes.STRING, nil, nil, nil, "Free format text string can be used to transmit additional information for processing. Left justified, right blank filled Format rules: None of the following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31 and 127 and up are not permitted.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_clearing_data = ProtoField.new("Selling Clearing Data", "box.boxoptions.solaorderentry.sail.v2.25.sellingclearingdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Clearing Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_owner_data = ProtoField.new("Selling Owner Data", "box.boxoptions.solaorderentry.sail.v2.25.sellingownerdata", ftypes.STRING, nil, nil, nil, "The guide states these fields once, as Owner Data, for every message that carries them.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_post_trading_instruction = ProtoField.new("Selling Post Trading Instruction", "box.boxoptions.solaorderentry.sail.v2.25.sellingposttradinginstruction", ftypes.STRING, nil, nil, nil, "String of characters This field is used for 4 reasons: Specify a CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example: \"C950CG980G#ABC#POOCCOCOCCCP\" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open . Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8: Close . Leg 9: Close . Leg 10: Close")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.session_id = ProtoField.new("Session Id", "box.boxoptions.solaorderentry.sail.v2.25.sessionid", ftypes.STRING, nil, nil, nil, "Identifies current session ID If set to blank spaces, this means the Participant wants to connect to the current session ID.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.special_price_term = ProtoField.new("Special Price Term", "box.boxoptions.solaorderentry.sail.v2.25.specialpriceterm", ftypes.STRING, nil, nil, nil, "PIP Solicitation Facilitation B: Solicitation Auction C: Facilitation Auction G: Regular PIP X: Customer Cross Order or Qualified Contingent Cross Order Note: These values specify the type of Auction to be started. Order Entry ’ ’: (Blank), No Special Price Term O: Directed Order P: Preferenced Order R: Floor Trade A: Indication of Interest")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.special_trade_indicator = ProtoField.new("Special Trade Indicator", "box.boxoptions.solaorderentry.sail.v2.25.specialtradeindicator", ftypes.STRING, nil, nil, nil, "Defines the type of trade A: As-Of-Trade B: Block Trade L: Late Trade O: Hidden Trade S: Size Adjustment Trade R: Floor Trade D: Customer Cross Order or Qualified Contingent Cross Order Applies to Solicitation, Facilitation and Floor Trade only: g: Contingent Trade (trade was not controlled against the NBBO)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.start_of_message_in_error = ProtoField.new("Start Of Message In Error", "box.boxoptions.solaorderentry.sail.v2.25.startofmessageinerror", ftypes.STRING, nil, nil, nil, "Stated inline as String (100)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.status = ProtoField.new("Status", "box.boxoptions.solaorderentry.sail.v2.25.status", ftypes.STRING, nil, nil, nil, "Provides the Participant with the outcome reserved for the order that is the subject of the entry, modification, or cancellation. \" \": Order put in the Order Book (having possibly been partially executed) A: Order cancelled by the trader or at the end of the exposition phase B: Order has been eliminated by the trading system due to invalid out of limits price D: The order is a 'Directed/Routed Order' and has been received by ExecutingParticipant E: The order has been eliminated by the trading system G: Cancelled By Supervisor I: Session Order has been cancelled when the Participant closes or loses his connection to the SOLA trading system J: Eliminated Due To Maximum Nb Triggers Limit Exceeded K: Eliminated Due To Trade Activity Limit Exceeded L: Order has been sent to the away exchange M: Cancelled by the BOX Market Operations Center (MOC) O: Eliminated Due To Drill Through Protection P: Order is being exposed R: Order is eliminated due to trading restriction T: Eliminated Due To Trade Limit Exceeded W: Cancel Pending X: Order executed in full (or partially and the remaining part could not be put in the Order Book) (Fill & Kill) The guide states no width for this type. One character is inferred from the values it states, each of which is one character wide.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_group = ProtoField.new("Strategy Group", "box.boxoptions.solaorderentry.sail.v2.25.strategygroup", ftypes.STRING, nil, nil, nil, "Group Identification within the system. A Group is composed of instruments and is usually associated with a specific underlying.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_instrument_id = ProtoField.new("Strategy Instrument Id", "box.boxoptions.solaorderentry.sail.v2.25.strategyinstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identification within a Group")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_trade_number = ProtoField.new("Strategy Trade Number", "box.boxoptions.solaorderentry.sail.v2.25.strategytradenumber", ftypes.UINT32, nil, nil, nil, "Identifies the trade number for an instrument and one day")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_verb_side = ProtoField.new("Strategy Verb Side", "box.boxoptions.solaorderentry.sail.v2.25.strategyverbside", ftypes.STRING, nil, nil, nil, "Identifies an order/quote side B: Buy S: Sell")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.system_sequence_id = ProtoField.new("System Sequence ID", "box.boxoptions.solaorderentry.sail.v2.25.systemsequenceid", ftypes.STRING, nil, nil, nil, "Sequence number the trading system assigns")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time = ProtoField.new("Time", "box.boxoptions.solaorderentry.sail.v2.25.time", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_hhmmss = ProtoField.new("Time Hhmmss", "box.boxoptions.solaorderentry.sail.v2.25.timehhmmss", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_local = ProtoField.new("Time Local", "box.boxoptions.solaorderentry.sail.v2.25.timelocal", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_of_the_trade_hhmmss = ProtoField.new("Time Of The Trade Hhmmss", "box.boxoptions.solaorderentry.sail.v2.25.timeofthetradehhmmss", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_trade_hhmmss = ProtoField.new("Time Trade Hhmmss", "box.boxoptions.solaorderentry.sail.v2.25.timetradehhmmss", ftypes.UINT24, nil, nil, nil, "HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_leg_price = ProtoField.new("Trade Leg Price", "box.boxoptions.solaorderentry.sail.v2.25.tradelegprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_memo = ProtoField.new("Trade Memo", "box.boxoptions.solaorderentry.sail.v2.25.tradememo", ftypes.STRING, nil, nil, nil, "Stated inline as String (50)")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_number = ProtoField.new("Trade Number", "box.boxoptions.solaorderentry.sail.v2.25.tradenumber", ftypes.UINT32, nil, nil, nil, "Identifies the trade number for an instrument and one day")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_price = ProtoField.new("Trade Price", "box.boxoptions.solaorderentry.sail.v2.25.tradeprice", ftypes.STRING, nil, nil, nil, "Price with format indicator and price mantissa Format indicator (1): If the format indicator is Alpha, it means that the price is negative (A means negative value with no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the format indicator is Numeric, it means that the price is positive (0 means positive value with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.). If the format indicator is set to spaces, it means that the price is not significant. Price mantissa (9): Represents the price value including the number of decimals defined in the format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa = 3567838; Price = not significant")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_type = ProtoField.new("Trade Type", "box.boxoptions.solaorderentry.sail.v2.25.tradetype", ftypes.STRING, nil, nil, nil, "Identifies the origin of the trade A: Traded during a Guaranteed Auction B: Solicitation Auction C: Facilitation Auction F: Traded during Continuous Trading following FIFO algorithm M: Trade entered by Market Operations O: Traded during Opening")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_id = ProtoField.new("Trader Id", "box.boxoptions.solaorderentry.sail.v2.25.traderid", ftypes.STRING, nil, nil, nil, "Identifies the trader 4 first characters: Firm Identifier 4 Last characters: Trader Identifier")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_lock_out = ProtoField.new("Trader Lock Out", "box.boxoptions.solaorderentry.sail.v2.25.traderlockout", ftypes.STRING, nil, nil, nil, "L: Locked U: Unlocked The guide states no width for this type. One character is inferred from the values it states, each of which is one character wide.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.type_of_cancellation = ProtoField.new("Type Of Cancellation", "box.boxoptions.solaorderentry.sail.v2.25.typeofcancellation", ftypes.STRING, nil, nil, nil, "Type of cancellation A: All L: Locked O: OrdersOnly Q: QuotesOnly")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection_occurrence = ProtoField.new("User Connection Occurrence", "box.boxoptions.solaorderentry.sail.v2.25.userconnectionoccurrence", ftypes.STRING, nil, nil, nil, "The guide states this block as (1 to 99 occurrences).")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_id = ProtoField.new("User Id", "box.boxoptions.solaorderentry.sail.v2.25.userid", ftypes.STRING, nil, nil, nil, "Identifies the User for a connection. The User ID must be referenced in the SOLA® configuration database.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_sequence_id = ProtoField.new("User Sequence ID", "box.boxoptions.solaorderentry.sail.v2.25.usersequenceid", ftypes.UINT32, nil, nil, nil, "Sequence number the participant assigns, incremented by one for each new business message and reset to zero after 99999999")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_time = ProtoField.new("User Time", "box.boxoptions.solaorderentry.sail.v2.25.usertime", ftypes.UINT24, nil, nil, nil, "Time of day the participant states, HHMMSS")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.verb = ProtoField.new("Verb", "box.boxoptions.solaorderentry.sail.v2.25.verb", ftypes.STRING, nil, nil, nil, "Identifies an order/quote side B: Buy S: Sell")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.verb_side = ProtoField.new("Verb Side", "box.boxoptions.solaorderentry.sail.v2.25.verbside", ftypes.STRING, nil, nil, nil, "Identifies an order/quote side B: Buy S: Sell")

-- Box BoxOptions SolaOrderEntry Sail 2.25 Framing
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.exchange_packet = ProtoField.new("Exchange Packet", "box.boxoptions.solaorderentry.sail.v2.25.exchangepacket", ftypes.STRING, nil, nil, nil, "Sail message sent by the exchange, framed by its length and closed by an end of text")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.firm_packet = ProtoField.new("Firm Packet", "box.boxoptions.solaorderentry.sail.v2.25.firmpacket", ftypes.STRING, nil, nil, nil, "Sail message sent by the participant, framed by its length and closed by an end of text")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.incoming_header = ProtoField.new("Incoming Header", "box.boxoptions.solaorderentry.sail.v2.25.incomingheader", ftypes.STRING, nil, nil, nil, "The header on all incoming participant business messages")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.outgoing_header = ProtoField.new("Outgoing Header", "box.boxoptions.solaorderentry.sail.v2.25.outgoingheader", ftypes.STRING, nil, nil, nil, "The header on all outgoing exchange messages")

-- Box BoxOptions SolaOrderEntry 2.25 Application Messages
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_entry = ProtoField.new("Auction Entry", "box.boxoptions.solaorderentry.sail.v2.25.auctionentry", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_or_improvement_cancellation_acknowledgement = ProtoField.new("Auction Or Improvement Cancellation Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.auctionorimprovementcancellationacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote = ProtoField.new("Bulk Quote", "box.boxoptions.solaorderentry.sail.v2.25.bulkquote", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement = ProtoField.new("Bulk Quote Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.bulkquoteacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_data = ProtoField.new("Bulk Quote Data", "box.boxoptions.solaorderentry.sail.v2.25.bulkquotedata", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_data_acknowledgement = ProtoField.new("Bulk Quote Data Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.bulkquotedataacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.cancellation_of_all_quotes_notices = ProtoField.new("Cancellation Of All Quotes Notices", "box.boxoptions.solaorderentry.sail.v2.25.cancellationofallquotesnotices", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_acknowledgement = ProtoField.new("Complex Order Auction Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.complexorderauctionacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry = ProtoField.new("Complex Order Auction Entry", "box.boxoptions.solaorderentry.sail.v2.25.complexorderauctionentry", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.connection_acknowledgement = ProtoField.new("Connection Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.connectionacknowledgement", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as TM, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_acceptation = ProtoField.new("Directed Order Acceptation", "box.boxoptions.solaorderentry.sail.v2.25.directedorderacceptation", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_cancellation_notice = ProtoField.new("Directed Order Cancellation Notice", "box.boxoptions.solaorderentry.sail.v2.25.directedordercancellationnotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_notice = ProtoField.new("Directed Order Notice", "box.boxoptions.solaorderentry.sail.v2.25.directedordernotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_routed_order_rejection_and_quote = ProtoField.new("Directed Routed Order Rejection And Quote", "box.boxoptions.solaorderentry.sail.v2.25.directedroutedorderrejectionandquote", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_acknowledgement = ProtoField.new("Disconnection Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.disconnectionacknowledgement", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as TM, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction = ProtoField.new("Disconnection Instruction", "box.boxoptions.solaorderentry.sail.v2.25.disconnectioninstruction", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_acknowledgement = ProtoField.new("Disconnection Instruction Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.disconnectioninstructionacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.end_of_transmission = ProtoField.new("End Of Transmission", "box.boxoptions.solaorderentry.sail.v2.25.endoftransmission", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_notice = ProtoField.new("Error Notice", "box.boxoptions.solaorderentry.sail.v2.25.errornotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.excluded_instrument_notice = ProtoField.new("Excluded Instrument Notice", "box.boxoptions.solaorderentry.sail.v2.25.excludedinstrumentnotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.executing_participant_connection = ProtoField.new("Executing Participant Connection", "box.boxoptions.solaorderentry.sail.v2.25.executingparticipantconnection", ftypes.BYTES, nil, nil, nil, "Action")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.executing_participant_disconnection = ProtoField.new("Executing Participant Disconnection", "box.boxoptions.solaorderentry.sail.v2.25.executingparticipantdisconnection", ftypes.BYTES, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as RE, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.execution_cancellation_notice = ProtoField.new("Execution Cancellation Notice", "box.boxoptions.solaorderentry.sail.v2.25.executioncancellationnotice", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as NT, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.execution_notice = ProtoField.new("Execution Notice", "box.boxoptions.solaorderentry.sail.v2.25.executionnotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.global_cancellation = ProtoField.new("Global Cancellation", "box.boxoptions.solaorderentry.sail.v2.25.globalcancellation", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.global_cancellation_confirmation = ProtoField.new("Global Cancellation Confirmation", "box.boxoptions.solaorderentry.sail.v2.25.globalcancellationconfirmation", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group_state_change = ProtoField.new("Group State Change", "box.boxoptions.solaorderentry.sail.v2.25.groupstatechange", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.heartbeat_question = ProtoField.new("Heartbeat Question", "box.boxoptions.solaorderentry.sail.v2.25.heartbeatquestion", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.heartbeat_response = ProtoField.new("Heartbeat Response", "box.boxoptions.solaorderentry.sail.v2.25.heartbeatresponse", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as TH, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_acknowlegment = ProtoField.new("Improvement Order Acknowlegment", "box.boxoptions.solaorderentry.sail.v2.25.improvementorderacknowlegment", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_cancellation = ProtoField.new("Improvement Order Cancellation", "box.boxoptions.solaorderentry.sail.v2.25.improvementordercancellation", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as XE, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_entry = ProtoField.new("Improvement Order Entry", "box.boxoptions.solaorderentry.sail.v2.25.improvementorderentry", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_execution_cancellation_notice = ProtoField.new("Leg Execution Cancellation Notice", "box.boxoptions.solaorderentry.sail.v2.25.legexecutioncancellationnotice", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as NL, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_execution_notice = ProtoField.new("Leg Execution Notice", "box.boxoptions.solaorderentry.sail.v2.25.legexecutionnotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.market_maker_protection_subscription = ProtoField.new("Market Maker Protection Subscription", "box.boxoptions.solaorderentry.sail.v2.25.marketmakerprotectionsubscription", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument = ProtoField.new("New Complex Order Instrument", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrument", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement = ProtoField.new("New Complex Order Instrument Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrumentacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_acknowledgement = ProtoField.new("Order Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.orderacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation = ProtoField.new("Order Cancellation", "box.boxoptions.solaorderentry.sail.v2.25.ordercancellation", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation_acknowledgement = ProtoField.new("Order Cancellation Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.ordercancellationacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation_notice_by_system = ProtoField.new("Order Cancellation Notice By System", "box.boxoptions.solaorderentry.sail.v2.25.ordercancellationnoticebysystem", ftypes.STRING, nil, nil, nil, "Stated by the guide as having the same number of bytes and format as KZ, whose fields are written out here.")
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_entry = ProtoField.new("Order Entry", "box.boxoptions.solaorderentry.sail.v2.25.orderentry", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_modification = ProtoField.new("Order Modification", "box.boxoptions.solaorderentry.sail.v2.25.ordermodification", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_modification_acknowledgement = ProtoField.new("Order Modification Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.ordermodificationacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.out_of_sequence = ProtoField.new("Out Of Sequence", "box.boxoptions.solaorderentry.sail.v2.25.outofsequence", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quality_market_maker_notification = ProtoField.new("Quality Market Maker Notification", "box.boxoptions.solaorderentry.sail.v2.25.qualitymarketmakernotification", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_notice = ProtoField.new("Quote Notice", "box.boxoptions.solaorderentry.sail.v2.25.quotenotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.request_for_quote = ProtoField.new("Request For Quote", "box.boxoptions.solaorderentry.sail.v2.25.requestforquote", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.standard_acknowledgement = ProtoField.new("Standard Acknowledgement", "box.boxoptions.solaorderentry.sail.v2.25.standardacknowledgement", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.technical_error_notice = ProtoField.new("Technical Error Notice", "box.boxoptions.solaorderentry.sail.v2.25.technicalerrornotice", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_status = ProtoField.new("Trader Status", "box.boxoptions.solaorderentry.sail.v2.25.traderstatus", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection = ProtoField.new("User Connection", "box.boxoptions.solaorderentry.sail.v2.25.userconnection", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_disconnection = ProtoField.new("User Disconnection", "box.boxoptions.solaorderentry.sail.v2.25.userdisconnection", ftypes.STRING)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_global_cancellation = ProtoField.new("User Global Cancellation", "box.boxoptions.solaorderentry.sail.v2.25.userglobalcancellation", ftypes.STRING)

-- Box BoxOptions SolaOrderEntry Sail 2.25 Generated Fields
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement_occurrence_index = ProtoField.new("Bulk Quote Acknowledgement Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.bulkquoteacknowledgementoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_occurrence_index = ProtoField.new("Bulk Quote Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.bulkquoteoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry_occurrence_index = ProtoField.new("Complex Order Auction Entry Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.complexorderauctionentryoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_occurrence_index = ProtoField.new("Disconnection Instruction Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.disconnectioninstructionoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement_occurrence_index = ProtoField.new("New Complex Order Instrument Acknowledgement Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrumentacknowledgementoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_occurrence_index = ProtoField.new("New Complex Order Instrument Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.newcomplexorderinstrumentoccurrenceindex", ftypes.UINT16)
omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection_occurrence_index = ProtoField.new("User Connection Occurrence Index", "box.boxoptions.solaorderentry.sail.v2.25.userconnectionoccurrenceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number = ProtoExpert.new("box.boxoptions.solaorderentry.sail.v2.25.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_box_boxoptions_solaorderentry_sail_v2_25.experts.message_length_too_small = ProtoExpert.new("box.boxoptions.solaorderentry.sail.v2.25.messagelengthtoosmall", "Message Length too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Box BoxOptions SolaOrderEntry Sail 2.25 Formatting
-----------------------------------------------------------------------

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

-- Box BoxOptions SolaOrderEntry Sail 2.25 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Box BoxOptions SolaOrderEntry Sail 2.25 Show Options
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_box_boxoptions_solaorderentry_sail_v2_25.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_application_messages then
    show.application_messages = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_application_messages
  end
  if show.headers ~= omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_headers then
    show.headers = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_headers
  end
  if show.padding ~= omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_padding then
    show.padding = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_padding
  end
  if show.structs ~= omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_structs then
    show.structs = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_structs
  end
  if show.indexes ~= omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_indexes then
    show.indexes = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.show_indexes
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


-----------------------------------------------------------------------
-- Box BoxOptions SolaOrderEntry Sail 2.25 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account Type: 6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional Customer W:
-- Broker Dealer cleared as Customer X: Away Market Maker

box_boxoptions_solaorderentry_sail_v2_25.account_type = {}

-- Size: Account Type
box_boxoptions_solaorderentry_sail_v2_25.account_type.size = 1

-- Parse: Account Type
box_boxoptions_solaorderentry_sail_v2_25.account_type.parse = TvbRange.string

-- Display: Account Type
box_boxoptions_solaorderentry_sail_v2_25.account_type.labels = {
  ["6"] = "Account Type: Public Customer (6)",
  ["7"] = "Account Type: Broker Dealer (7)",
  ["8"] = "Account Type: Market Maker (8)",
  ["T"] = "Account Type: Professional Customer (T)",
  ["W"] = "Account Type: Broker Dealer Cleared As Customer (W)",
  ["X"] = "Account Type: Away Market Maker (X)",
}

box_boxoptions_solaorderentry_sail_v2_25.account_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
box_boxoptions_solaorderentry_sail_v2_25.account_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.account_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.account_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.account_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Type Filter: Stated inline as String (8)

box_boxoptions_solaorderentry_sail_v2_25.account_type_filter = {}

-- Size: Account Type Filter
box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.size = 8

-- Parse: Account Type Filter
box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.parse = TvbRange.string

-- Display: Account Type Filter
box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.display = function(value)
  return "Account Type Filter: "..value
end

-- Dissect: Account Type Filter
box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.account_type_filter, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action: Q: Quantity Update S: Shelved U: Un-shelved

box_boxoptions_solaorderentry_sail_v2_25.action = {}

-- Size: Action
box_boxoptions_solaorderentry_sail_v2_25.action.size = 1

-- Parse: Action
box_boxoptions_solaorderentry_sail_v2_25.action.parse = TvbRange.string

-- Display: Action
box_boxoptions_solaorderentry_sail_v2_25.action.labels = {
  ["Q"] = "Action: Quantity Update (Q)",
  ["S"] = "Action: Shelved (S)",
  ["U"] = "Action: Unshelved (U)",
}

box_boxoptions_solaorderentry_sail_v2_25.action.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
box_boxoptions_solaorderentry_sail_v2_25.action.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.action.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.action.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Active Y On N Off: Y: Yes N: No

box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off = {}

-- Size: Active Y On N Off
box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.size = 1

-- Parse: Active Y On N Off
box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.parse = TvbRange.string

-- Display: Active Y On N Off
box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.labels = {
  ["Y"] = "Active Y On N Off: Yes (Y)",
  ["N"] = "Active Y On N Off: No (N)",
}

box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.labels[value] or "Active Y On N Off: Unknown("..value..")"
end

-- Dissect: Active Y On N Off
box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.active_y_on_n_off, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Additional Client Memo: Free format text string can be used to transmit additional information
-- for processing. Left justified, right blank filled Format rules: None of the following ascii
-- characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’
-- (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31 and
-- 127 and up are not permitted.

box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo = {}

-- Size: Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size = 16

-- Display: Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Additional Client Memo: No Value"
  end

  return "Additional Client Memo: "..value
end

-- Dissect: Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Additional Client Memo: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_client_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Additional Price: Must be left empty for Solicitation

box_boxoptions_solaorderentry_sail_v2_25.additional_price = {}

-- Size: Additional Price
box_boxoptions_solaorderentry_sail_v2_25.additional_price.size = 10

-- Parse: Additional Price
box_boxoptions_solaorderentry_sail_v2_25.additional_price.parse = TvbRange.string

-- Display: Additional Price
box_boxoptions_solaorderentry_sail_v2_25.additional_price.display = function(value)
  return "Additional Price: "..value
end

-- Dissect: Additional Price
box_boxoptions_solaorderentry_sail_v2_25.additional_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.additional_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.additional_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.additional_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Additional Quantity: For OA Auction Entry, indicates the number of contracts the InitO is willing
-- to surrender. For Solicitation, Facilitation and Floor Trade it is used when the field Quantity
-- Term is set to ’B’. It must contain a quantity less than or equal to the quantity being
-- auctioned.

box_boxoptions_solaorderentry_sail_v2_25.additional_quantity = {}

-- Size: Additional Quantity
box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size = 8

-- Display: Additional Quantity
box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Additional Quantity: No Value"
  end

  return "Additional Quantity: "..value
end

-- Dissect: Additional Quantity
box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_quantity, range, value, "Additional Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_quantity, range, value, "Additional Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Additional Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.additional_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Assigned Price: Price assigned by the Trading System. Refer toPrice for format details.

box_boxoptions_solaorderentry_sail_v2_25.assigned_price = {}

-- Size: Assigned Price
box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size = 10

-- Parse: Assigned Price
box_boxoptions_solaorderentry_sail_v2_25.assigned_price.parse = TvbRange.string

-- Display: Assigned Price
box_boxoptions_solaorderentry_sail_v2_25.assigned_price.display = function(value)
  return "Assigned Price: "..value
end

-- Dissect: Assigned Price
box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.assigned_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction ID: Identifies the number of an auction (Improvement Phase). It is a sequential number
-- which is unique per Instrument and per Trading Day. Current Auction identifier if the trade
-- occurred during an auction.

box_boxoptions_solaorderentry_sail_v2_25.auction_id = {}

-- Size: Auction ID
box_boxoptions_solaorderentry_sail_v2_25.auction_id.size = 6

-- Display: Auction ID
box_boxoptions_solaorderentry_sail_v2_25.auction_id.display = function(value)
  return "Auction ID: "..value
end

-- Dissect: Auction ID
box_boxoptions_solaorderentry_sail_v2_25.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.auction_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id, range, value, "Auction ID: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id, range, value, "Auction ID: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Auction ID is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction ID Optional: Identifies the number of an auction (Improvement Phase). It is a sequential
-- number which is unique per Instrument and per Trading Day. Current Auction identifier if the
-- trade occurred during an auction.

box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional = {}

-- Size: Auction ID Optional
box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size = 6

-- Display: Auction ID Optional
box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Auction ID Optional: No Value"
  end

  return "Auction ID Optional: "..value
end

-- Dissect: Auction ID Optional
box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id_optional, range, value, "Auction ID Optional: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id_optional, range, value, "Auction ID Optional: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Auction ID Optional is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Price: Price with format indicator and price mantissa Format indicator (1): If the format
-- indicator is Alpha, it means that the price is negative (A means negative value with no decimal,
-- B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the
-- format indicator is Numeric, it means that the price is positive (0 means positive value with no
-- decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.).
-- If the format indicator is set to spaces, it means that the price is not significant. Price
-- mantissa (9): Represents the price value including the number of decimals defined in the format
-- indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format
-- indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa =
-- 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.auction_price = {}

-- Size: Auction Price
box_boxoptions_solaorderentry_sail_v2_25.auction_price.size = 10

-- Parse: Auction Price
box_boxoptions_solaorderentry_sail_v2_25.auction_price.parse = TvbRange.string

-- Display: Auction Price
box_boxoptions_solaorderentry_sail_v2_25.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Dissect: Auction Price
box_boxoptions_solaorderentry_sail_v2_25.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.auction_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.auction_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.auction_quantity = {}

-- Size: Auction Quantity
box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.size = 8

-- Display: Auction Quantity
box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_quantity, range, value, "Auction Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_quantity, range, value, "Auction Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Auction Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Starting Price: Price with format indicator and price mantissa Format indicator (1): If
-- the format indicator is Alpha, it means that the price is negative (A means negative value with
-- no decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.).
-- If the format indicator is Numeric, it means that the price is positive (0 means positive value
-- with no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals,
-- etc.). If the format indicator is set to spaces, it means that the price is not significant.
-- Price mantissa (9): Represents the price value including the number of decimals defined in the
-- format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38
-- Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price
-- mantissa = 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price = {}

-- Size: Auction Starting Price
box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.size = 10

-- Parse: Auction Starting Price
box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.parse = TvbRange.string

-- Display: Auction Starting Price
box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.display = function(value)
  return "Auction Starting Price: "..value
end

-- Dissect: Auction Starting Price
box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_starting_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buying Additional Client Memo: Free format text string can be used to transmit additional
-- information for processing. Left justified, right blank filled Format rules: None of the
-- following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign),
-- ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31
-- and 127 and up are not permitted.

box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo = {}

-- Size: Buying Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.size = 16

-- Display: Buying Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Buying Additional Client Memo: No Value"
  end

  return "Buying Additional Client Memo: "..value
end

-- Dissect: Buying Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Buying Additional Client Memo: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_additional_client_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buying Post Trading Instruction: String of characters This field is used for 4 reasons: Specify a
-- CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market
-- Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be
-- specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C'
-- To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify
-- a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign).
-- SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any
-- preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent
-- to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB #
-- means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3)
-- will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close
-- (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example:
-- "C950CG980G#ABC#POOCCOCOCCCP" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The
-- SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open .
-- Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8:
-- Close . Leg 9: Close . Leg 10: Close

box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction = {}

-- Size: Buying Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.size = 50

-- Display: Buying Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Buying Post Trading Instruction: No Value"
  end

  return "Buying Post Trading Instruction: "..value
end

-- Dissect: Buying Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Buying Post Trading Instruction: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_post_trading_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calculation Time Interval: Expressed in number of milliseconds

box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval = {}

-- Size: Calculation Time Interval
box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.size = 8

-- Display: Calculation Time Interval
box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Calculation Time Interval: No Value"
  end

  return "Calculation Time Interval: "..value
end

-- Dissect: Calculation Time Interval
box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.calculation_time_interval, range, value, "Calculation Time Interval: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.calculation_time_interval, range, value, "Calculation Time Interval: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Calculation Time Interval is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.calculation_time_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Order Id: Identifies an order. Associated with Group ID and Instrument ID; it is the
-- Order Key identifier

box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id = {}

-- Size: Cancelled Order Id
box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.size = 8

-- Parse: Cancelled Order Id
box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.parse = TvbRange.string

-- Display: Cancelled Order Id
box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.display = function(value)
  return "Cancelled Order Id: "..value
end

-- Dissect: Cancelled Order Id
box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.cancelled_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Destination: Identifies a firm referenced in the SOLA® database

box_boxoptions_solaorderentry_sail_v2_25.clearing_destination = {}

-- Size: Clearing Destination
box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size = 4

-- Parse: Clearing Destination
box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.parse = TvbRange.string

-- Display: Clearing Destination
box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.display = function(value)
  return "Clearing Destination: "..value
end

-- Dissect: Clearing Destination
box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_destination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Instruction: Client Account Number Following characters are accepted but are not
-- transferred to OCC on trade submissions: > (greater than), < (less than), ‘ (single quote), “
-- (double quote), & (ampersand)

box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction = {}

-- Size: Clearing Instruction
box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size = 12

-- Parse: Clearing Instruction
box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.parse = TvbRange.string

-- Display: Clearing Instruction
box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.display = function(value)
  return "Clearing Instruction: "..value
end

-- Dissect: Clearing Instruction
box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Operation Mode: Indicates the pre-posting action to be taken by the clearing system when
-- a trade has occurred. When this field is filled, the field 'Clearing Destination' must also be
-- filled. Space: No clearing operation C: CMTA (Clearing Member Trading Agreement), firm will be
-- defined in the Clearing Destination field G: Give-Up Firm will be defined in the Clearing
-- Destination field I: Both CMTA and Give-Up firms will be defined in the Post Trading Instruction
-- field The guide states no width for this type. One character is inferred from the values it
-- states, each of which is one character wide.

box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode = {}

-- Size: Clearing Operation Mode
box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size = 1

-- Parse: Clearing Operation Mode
box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.parse = TvbRange.string

-- Display: Clearing Operation Mode
box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.display = function(value)
  if value == " " then
    return "Clearing Operation Mode: No Clearing Operation (<whitespace>)"
  end
  if value == "C" then
    return "Clearing Operation Mode: Cmta Clearing Member Trading Agreement Firm Will Be Defined In The Clearing Destination Field (C)"
  end
  if value == "G" then
    return "Clearing Operation Mode: Give Up Firm Will Be Defined In The Clearing Destination Field (G)"
  end
  if value == "I" then
    return "Clearing Operation Mode: Both Cmta And Give Up Firms Will Be Defined In The Post Trading Instruction Field The Guide States No Width For This Type One Character Is Inferred From The Values It States Each Of Which Is One Character Wide (I)"
  end

  return "Clearing Operation Mode: Unknown("..value..")"
end

-- Dissect: Clearing Operation Mode
box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_operation_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Order Id: Client Order Id Unique identifier for orders as assigned by participants.
-- Trailing blanks are not significant.

box_boxoptions_solaorderentry_sail_v2_25.client_order_id = {}

-- Size: Client Order Id
box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size = 20

-- Display: Client Order Id
box_boxoptions_solaorderentry_sail_v2_25.client_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Order Id: No Value"
  end

  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Client Order Id: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counterpart Account Type: 6: Public Customer 7: Broker Dealer 8: Market Maker T: Professional
-- Customer W: Broker Dealer cleared as Customer X: Away Market Maker

box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type = {}

-- Size: Counterpart Account Type
box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size = 1

-- Display: Counterpart Account Type
box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.labels = {
  ["6"] = "Counterpart Account Type: Public Customer (6)",
  ["7"] = "Counterpart Account Type: Broker Dealer (7)",
  ["8"] = "Counterpart Account Type: Market Maker (8)",
  ["T"] = "Counterpart Account Type: Professional Customer (T)",
  ["W"] = "Counterpart Account Type: Broker Dealer Cleared As Customer (W)",
  ["X"] = "Counterpart Account Type: Away Market Maker (X)",
}

box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.labels[value] or "Counterpart Account Type: Unknown("..value..")"
end

-- Dissect: Counterpart Account Type
box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Counterpart Account Type: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.counterpart_account_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Creation Status: Stated inline as String (1)

box_boxoptions_solaorderentry_sail_v2_25.creation_status = {}

-- Size: Creation Status
box_boxoptions_solaorderentry_sail_v2_25.creation_status.size = 1

-- Parse: Creation Status
box_boxoptions_solaorderentry_sail_v2_25.creation_status.parse = TvbRange.string

-- Display: Creation Status
box_boxoptions_solaorderentry_sail_v2_25.creation_status.display = function(value)
  return "Creation Status: "..value
end

-- Dissect: Creation Status
box_boxoptions_solaorderentry_sail_v2_25.creation_status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.creation_status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.creation_status.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.creation_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.creation_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Session Id: Identifies current session ID If set to blank spaces, this means the
-- Participant wants to connect to the current session ID.

box_boxoptions_solaorderentry_sail_v2_25.current_session_id = {}

-- Size: Current Session Id
box_boxoptions_solaorderentry_sail_v2_25.current_session_id.size = 4

-- Parse: Current Session Id
box_boxoptions_solaorderentry_sail_v2_25.current_session_id.parse = TvbRange.string

-- Display: Current Session Id
box_boxoptions_solaorderentry_sail_v2_25.current_session_id.display = function(value)
  return "Current Session Id: "..value
end

-- Dissect: Current Session Id
box_boxoptions_solaorderentry_sail_v2_25.current_session_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.current_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Type of cancellation A: All L:
-- Locked O: OrdersOnly Q: QuotesOnly

box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only = {}

-- Size: Disconnection Instruction Note Cancel Quotes Only Q Quotes Only
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.size = 1

-- Parse: Disconnection Instruction Note Cancel Quotes Only Q Quotes Only
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.parse = TvbRange.string

-- Display: Disconnection Instruction Note Cancel Quotes Only Q Quotes Only
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.labels = {
  ["A"] = "Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: All (A)",
  ["L"] = "Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Locked (L)",
  ["O"] = "Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Orders Only (O)",
  ["Q"] = "Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Quotes Only (Q)",
}

box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.labels[value] or "Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Unknown("..value..")"
end

-- Dissect: Disconnection Instruction Note Cancel Quotes Only Q Quotes Only
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_note_cancel_quotes_only_q_quotes_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Duration Type: A: Auction or Kill D: Order is Valid until GTD date (GTD) E: Immediate order,
-- cannot be booked (FAK) F: Valid until instrument expiration (GTC) J: Valid for the current Day
-- only (Day) W: Valid for the current session order only

box_boxoptions_solaorderentry_sail_v2_25.duration_type = {}

-- Size: Duration Type
box_boxoptions_solaorderentry_sail_v2_25.duration_type.size = 1

-- Parse: Duration Type
box_boxoptions_solaorderentry_sail_v2_25.duration_type.parse = TvbRange.string

-- Display: Duration Type
box_boxoptions_solaorderentry_sail_v2_25.duration_type.labels = {
  ["A"] = "Duration Type: Auction Or Kill (A)",
  ["D"] = "Duration Type: Order Is Valid Until Gtd Date Gtd (D)",
  ["E"] = "Duration Type: Immediate Order Cannot Be Booked Fak (E)",
  ["F"] = "Duration Type: Valid Until Instrument Expiration Gtc (F)",
  ["J"] = "Duration Type: Valid For The Current Day Only Day (J)",
  ["W"] = "Duration Type: Valid For The Current Session Order Only (W)",
}

box_boxoptions_solaorderentry_sail_v2_25.duration_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.duration_type.labels[value] or "Duration Type: Unknown("..value..")"
end

-- Dissect: Duration Type
box_boxoptions_solaorderentry_sail_v2_25.duration_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.duration_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.duration_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.duration_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.duration_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Enabled Y Yes N No: Y: Yes N: No

box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no = {}

-- Size: Enabled Y Yes N No
box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.size = 1

-- Parse: Enabled Y Yes N No
box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.parse = TvbRange.string

-- Display: Enabled Y Yes N No
box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.labels = {
  ["Y"] = "Enabled Y Yes N No: Yes (Y)",
  ["N"] = "Enabled Y Yes N No: No (N)",
}

box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.labels[value] or "Enabled Y Yes N No: Unknown("..value..")"
end

-- Dissect: Enabled Y Yes N No
box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.enabled_y_yes_n_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Of Text: End of text, a byte of binary 3, closing every Sail message

box_boxoptions_solaorderentry_sail_v2_25.end_of_text = {}

-- Size: End Of Text
box_boxoptions_solaorderentry_sail_v2_25.end_of_text.size = 1

-- Parse: End Of Text
box_boxoptions_solaorderentry_sail_v2_25.end_of_text.parse = TvbRange.uint

-- Display: End Of Text
box_boxoptions_solaorderentry_sail_v2_25.end_of_text.display = function(value)
  if value == 3 then
    return "End Of Text: Etx (3)"
  end

  return "End Of Text: Unknown("..value..")"
end

-- Dissect: End Of Text
box_boxoptions_solaorderentry_sail_v2_25.end_of_text.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.end_of_text.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.end_of_text.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.end_of_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.end_of_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ended Session Id: Identifies current session ID If set to blank spaces, this means the
-- Participant wants to connect to the current session ID.

box_boxoptions_solaorderentry_sail_v2_25.ended_session_id = {}

-- Size: Ended Session Id
box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.size = 4

-- Parse: Ended Session Id
box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.parse = TvbRange.string

-- Display: Ended Session Id
box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.display = function(value)
  return "Ended Session Id: "..value
end

-- Dissect: Ended Session Id
box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.ended_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Refer to Error Codes for error code definitions.

box_boxoptions_solaorderentry_sail_v2_25.error_code = {}

-- Size: Error Code
box_boxoptions_solaorderentry_sail_v2_25.error_code.size = 4

-- Display: Error Code
box_boxoptions_solaorderentry_sail_v2_25.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
box_boxoptions_solaorderentry_sail_v2_25.error_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.error_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_code, range, value, "Error Code: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_code, range, value, "Error Code: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Error Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Description: Stated inline as String (100)

box_boxoptions_solaorderentry_sail_v2_25.error_description = {}

-- Size: Error Description
box_boxoptions_solaorderentry_sail_v2_25.error_description.size = 100

-- Display: Error Description
box_boxoptions_solaorderentry_sail_v2_25.error_description.display = function(value)
  return "Error Description: "..value
end

-- Dissect: Error Description
box_boxoptions_solaorderentry_sail_v2_25.error_description.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.error_description.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.error_description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Detail: Free format text string used to provide additional detail on errors. Left
-- justified, right blank filled Format rules: None of the following ascii characters: ‘%’ (percent
-- sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign), ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII
-- characters in the decimal code ranges between 0 and 31 and 127 and up.

box_boxoptions_solaorderentry_sail_v2_25.error_detail = {}

-- Size: Error Detail
box_boxoptions_solaorderentry_sail_v2_25.error_detail.size = 200

-- Display: Error Detail
box_boxoptions_solaorderentry_sail_v2_25.error_detail.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Error Detail: No Value"
  end

  return "Error Detail: "..value
end

-- Dissect: Error Detail
box_boxoptions_solaorderentry_sail_v2_25.error_detail.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.error_detail.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.error_detail.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Error Detail: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_detail, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Message: Stated inline as String (100)

box_boxoptions_solaorderentry_sail_v2_25.error_message = {}

-- Size: Error Message
box_boxoptions_solaorderentry_sail_v2_25.error_message.size = 100

-- Display: Error Message
box_boxoptions_solaorderentry_sail_v2_25.error_message.display = function(value)
  return "Error Message: "..value
end

-- Dissect: Error Message
box_boxoptions_solaorderentry_sail_v2_25.error_message.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.error_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.error_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Position: Stated inline as Numeric (4)

box_boxoptions_solaorderentry_sail_v2_25.error_position = {}

-- Size: Error Position
box_boxoptions_solaorderentry_sail_v2_25.error_position.size = 4

-- Display: Error Position
box_boxoptions_solaorderentry_sail_v2_25.error_position.display = function(value)
  return "Error Position: "..value
end

-- Dissect: Error Position
box_boxoptions_solaorderentry_sail_v2_25.error_position.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.error_position.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_position, range, value, "Error Position: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_position, range, value, "Error Position: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Error Position is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.error_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Message Id: Identifies a message sent by the exchange for a Participant connection. It
-- represents the exchange identifier of the message for the current session. It is used in a
-- Connection message as a retransmission starting point. If equal to zeroes: start from 1st message
-- of the session. If equal to blanks: start from next message for Participant. If valid Exchange
-- Message ID: start at this message ID or the next message for the Participant. If it contains
-- spaces, it means that this field is not subject to re-transmission.

box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id = {}

-- Size: Exchange Message Id
box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.size = 6

-- Parse: Exchange Message Id
box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.parse = TvbRange.string

-- Display: Exchange Message Id
box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.display = function(value)
  return "Exchange Message Id: "..value
end

-- Dissect: Exchange Message Id
box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.exchange_message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executing Participant: Contains the digit portion of the Participant ID of the Participant to
-- whom the

box_boxoptions_solaorderentry_sail_v2_25.executing_participant = {}

-- Size: Executing Participant
box_boxoptions_solaorderentry_sail_v2_25.executing_participant.size = 4

-- Parse: Executing Participant
box_boxoptions_solaorderentry_sail_v2_25.executing_participant.parse = TvbRange.string

-- Display: Executing Participant
box_boxoptions_solaorderentry_sail_v2_25.executing_participant.display = function(value)
  return "Executing Participant: "..value
end

-- Dissect: Executing Participant
box_boxoptions_solaorderentry_sail_v2_25.executing_participant.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.executing_participant.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.executing_participant.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.executing_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.executing_participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Last User Sequence Id: Identifies all the incoming business messages for one connection.
-- Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in
-- message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is
-- required to reset back to 0 (zero), and then increment by 1 for each new business message sent to
-- the Exchange. The same reset is required when the Participant reaches the next maximum User
-- Sequence ID of 99999999 and so on.

box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id = {}

-- Size: Expected Last User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.size = 8

-- Display: Expected Last User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.display = function(value)
  return "Expected Last User Sequence Id: "..value
end

-- Dissect: Expected Last User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.expected_last_user_sequence_id, range, value, "Expected Last User Sequence Id: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.expected_last_user_sequence_id, range, value, "Expected Last User Sequence Id: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Expected Last User Sequence Id is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.expected_last_user_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Identifies a firm referenced in the SOLA® database

box_boxoptions_solaorderentry_sail_v2_25.firm_id = {}

-- Size: Firm Id
box_boxoptions_solaorderentry_sail_v2_25.firm_id.size = 4

-- Parse: Firm Id
box_boxoptions_solaorderentry_sail_v2_25.firm_id.parse = TvbRange.string

-- Display: Firm Id
box_boxoptions_solaorderentry_sail_v2_25.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
box_boxoptions_solaorderentry_sail_v2_25.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.firm_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.firm_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First User Sequence ID: Identifies all the incoming business messages for one connection. Must be
-- sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message
-- sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required
-- to reset back to 0 (zero), and then increment by 1 for each new business message sent to the
-- Exchange. The same reset is required when the Participant reaches the next maximum User Sequence
-- ID of 99999999 and so on.

box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id = {}

-- Size: First User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.size = 8

-- Display: First User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.display = function(value)
  return "First User Sequence ID: "..value
end

-- Dissect: First User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.first_user_sequence_id, range, value, "First User Sequence ID: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.first_user_sequence_id, range, value, "First User Sequence ID: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "First User Sequence ID is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.first_user_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Sequence ID: States a gap in the exchange message sequence

box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id = {}

-- Size: Gap Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.size = 2

-- Display: Gap Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.display = function(value)
  return "Gap Sequence ID: "..value
end

-- Dissect: Gap Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gap_sequence_id, range, value, "Gap Sequence ID: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gap_sequence_id, range, value, "Gap Sequence ID: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Gap Sequence ID is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gap_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Group Identification within the system. A Group is composed of instruments and is usually
-- associated with a specific underlying.

box_boxoptions_solaorderentry_sail_v2_25.group = {}

-- Size: Group
box_boxoptions_solaorderentry_sail_v2_25.group.size = 2

-- Parse: Group
box_boxoptions_solaorderentry_sail_v2_25.group.parse = TvbRange.string

-- Display: Group
box_boxoptions_solaorderentry_sail_v2_25.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
box_boxoptions_solaorderentry_sail_v2_25.group.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.group.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.group.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group State: This parameter indicates the new status of the group. For message type NG, it
-- contains one of the following values: B: Post session C: Consultation Start F: Consultation End
-- I: Prohibited M: Mini-batch N: Market Operation Center Intervention O: Opening P: Pre-opening S:
-- Continuous Trading Session Z: Interrupted

box_boxoptions_solaorderentry_sail_v2_25.group_state = {}

-- Size: Group State
box_boxoptions_solaorderentry_sail_v2_25.group_state.size = 1

-- Parse: Group State
box_boxoptions_solaorderentry_sail_v2_25.group_state.parse = TvbRange.string

-- Display: Group State
box_boxoptions_solaorderentry_sail_v2_25.group_state.labels = {
  ["B"] = "Group State: Post Session (B)",
  ["C"] = "Group State: Consultation Start (C)",
  ["F"] = "Group State: Consultation End (F)",
  ["I"] = "Group State: Prohibited (I)",
  ["M"] = "Group State: Mini Batch (M)",
  ["N"] = "Group State: Market Operation Center Intervention (N)",
  ["O"] = "Group State: Opening (O)",
  ["P"] = "Group State: Pre Opening (P)",
  ["S"] = "Group State: Continuous Trading Session (S)",
  ["Z"] = "Group State: Interrupted (Z)",
}

box_boxoptions_solaorderentry_sail_v2_25.group_state.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.group_state.labels[value] or "Group State: Unknown("..value..")"
end

-- Dissect: Group State
box_boxoptions_solaorderentry_sail_v2_25.group_state.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.group_state.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.group_state.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.group_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gtd Date: Must be present if Duration Type is D. Represents the order's last active day.

box_boxoptions_solaorderentry_sail_v2_25.gtd_date = {}

-- Size: Gtd Date
box_boxoptions_solaorderentry_sail_v2_25.gtd_date.size = 8

-- Parse: Gtd Date
box_boxoptions_solaorderentry_sail_v2_25.gtd_date.parse = TvbRange.string

-- Display: Gtd Date
box_boxoptions_solaorderentry_sail_v2_25.gtd_date.display = function(value)
  return "Gtd Date: "..value
end

-- Dissect: Gtd Date
box_boxoptions_solaorderentry_sail_v2_25.gtd_date.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.gtd_date.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.gtd_date.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.gtd_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.gtd_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hedge Spec: H: Hedger S: Speculator

box_boxoptions_solaorderentry_sail_v2_25.hedge_spec = {}

-- Size: Hedge Spec
box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size = 1

-- Parse: Hedge Spec
box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.parse = TvbRange.string

-- Display: Hedge Spec
box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.labels = {
  ["H"] = "Hedge Spec: Hedger (H)",
  ["S"] = "Hedge Spec: Speculator (S)",
}

box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.labels[value] or "Hedge Spec: Unknown("..value..")"
end

-- Dissect: Hedge Spec
box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.hedge_spec, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Id Code For The Counterpart Participant: Identifies a firm referenced in the SOLA® database

box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant = {}

-- Size: Id Code For The Counterpart Participant
box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size = 4

-- Parse: Id Code For The Counterpart Participant
box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.parse = TvbRange.string

-- Display: Id Code For The Counterpart Participant
box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.display = function(value)
  return "Id Code For The Counterpart Participant: "..value
end

-- Dissect: Id Code For The Counterpart Participant
box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.id_code_for_the_counterpart_participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iml Handling: All Public Customer Orders sent to BOX must include NBBO filtering instructions: 1.
-- NBBO Filtering and IML Routing: The order is filtered for NBBO and is routed to the best away
-- Exchange if it is executed and BOX is not at NBBO. 2. No NBBO Filtering: The order is not
-- filtered for NBBO. This type of filtering is not acceptable for Public Customer and Broker Dealer
-- origin orders, regardless of whether they are for BOX Participants or not. 3. NBBO Filtering and
-- No IML Routing: Order filtered against NBBO without Inter-Market Linkage routing instructions,
-- the Order being rejected back to the sender if it is marketable at the time of reception and BOX
-- is not at NBBO. For Complex Order, this is the only valid value. 4. InBound ISO order. The order
-- is a Limit and IOC order. It is not filtered against NBBO and not routed away. 5. Contingent
-- Orders: Specifies that the Auction or Floor Trade is contingent and should not be controlled
-- against the NBBO for the execution price. Only used for Solicitation, Facilitation and Floor
-- Trades. The only values supported for Solicitation and Facilitation are 3 and 5. 6. No Exposure
-- for Complex Order Instrument upon entry. Default behaviour for Complex Order Instrument is to be
-- exposed upon entry. Only valid for Complex Order.

box_boxoptions_solaorderentry_sail_v2_25.iml_handling = {}

-- Size: Iml Handling
box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size = 1

-- Display: Iml Handling
box_boxoptions_solaorderentry_sail_v2_25.iml_handling.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Iml Handling: No Value"
  end

  return "Iml Handling: "..value
end

-- Dissect: Iml Handling
box_boxoptions_solaorderentry_sail_v2_25.iml_handling.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Iml Handling: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.iml_handling, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inactivity Interval: Number of missed heartbeats before considering the user disconnected. If set
-- to 0, the user is never considered as disconnected by the system.

box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval = {}

-- Size: Inactivity Interval
box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.size = 2

-- Display: Inactivity Interval
box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Inactivity Interval: No Value"
  end

  return "Inactivity Interval: "..value
end

-- Dissect: Inactivity Interval
box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.inactivity_interval, range, value, "Inactivity Interval: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.inactivity_interval, range, value, "Inactivity Interval: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Inactivity Interval is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.inactivity_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument: Instrument identification within a Group

box_boxoptions_solaorderentry_sail_v2_25.instrument = {}

-- Size: Instrument
box_boxoptions_solaorderentry_sail_v2_25.instrument.size = 4

-- Parse: Instrument
box_boxoptions_solaorderentry_sail_v2_25.instrument.parse = TvbRange.string

-- Display: Instrument
box_boxoptions_solaorderentry_sail_v2_25.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
box_boxoptions_solaorderentry_sail_v2_25.instrument.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.instrument.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.instrument.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Optional: Instrument identification within a Group

box_boxoptions_solaorderentry_sail_v2_25.instrument_optional = {}

-- Size: Instrument Optional
box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size = 4

-- Parse: Instrument Optional
box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.parse = TvbRange.string

-- Display: Instrument Optional
box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.display = function(value)
  return "Instrument Optional: "..value
end

-- Dissect: Instrument Optional
box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.instrument_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Exchange Message Id Sent To Participant: Identifies a message sent by the exchange for a
-- Participant connection. It represents the exchange identifier of the message for the current
-- session. It is used in a Connection message as a retransmission starting point. If equal to
-- zeroes: start from 1st message of the session. If equal to blanks: start from next message for
-- Participant. If valid Exchange Message ID: start at this message ID or the next message for the
-- Participant. If it contains spaces, it means that this field is not subject to re-transmission.

box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant = {}

-- Size: Last Exchange Message Id Sent To Participant
box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.size = 6

-- Parse: Last Exchange Message Id Sent To Participant
box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.parse = TvbRange.string

-- Display: Last Exchange Message Id Sent To Participant
box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.display = function(value)
  return "Last Exchange Message Id Sent To Participant: "..value
end

-- Dissect: Last Exchange Message Id Sent To Participant
box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_exchange_message_id_sent_to_participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last User Sequence Id Received: Identifies all the incoming business messages for one connection.
-- Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in
-- message sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is
-- required to reset back to 0 (zero), and then increment by 1 for each new business message sent to
-- the Exchange. The same reset is required when the Participant reaches the next maximum User
-- Sequence ID of 99999999 and so on.

box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received = {}

-- Size: Last User Sequence Id Received
box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size = 8

-- Display: Last User Sequence Id Received
box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Last User Sequence Id Received: No Value"
  end

  return "Last User Sequence Id Received: "..value
end

-- Dissect: Last User Sequence Id Received
box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_user_sequence_id_received, range, value, "Last User Sequence Id Received: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_user_sequence_id_received, range, value, "Last User Sequence Id Received: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Last User Sequence Id Received is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.last_user_sequence_id_received, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Group: Group Identification within the system. A Group is composed of instruments and is
-- usually associated with a specific underlying.

box_boxoptions_solaorderentry_sail_v2_25.leg_group = {}

-- Size: Leg Group
box_boxoptions_solaorderentry_sail_v2_25.leg_group.size = 2

-- Parse: Leg Group
box_boxoptions_solaorderentry_sail_v2_25.leg_group.parse = TvbRange.string

-- Display: Leg Group
box_boxoptions_solaorderentry_sail_v2_25.leg_group.display = function(value)
  return "Leg Group: "..value
end

-- Dissect: Leg Group
box_boxoptions_solaorderentry_sail_v2_25.leg_group.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_group.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.leg_group.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Instrument: Instrument identification within a Group

box_boxoptions_solaorderentry_sail_v2_25.leg_instrument = {}

-- Size: Leg Instrument
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.size = 4

-- Parse: Leg Instrument
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.parse = TvbRange.string

-- Display: Leg Instrument
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.display = function(value)
  return "Leg Instrument: "..value
end

-- Dissect: Leg Instrument
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Instrument Id: Instrument identification within a Group

box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id = {}

-- Size: Leg Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.parse = TvbRange.string

-- Display: Leg Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.display = function(value)
  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Number: ID of the leg of the Complex Order Instrument. Maximum value of 16.

box_boxoptions_solaorderentry_sail_v2_25.leg_number = {}

-- Size: Leg Number
box_boxoptions_solaorderentry_sail_v2_25.leg_number.size = 2

-- Display: Leg Number
box_boxoptions_solaorderentry_sail_v2_25.leg_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Leg Number: No Value"
  end

  return "Leg Number: "..value
end

-- Dissect: Leg Number
box_boxoptions_solaorderentry_sail_v2_25.leg_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_number, range, value, "Leg Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_number, range, value, "Leg Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Leg Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Quantity Ratio: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio = {}

-- Size: Leg Quantity Ratio
box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.size = 8

-- Display: Leg Quantity Ratio
box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.display = function(value)
  return "Leg Quantity Ratio: "..value
end

-- Dissect: Leg Quantity Ratio
box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_quantity_ratio, range, value, "Leg Quantity Ratio: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_quantity_ratio, range, value, "Leg Quantity Ratio: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Leg Quantity Ratio is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_quantity_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Verb: Identifies an order/quote side B: Buy S: Sell

box_boxoptions_solaorderentry_sail_v2_25.leg_verb = {}

-- Size: Leg Verb
box_boxoptions_solaorderentry_sail_v2_25.leg_verb.size = 1

-- Parse: Leg Verb
box_boxoptions_solaorderentry_sail_v2_25.leg_verb.parse = TvbRange.string

-- Display: Leg Verb
box_boxoptions_solaorderentry_sail_v2_25.leg_verb.labels = {
  ["B"] = "Leg Verb: Buy (B)",
  ["S"] = "Leg Verb: Sell (S)",
}

box_boxoptions_solaorderentry_sail_v2_25.leg_verb.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.leg_verb.labels[value] or "Leg Verb: Unknown("..value..")"
end

-- Dissect: Leg Verb
box_boxoptions_solaorderentry_sail_v2_25.leg_verb.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.leg_verb.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.leg_verb.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.leg_verb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_verb, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Status: Indicates if the trade adds or removes liquidity M: Maker T: Taker [ ]: Trade
-- is not eligible for Make or Take fee pricing structure

box_boxoptions_solaorderentry_sail_v2_25.liquidity_status = {}

-- Size: Liquidity Status
box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size = 1

-- Parse: Liquidity Status
box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.parse = TvbRange.string

-- Display: Liquidity Status
box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.labels = {
  ["M"] = "Liquidity Status: Maker (M)",
  ["T"] = "Liquidity Status: Taker (T)",
}

box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.labels[value] or "Liquidity Status: Unknown("..value..")"
end

-- Dissect: Liquidity Status
box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.liquidity_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Delta Value: Stated inline as Numeric (8)

box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value = {}

-- Size: Maximum Delta Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.size = 8

-- Display: Maximum Delta Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Maximum Delta Value: No Value"
  end

  return "Maximum Delta Value: "..value
end

-- Dissect: Maximum Delta Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_value, range, value, "Maximum Delta Value: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_value, range, value, "Maximum Delta Value: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Maximum Delta Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Delta Volume: Stated inline as Numeric (8)

box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume = {}

-- Size: Maximum Delta Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.size = 8

-- Display: Maximum Delta Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Maximum Delta Volume: No Value"
  end

  return "Maximum Delta Volume: "..value
end

-- Dissect: Maximum Delta Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_volume, range, value, "Maximum Delta Volume: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_volume, range, value, "Maximum Delta Volume: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Maximum Delta Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_delta_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Total Value: Stated inline as Numeric (8)

box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value = {}

-- Size: Maximum Total Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.size = 8

-- Display: Maximum Total Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Maximum Total Value: No Value"
  end

  return "Maximum Total Value: "..value
end

-- Dissect: Maximum Total Value
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_value, range, value, "Maximum Total Value: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_value, range, value, "Maximum Total Value: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Maximum Total Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Total Volume: Stated inline as Numeric (8)

box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume = {}

-- Size: Maximum Total Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.size = 8

-- Display: Maximum Total Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Maximum Total Volume: No Value"
  end

  return "Maximum Total Volume: "..value
end

-- Dissect: Maximum Total Volume
box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_volume, range, value, "Maximum Total Volume: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_volume, range, value, "Maximum Total Volume: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Maximum Total Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.maximum_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Memo: Free text zone can be used to transmit additional information for processing. No
-- validations are carried out on this field.

box_boxoptions_solaorderentry_sail_v2_25.memo = {}

-- Size: Memo
box_boxoptions_solaorderentry_sail_v2_25.memo.size = 50

-- Display: Memo
box_boxoptions_solaorderentry_sail_v2_25.memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Memo: No Value"
  end

  return "Memo: "..value
end

-- Dissect: Memo
box_boxoptions_solaorderentry_sail_v2_25.memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Memo: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the Sail message, little endian, right justified and left filled with
-- zeroes, ahead of the message itself

box_boxoptions_solaorderentry_sail_v2_25.message_length = {}

-- Size: Message Length
box_boxoptions_solaorderentry_sail_v2_25.message_length.size = 4

-- Parse: Message Length
box_boxoptions_solaorderentry_sail_v2_25.message_length.parse = TvbRange.le_uint

-- Display: Message Length
box_boxoptions_solaorderentry_sail_v2_25.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
box_boxoptions_solaorderentry_sail_v2_25.message_length.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.message_length.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.message_length.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Time Local: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.message_time_local = {}

-- Size: Message Time Local
box_boxoptions_solaorderentry_sail_v2_25.message_time_local.size = 6

-- Display: Message Time Local
box_boxoptions_solaorderentry_sail_v2_25.message_time_local.display = function(value)
  return "Message Time Local: "..value
end

-- Dissect: Message Time Local
box_boxoptions_solaorderentry_sail_v2_25.message_time_local.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.message_time_local.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_time_local, range, value, "Message Time Local: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_time_local, range, value, "Message Time Local: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Message Time Local is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.message_time_local.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_time_local, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Timestamp: Time of day the trading engine states, HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.message_timestamp = {}

-- Size: Message Timestamp
box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.size = 6

-- Display: Message Timestamp
box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.display = function(value)
  return "Message Timestamp: "..value
end

-- Dissect: Message Timestamp
box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_timestamp, range, value, "Message Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_timestamp, range, value, "Message Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Message Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The two characters naming which message follows the header

box_boxoptions_solaorderentry_sail_v2_25.message_type = {}

-- Size: Message Type
box_boxoptions_solaorderentry_sail_v2_25.message_type.size = 2

-- Parse: Message Type
box_boxoptions_solaorderentry_sail_v2_25.message_type.parse = TvbRange.string

-- Display: Message Type
box_boxoptions_solaorderentry_sail_v2_25.message_type.labels = {
  ["TC"] = "Message Type: User Connection (TC)",
  ["TD"] = "Message Type: User Disconnection (TD)",
  ["TA"] = "Message Type: Disconnection Instruction (TA)",
  ["TH"] = "Message Type: Heartbeat Question (TH)",
  ["TI"] = "Message Type: Heartbeat Response (TI)",
  ["TO"] = "Message Type: Out Of Sequence (TO)",
  ["TE"] = "Message Type: Technical Error Notice (TE)",
  ["TM"] = "Message Type: Disconnection Instruction Acknowledgement (TM)",
  ["TK"] = "Message Type: Connection Acknowledgement (TK)",
  ["TL"] = "Message Type: Disconnection Acknowledgement (TL)",
  ["TT"] = "Message Type: End Of Transmission (TT)",
  ["BD"] = "Message Type: Bulk Quote Data (BD)",
  ["ER"] = "Message Type: Error Notice (ER)",
  ["GC"] = "Message Type: Global Cancellation (GC)",
  ["GZ"] = "Message Type: User Global Cancellation (GZ)",
  ["KD"] = "Message Type: Bulk Quote Data Acknowledgement (KD)",
  ["KE"] = "Message Type: Order Acknowledgement (KE)",
  ["KG"] = "Message Type: Global Cancellation Confirmation (KG)",
  ["KI"] = "Message Type: Improvement Order Acknowlegment (KI)",
  ["KM"] = "Message Type: Order Modification Acknowledgement (KM)",
  ["KN"] = "Message Type: New Complex Order Instrument Acknowledgement (KN)",
  ["KO"] = "Message Type: Standard Acknowledgement (KO)",
  ["KQ"] = "Message Type: Directed Routed Order Rejection And Quote (KQ)",
  ["KT"] = "Message Type: Complex Order Auction Acknowledgement (KT)",
  ["KY"] = "Message Type: Auction Or Improvement Cancellation Acknowledgement (KY)",
  ["KZ"] = "Message Type: Order Cancellation Acknowledgement (KZ)",
  ["LA"] = "Message Type: Bulk Quote Acknowledgement (LA)",
  ["MU"] = "Message Type: Trader Status (MU)",
  ["NC"] = "Message Type: Directed Order Cancellation Notice (NC)",
  ["ND"] = "Message Type: Directed Order Notice (ND)",
  ["NE"] = "Message Type: Excluded Instrument Notice (NE)",
  ["NG"] = "Message Type: Group State Change (NG)",
  ["NL"] = "Message Type: Leg Execution Notice (NL)",
  ["NP"] = "Message Type: Cancellation Of All Quotes Notices (NP)",
  ["NQ"] = "Message Type: Quality Market Maker Notification (NQ)",
  ["NT"] = "Message Type: Execution Notice (NT)",
  ["NU"] = "Message Type: Quote Notice (NU)",
  ["NX"] = "Message Type: Execution Cancellation Notice (NX)",
  ["NY"] = "Message Type: Leg Execution Cancellation Notice (NY)",
  ["NZ"] = "Message Type: Order Cancellation Notice By System (NZ)",
  ["OA"] = "Message Type: Auction Entry (OA)",
  ["OD"] = "Message Type: Directed Order Acceptation (OD)",
  ["OE"] = "Message Type: Order Entry (OE)",
  ["OI"] = "Message Type: Improvement Order Entry (OI)",
  ["OM"] = "Message Type: Order Modification (OM)",
  ["ON"] = "Message Type: New Complex Order Instrument (ON)",
  ["OT"] = "Message Type: Complex Order Auction Entry (OT)",
  ["QP"] = "Message Type: Bulk Quote (QP)",
  ["RE"] = "Message Type: Executing Participant Connection (RE)",
  ["RF"] = "Message Type: Executing Participant Disconnection (RF)",
  ["RP"] = "Message Type: Market Maker Protection Subscription (RP)",
  ["RQ"] = "Message Type: Request For Quote (RQ)",
  ["XE"] = "Message Type: Order Cancellation (XE)",
  ["XI"] = "Message Type: Improvement Order Cancellation (XI)",
}

box_boxoptions_solaorderentry_sail_v2_25.message_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
box_boxoptions_solaorderentry_sail_v2_25.message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.message_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.message_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Types To Be Received: List of message types requested by the Participant.

box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received = {}

-- Size: Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.size = 2

-- Parse: Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.parse = TvbRange.string

-- Display: Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.display = function(value)
  return "Message Types To Be Received: "..value
end

-- Dissect: Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.message_types_to_be_received, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mm Cat User Time: Time at which Market Maker sent their Bulk Quote message to BOX, represented in
-- number of nanoseconds since midnight of the current day, use Eastern Time zone. Must be left
-- blank if not used. BOX will not do any validation of the value provided. The Base62 character set
-- is: “0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz” Any other character is
-- evaluated as 0.

box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time = {}

-- Size: Mm Cat User Time
box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.size = 8

-- Parse: Mm Cat User Time
box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.parse = TvbRange.string

-- Display: Mm Cat User Time
box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.display = function(value)
  return "Mm Cat User Time: "..value
end

-- Dissect: Mm Cat User Time
box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.mm_cat_user_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modified Order Id: Order ID of the order being modified.

box_boxoptions_solaorderentry_sail_v2_25.modified_order_id = {}

-- Size: Modified Order Id
box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.size = 8

-- Parse: Modified Order Id
box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.parse = TvbRange.string

-- Display: Modified Order Id
box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.display = function(value)
  return "Modified Order Id: "..value
end

-- Dissect: Modified Order Id
box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.modified_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nb Legs: Stated inline as Numeric (2)

box_boxoptions_solaorderentry_sail_v2_25.nb_legs = {}

-- Size: Nb Legs
box_boxoptions_solaorderentry_sail_v2_25.nb_legs.size = 2

-- Display: Nb Legs
box_boxoptions_solaorderentry_sail_v2_25.nb_legs.display = function(value)
  return "Nb Legs: "..value
end

-- Dissect: Nb Legs
box_boxoptions_solaorderentry_sail_v2_25.nb_legs.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.nb_legs.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_legs, range, value, "Nb Legs: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_legs, range, value, "Nb Legs: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Nb Legs is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.nb_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nb Of Instruments: Stated inline as Numeric (4)

box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments = {}

-- Size: Nb Of Instruments
box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.size = 4

-- Display: Nb Of Instruments
box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.display = function(value)
  return "Nb Of Instruments: "..value
end

-- Dissect: Nb Of Instruments
box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_of_instruments, range, value, "Nb Of Instruments: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_of_instruments, range, value, "Nb Of Instruments: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Nb Of Instruments is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.nb_of_instruments, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price: Price with format indicator and price mantissa Format indicator (1): If the format
-- indicator is Alpha, it means that the price is negative (A means negative value with no decimal,
-- B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the
-- format indicator is Numeric, it means that the price is positive (0 means positive value with no
-- decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.).
-- If the format indicator is set to spaces, it means that the price is not significant. Price
-- mantissa (9): Represents the price value including the number of decimals defined in the format
-- indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format
-- indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa =
-- 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.new_price = {}

-- Size: New Price
box_boxoptions_solaorderentry_sail_v2_25.new_price.size = 10

-- Parse: New Price
box_boxoptions_solaorderentry_sail_v2_25.new_price.parse = TvbRange.string

-- Display: New Price
box_boxoptions_solaorderentry_sail_v2_25.new_price.display = function(value)
  return "New Price: "..value
end

-- Dissect: New Price
box_boxoptions_solaorderentry_sail_v2_25.new_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.new_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.new_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.new_quantity = {}

-- Size: New Quantity
box_boxoptions_solaorderentry_sail_v2_25.new_quantity.size = 8

-- Display: New Quantity
box_boxoptions_solaorderentry_sail_v2_25.new_quantity.display = function(value)
  return "New Quantity: "..value
end

-- Dissect: New Quantity
box_boxoptions_solaorderentry_sail_v2_25.new_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.new_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_quantity, range, value, "New Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_quantity, range, value, "New Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "New Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.new_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Instructions Present In The Message: Stated inline as Numeric (2)

box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message = {}

-- Size: Number Of Instructions Present In The Message
box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.size = 2

-- Display: Number Of Instructions Present In The Message
box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.display = function(value)
  return "Number Of Instructions Present In The Message: "..value
end

-- Dissect: Number Of Instructions Present In The Message
box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_instructions_present_in_the_message, range, value, "Number Of Instructions Present In The Message: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_instructions_present_in_the_message, range, value, "Number Of Instructions Present In The Message: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Number Of Instructions Present In The Message is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_instructions_present_in_the_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Stated inline as Numeric (2)

box_boxoptions_solaorderentry_sail_v2_25.number_of_legs = {}

-- Size: Number Of Legs
box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.size = 2

-- Display: Number Of Legs
box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_legs, range, value, "Number Of Legs: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_legs, range, value, "Number Of Legs: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Number Of Legs is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Message Types To Be Received: Indicates the number of message types (specified further
-- in the message) the

box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received = {}

-- Size: Number Of Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.size = 2

-- Display: Number Of Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.display = function(value)
  return "Number Of Message Types To Be Received: "..value
end

-- Dissect: Number Of Message Types To Be Received
box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_message_types_to_be_received, range, value, "Number Of Message Types To Be Received: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_message_types_to_be_received, range, value, "Number Of Message Types To Be Received: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Number Of Message Types To Be Received is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_message_types_to_be_received, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Quotes: Stated inline as Numeric (3)

box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes = {}

-- Size: Number Of Quotes
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.size = 3

-- Display: Number Of Quotes
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.display = function(value)
  return "Number Of Quotes: "..value
end

-- Dissect: Number Of Quotes
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes, range, value, "Number Of Quotes: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes, range, value, "Number Of Quotes: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Number Of Quotes is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Quotes In Error: Stated inline as Numeric (3)

box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error = {}

-- Size: Number Of Quotes In Error
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.size = 3

-- Display: Number Of Quotes In Error
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.display = function(value)
  return "Number Of Quotes In Error: "..value
end

-- Dissect: Number Of Quotes In Error
box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes_in_error, range, value, "Number Of Quotes In Error: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes_in_error, range, value, "Number Of Quotes In Error: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Number Of Quotes In Error is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.number_of_quotes_in_error, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Indicates how the Participant's position will be handled by the clearing system.
-- Valid Values for options and individual leg of a Complex Order instrument: C: Close (all legs or
-- single instrument) O: Open (all legs or single instrument) For Complex Orders, ' ' must be used.
-- It indicates that the OpenClose positions are specified in the Post Trading Instruction field.
-- For Legacy support, the following values are still supported for Complex Orders: 1: 1st leg Open,
-- 2nd leg Close 2: 1st leg Close, 2nd leg Open 3: 1st leg Open, 2nd leg Open, 3rd leg Close 4: 1st
-- leg Open, 2nd leg Close, 3rd leg Open 5: 1st leg Open, 2nd leg Close, 3rd leg Close 6: 1st leg
-- Close, 2nd leg Open, 3rd leg Open 7: 1st leg Close, 2nd leg Open, 3rd leg Close 8: 1st leg Close,
-- 2nd leg Close, 3rd leg Open A: 1st leg Open, 2nd leg Open, 3rd leg Open, 4th leg Close B: 1st leg
-- Open, 2nd leg Open, 3rd leg Close, 4th leg Open D: 1st leg Open, 2nd leg Open, 3rd leg Close, 4th
-- leg Close E: 1st leg Open, 2nd leg Close, 3rd leg Open, 4th leg Open F: 1st leg Open, 2nd leg
-- Close, 3rd leg Open, 4th leg Close G: 1st leg Open, 2nd leg Close, 3rd leg Close, 4th leg Open H:
-- 1st leg Open, 2nd leg Close, 3rd leg Close, 4th leg Close I: 1st leg Close, 2nd leg Open, 3rd leg
-- Open, 4th leg Open J: 1st leg Close, 2nd leg Open, 3rd leg Open, 4th leg Close K: 1st leg Close,
-- 2nd leg Open, 3rd leg Close, 4th leg Open L: 1st leg Close, 2nd leg Open, 3rd leg Close, 4th leg
-- Close M: 1st leg Close, 2nd leg Close, 3rd leg Open, 4th leg Open N: 1st leg Close, 2nd leg
-- Close, 3rd leg Open, 4th leg Close P: 1st leg Close, 2nd leg Close, 3rd leg Close, 4th leg Open

box_boxoptions_solaorderentry_sail_v2_25.open_close = {}

-- Size: Open Close
box_boxoptions_solaorderentry_sail_v2_25.open_close.size = 1

-- Parse: Open Close
box_boxoptions_solaorderentry_sail_v2_25.open_close.parse = TvbRange.string

-- Display: Open Close
box_boxoptions_solaorderentry_sail_v2_25.open_close.labels = {
  ["C"] = "Open Close: Close All Legs Or Single Instrument (C)",
  ["O"] = "Open Close: Open All Legs Or Single Instrument For Complex Orders Must Be Used It Indicates That The Open Close Positions Are Specified In The Post Trading Instruction Field For Legacy Support The Following Values Are Still Supported For Complex Orders (O)",
  ["1"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close (1)",
  ["2"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open (2)",
  ["3"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Open 3 Rd Leg Close (3)",
  ["4"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Open (4)",
  ["5"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Close (5)",
  ["6"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Open (6)",
  ["7"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Close (7)",
  ["8"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Close 3 Rd Leg Open (8)",
  ["A"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Open 3 Rd Leg Open 4 Th Leg Close (A)",
  ["B"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Open 3 Rd Leg Close 4 Th Leg Open (B)",
  ["D"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Open 3 Rd Leg Close 4 Th Leg Close (D)",
  ["E"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Open 4 Th Leg Open (E)",
  ["F"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Open 4 Th Leg Close (F)",
  ["G"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Close 4 Th Leg Open (G)",
  ["H"] = "Open Close: Legs 1 St Leg Open 2 Nd Leg Close 3 Rd Leg Close 4 Th Leg Close (H)",
  ["I"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Open 4 Th Leg Open (I)",
  ["J"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Open 4 Th Leg Close (J)",
  ["K"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Close 4 Th Leg Open (K)",
  ["L"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Open 3 Rd Leg Close 4 Th Leg Close (L)",
  ["M"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Close 3 Rd Leg Open 4 Th Leg Open (M)",
  ["N"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Close 3 Rd Leg Open 4 Th Leg Close (N)",
  ["P"] = "Open Close: Legs 1 St Leg Close 2 Nd Leg Close 3 Rd Leg Close 4 Th Leg Open (P)",
}

box_boxoptions_solaorderentry_sail_v2_25.open_close.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
box_boxoptions_solaorderentry_sail_v2_25.open_close.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.open_close.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.open_close.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Identifies an order. Associated with Group ID and Instrument ID; it is the Order Key
-- identifier

box_boxoptions_solaorderentry_sail_v2_25.order_id = {}

-- Size: Order Id
box_boxoptions_solaorderentry_sail_v2_25.order_id.size = 8

-- Parse: Order Id
box_boxoptions_solaorderentry_sail_v2_25.order_id.parse = TvbRange.string

-- Display: Order Id
box_boxoptions_solaorderentry_sail_v2_25.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id Error Notice: Client Order Id Unique identifier for orders as assigned by participants.
-- Trailing blanks are not significant.

box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice = {}

-- Size: Order Id Error Notice
box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.size = 20

-- Display: Order Id Error Notice
box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.display = function(value)
  -- Check if field has value
  if value == nil or value == '' or value == "0" then
    return "Order Id Error Notice: No Value"
  end

  return "Order Id Error Notice: "..value
end

-- Dissect: Order Id Error Notice
box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Id Error Notice: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_id_error_notice, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: O: Order Q: Quote

box_boxoptions_solaorderentry_sail_v2_25.order_type = {}

-- Size: Order Type
box_boxoptions_solaorderentry_sail_v2_25.order_type.size = 1

-- Parse: Order Type
box_boxoptions_solaorderentry_sail_v2_25.order_type.parse = TvbRange.string

-- Display: Order Type
box_boxoptions_solaorderentry_sail_v2_25.order_type.labels = {
  ["O"] = "Order Type: Order (O)",
  ["Q"] = "Order Type: Quote (Q)",
}

box_boxoptions_solaorderentry_sail_v2_25.order_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
box_boxoptions_solaorderentry_sail_v2_25.order_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.order_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.order_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Message Type: Type of Message

box_boxoptions_solaorderentry_sail_v2_25.original_message_type = {}

-- Size: Original Message Type
box_boxoptions_solaorderentry_sail_v2_25.original_message_type.size = 2

-- Parse: Original Message Type
box_boxoptions_solaorderentry_sail_v2_25.original_message_type.parse = TvbRange.string

-- Display: Original Message Type
box_boxoptions_solaorderentry_sail_v2_25.original_message_type.display = function(value)
  return "Original Message Type: "..value
end

-- Dissect: Original Message Type
box_boxoptions_solaorderentry_sail_v2_25.original_message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.original_message_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.original_message_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.original_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Id: First Order ID assigned to the order by the trading system

box_boxoptions_solaorderentry_sail_v2_25.original_order_id = {}

-- Size: Original Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size = 8

-- Parse: Original Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_order_id.parse = TvbRange.string

-- Display: Original Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_order_id.display = function(value)
  return "Original Order Id: "..value
end

-- Dissect: Original Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Reference Id: Identifies an order. Associated with Group ID and Instrument ID; it is the
-- Order Key identifier

box_boxoptions_solaorderentry_sail_v2_25.original_reference_id = {}

-- Size: Original Reference Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size = 8

-- Parse: Original Reference Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.parse = TvbRange.string

-- Display: Original Reference Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.display = function(value)
  return "Original Reference Id: "..value
end

-- Dissect: Original Reference Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_reference_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Reference Id Quote Or Order Id: Identifies an order. Associated with Group ID and
-- Instrument ID; it is the Order Key identifier

box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id = {}

-- Size: Original Reference Id Quote Or Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.size = 8

-- Parse: Original Reference Id Quote Or Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.parse = TvbRange.string

-- Display: Original Reference Id Quote Or Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.display = function(value)
  return "Original Reference Id Quote Or Order Id: "..value
end

-- Dissect: Original Reference Id Quote Or Order Id
box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.original_reference_id_quote_or_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password Md 5 Encryption: Contact Technical Help Desk for details Used when establishing a SAIL
-- Logical connection See section 7 for details on how to encode it.

box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption = {}

-- Size: Password Md 5 Encryption
box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.size = 8

-- Parse: Password Md 5 Encryption
box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.parse = TvbRange.string

-- Display: Password Md 5 Encryption
box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.display = function(value)
  return "Password Md 5 Encryption: "..value
end

-- Dissect: Password Md 5 Encryption
box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.password_md_5_encryption, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percent Of Quote: Stated inline as Numeric (8)

box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote = {}

-- Size: Percent Of Quote
box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.size = 8

-- Display: Percent Of Quote
box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Percent Of Quote: No Value"
  end

  return "Percent Of Quote: "..value
end

-- Dissect: Percent Of Quote
box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.percent_of_quote, range, value, "Percent Of Quote: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.percent_of_quote, range, value, "Percent Of Quote: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Percent Of Quote is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.percent_of_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Post Trading Instruction: String of characters This field is used for 4 reasons: Specify a CMTA
-- Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID
-- (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as
-- follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a
-- Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount
-- (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is
-- defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space
-- is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as
-- is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will
-- be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC
-- To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each
-- leg between 2 'P' - up to 16 legs Open/Close are supported. For example:
-- "C950CG980G#ABC#POOCCOCOCCCP" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The
-- SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open .
-- Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8:
-- Close . Leg 9: Close . Leg 10: Close

box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction = {}

-- Size: Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.size = 50

-- Display: Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Post Trading Instruction: No Value"
  end

  return "Post Trading Instruction: "..value
end

-- Dissect: Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Post Trading Instruction: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.post_trading_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Post Trading Instructions: String of characters This field is used for 4 reasons: Specify a CMTA
-- Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market Maker ID
-- (MMID) at OCC. Specify the Open Close of a Complex Order The information can be specified as
-- follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C' To specify a
-- Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify a SubAccount
-- (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign). SubAccount is
-- defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any preceeding space
-- is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent to OCC (Sent as
-- is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB # means ‘AB’ will
-- be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3) will be sent to OCC
-- To specify the OpenClose of a Complex Order, enclose the Open (O) or Close (C) position of each
-- leg between 2 'P' - up to 16 legs Open/Close are supported. For example:
-- "C950CG980G#ABC#POOCCOCOCCCP" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The
-- SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open .
-- Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8:
-- Close . Leg 9: Close . Leg 10: Close

box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions = {}

-- Size: Post Trading Instructions
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.size = 50

-- Display: Post Trading Instructions
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Post Trading Instructions: No Value"
  end

  return "Post Trading Instructions: "..value
end

-- Dissect: Post Trading Instructions
box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Post Trading Instructions: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.post_trading_instructions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pound Sign: Printed by the guide as a field named #. Separates the ClientOrderId from the Memo
-- within Owner Data: anything before it is the ClientOrderId, anything after it the Memo. # Pound
-- sign

box_boxoptions_solaorderentry_sail_v2_25.pound_sign = {}

-- Size: Pound Sign
box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size = 1

-- Display: Pound Sign
box_boxoptions_solaorderentry_sail_v2_25.pound_sign.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Pound Sign: No Value"
  end

  return "Pound Sign: "..value
end

-- Dissect: Pound Sign
box_boxoptions_solaorderentry_sail_v2_25.pound_sign.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pound Sign: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.pound_sign, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Preceding User Sequence ID Received: Identifies all the incoming business messages for one
-- connection. Must be sequential and start at 1 at the beginning of the day. Used by SOLA® to track
-- gaps in message sequence. When the maximum User Sequence ID of 99999999 is reached, the
-- Participant is required to reset back to 0 (zero), and then increment by 1 for each new business
-- message sent to the Exchange. The same reset is required when the Participant reaches the next
-- maximum User Sequence ID of 99999999 and so on.

box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received = {}

-- Size: Preceding User Sequence ID Received
box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.size = 8

-- Display: Preceding User Sequence ID Received
box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.display = function(value)
  return "Preceding User Sequence ID Received: "..value
end

-- Dissect: Preceding User Sequence ID Received
box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.preceding_user_sequence_id_received, range, value, "Preceding User Sequence ID Received: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.preceding_user_sequence_id_received, range, value, "Preceding User Sequence ID Received: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Preceding User Sequence ID Received is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.preceding_user_sequence_id_received, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Price: Price with format indicator and price mantissa Format indicator (1): If the
-- format indicator is Alpha, it means that the price is negative (A means negative value with no
-- decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If
-- the format indicator is Numeric, it means that the price is positive (0 means positive value with
-- no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals,
-- etc.). If the format indicator is set to spaces, it means that the price is not significant.
-- Price mantissa (9): Represents the price value including the number of decimals defined in the
-- format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38
-- Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price
-- mantissa = 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.previous_price = {}

-- Size: Previous Price
box_boxoptions_solaorderentry_sail_v2_25.previous_price.size = 10

-- Parse: Previous Price
box_boxoptions_solaorderentry_sail_v2_25.previous_price.parse = TvbRange.string

-- Display: Previous Price
box_boxoptions_solaorderentry_sail_v2_25.previous_price.display = function(value)
  return "Previous Price: "..value
end

-- Dissect: Previous Price
box_boxoptions_solaorderentry_sail_v2_25.previous_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.previous_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.previous_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.previous_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.previous_quantity = {}

-- Size: Previous Quantity
box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.size = 8

-- Display: Previous Quantity
box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.display = function(value)
  return "Previous Quantity: "..value
end

-- Dissect: Previous Quantity
box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_quantity, range, value, "Previous Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_quantity, range, value, "Previous Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Previous Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.previous_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price with format indicator and price mantissa Format indicator (1): If the format
-- indicator is Alpha, it means that the price is negative (A means negative value with no decimal,
-- B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the
-- format indicator is Numeric, it means that the price is positive (0 means positive value with no
-- decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.).
-- If the format indicator is set to spaces, it means that the price is not significant. Price
-- mantissa (9): Represents the price value including the number of decimals defined in the format
-- indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format
-- indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa =
-- 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.price = {}

-- Size: Price
box_boxoptions_solaorderentry_sail_v2_25.price.size = 10

-- Parse: Price
box_boxoptions_solaorderentry_sail_v2_25.price.parse = TvbRange.string

-- Display: Price
box_boxoptions_solaorderentry_sail_v2_25.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
box_boxoptions_solaorderentry_sail_v2_25.price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: For regular order: L: Limit (price set in message) O: At Opening price W: At any
-- price (Market Order)

box_boxoptions_solaorderentry_sail_v2_25.price_type = {}

-- Size: Price Type
box_boxoptions_solaorderentry_sail_v2_25.price_type.size = 1

-- Parse: Price Type
box_boxoptions_solaorderentry_sail_v2_25.price_type.parse = TvbRange.string

-- Display: Price Type
box_boxoptions_solaorderentry_sail_v2_25.price_type.labels = {
  ["L"] = "Price Type: Limit Price Set In Message (L)",
  ["O"] = "Price Type: At Opening Price (O)",
  ["W"] = "Price Type: At Any Price Market Order (W)",
}

box_boxoptions_solaorderentry_sail_v2_25.price_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.price_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.price_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protection Type Advanced Normal: Type of protection requested by the Market Maker A: Advanced
-- Protection C: Functionally equivalent to N N: Standard Protection Note: If no Market Maker
-- Protection Subscription message is sent, BOX will assume the Participant requested standard
-- protection (N). BOX will reset the selected protection to standard every morning before the
-- pre-opening phase. A new Market Maker Protection Subscription message will be required to
-- activate advanced protection.

box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal = {}

-- Size: Protection Type Advanced Normal
box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.size = 1

-- Parse: Protection Type Advanced Normal
box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.parse = TvbRange.string

-- Display: Protection Type Advanced Normal
box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.labels = {
  ["A"] = "Protection Type Advanced Normal: Advanced Protection (A)",
  ["C"] = "Protection Type Advanced Normal: Functionally Equivalent To N (C)",
  ["N"] = "Protection Type Advanced Normal: Standard Protection (N)",
}

box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.labels[value] or "Protection Type Advanced Normal: Unknown("..value..")"
end

-- Dissect: Protection Type Advanced Normal
box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.protection_type_advanced_normal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: Protocol ID: Versions A0, A1, A2, and A5 are no longer supported. A6 (includes
-- Complex Order), A7, A8, B1, B3

box_boxoptions_solaorderentry_sail_v2_25.protocol_version = {}

-- Size: Protocol Version
box_boxoptions_solaorderentry_sail_v2_25.protocol_version.size = 2

-- Parse: Protocol Version
box_boxoptions_solaorderentry_sail_v2_25.protocol_version.parse = TvbRange.string

-- Display: Protocol Version
box_boxoptions_solaorderentry_sail_v2_25.protocol_version.labels = {
  ["ID"] = "Protocol Version: Versions A 0 A 1 A 2 And A 5 Are No Longer Supported A 6 Includes Complex Order A 7 A 8 B 1 B 3 (ID)",
}

box_boxoptions_solaorderentry_sail_v2_25.protocol_version.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.protocol_version.labels[value] or "Protocol Version: Unknown("..value..")"
end

-- Dissect: Protocol Version
box_boxoptions_solaorderentry_sail_v2_25.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.protocol_version.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.protocol_version.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.protocol_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Qualified Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity = {}

-- Size: Qualified Quantity
box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.size = 8

-- Display: Qualified Quantity
box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.display = function(value)
  return "Qualified Quantity: "..value
end

-- Dissect: Qualified Quantity
box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.qualified_quantity, range, value, "Qualified Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.qualified_quantity, range, value, "Qualified Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Qualified Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.qualified_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.quantity = {}

-- Size: Quantity
box_boxoptions_solaorderentry_sail_v2_25.quantity.size = 8

-- Display: Quantity
box_boxoptions_solaorderentry_sail_v2_25.quantity.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Quantity: No Value"
  end

  return "Quantity: "..value
end

-- Dissect: Quantity
box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity, range, value, "Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity, range, value, "Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 1: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.quantity_1 = {}

-- Size: Quantity 1
box_boxoptions_solaorderentry_sail_v2_25.quantity_1.size = 8

-- Display: Quantity 1
box_boxoptions_solaorderentry_sail_v2_25.quantity_1.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Quantity 1: No Value"
  end

  return "Quantity 1: "..value
end

-- Dissect: Quantity 1
box_boxoptions_solaorderentry_sail_v2_25.quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quantity_1.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_1, range, value, "Quantity 1: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_1, range, value, "Quantity 1: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Quantity 1 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Sign: For a quote or an order update, it identifies how to handle the quantity: "+": Add
-- the incoming quantity to the booked quantity "-": Subtract the incoming quantity from the booked
-- quantity "=": Replace the booked quantity with the incoming quantity Participants are able to
-- modify the quantity of an order by specifying the quantity variation from the original value (+,
-- - signs) instead of being limited to specifying only the remaining quantity.

box_boxoptions_solaorderentry_sail_v2_25.quantity_sign = {}

-- Size: Quantity Sign
box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.size = 1

-- Parse: Quantity Sign
box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.parse = TvbRange.string

-- Display: Quantity Sign
box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.display = function(value)
  return "Quantity Sign: "..value
end

-- Dissect: Quantity Sign
box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_sign, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Term: B: Surrender Quantity for Solicitation, Facilitation and Floor Trade J: Indicates
-- that the Auction type as MIP Space: None The above value indicates that the InitO is willing to
-- surrender a portion of the total number of contracts

box_boxoptions_solaorderentry_sail_v2_25.quantity_term = {}

-- Size: Quantity Term
box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size = 1

-- Display: Quantity Term
box_boxoptions_solaorderentry_sail_v2_25.quantity_term.display = function(value)
  if value == "B" then
    return "Quantity Term: Surrender Quantity For Solicitation Facilitation And Floor Trade (B)"
  end
  if value == "J" then
    return "Quantity Term: Indicates That The Auction Type As Mip (J)"
  end
  if value == " " then
    return "Quantity Term: None The Above Value Indicates That The Init O Is Willing To Surrender A Portion Of The Total Number Of Contracts (<whitespace>)"
  end

  return "Quantity Term: Unknown("..value..")"
end

-- Dissect: Quantity Term
box_boxoptions_solaorderentry_sail_v2_25.quantity_term.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 and range:raw() ~= "\32" then
    display = "Quantity Term: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_term, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Traded: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.quantity_traded = {}

-- Size: Quantity Traded
box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size = 8

-- Display: Quantity Traded
box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Quantity Traded: No Value"
  end

  return "Quantity Traded: "..value
end

-- Dissect: Quantity Traded
box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_traded, range, value, "Quantity Traded: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_traded, range, value, "Quantity Traded: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Quantity Traded is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quantity_traded, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Cancel Reason: Identifies the type of quote cancellation A: Cancelled by the Trader D: MMP
-- – Percent Of Quote has been reached E: Maximum Triggers Protection Limit Exceeded G: Cancelled By
-- Supervisor I: Eliminated on Disconnect L: Traded Activity Protection Limit Exceeded M: Cancelled
-- by the BOX Market Operations Center (MOC) O: Eliminated Due To Drill Through Protection P: MMP -
-- Max number of trades has been reached Q: Quotes Cancelled R: MMP - Max value has been reached S:
-- Cancelled by the System T: MMP - Max Volume has been reached N: MMP - Max Delta Volume has been
-- reached V: MMP - Max Delta Value has been reached W: Cancel Pending

box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason = {}

-- Size: Quote Cancel Reason
box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.size = 1

-- Parse: Quote Cancel Reason
box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.parse = TvbRange.string

-- Display: Quote Cancel Reason
box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.labels = {
  ["A"] = "Quote Cancel Reason: Cancelled By The Trader (A)",
  ["D"] = "Quote Cancel Reason: Mmp Percent Of Quote Has Been Reached (D)",
  ["E"] = "Quote Cancel Reason: Maximum Triggers Protection Limit Exceeded (E)",
  ["G"] = "Quote Cancel Reason: Cancelled By Supervisor (G)",
  ["I"] = "Quote Cancel Reason: Eliminated On Disconnect (I)",
  ["L"] = "Quote Cancel Reason: Traded Activity Protection Limit Exceeded (L)",
  ["M"] = "Quote Cancel Reason: Cancelled By The Box Market Operations Center Moc (M)",
  ["O"] = "Quote Cancel Reason: Eliminated Due To Drill Through Protection (O)",
  ["P"] = "Quote Cancel Reason: Mmp Max Number Of Trades Has Been Reached (P)",
  ["Q"] = "Quote Cancel Reason: Quotes Cancelled (Q)",
  ["R"] = "Quote Cancel Reason: Mmp Max Value Has Been Reached (R)",
  ["S"] = "Quote Cancel Reason: Cancelled By The System (S)",
  ["T"] = "Quote Cancel Reason: Mmp Max Volume Has Been Reached (T)",
  ["N"] = "Quote Cancel Reason: Mmp Max Delta Volume Has Been Reached (N)",
  ["V"] = "Quote Cancel Reason: Mmp Max Delta Value Has Been Reached (V)",
  ["W"] = "Quote Cancel Reason: Cancel Pending (W)",
}

box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.labels[value] or "Quote Cancel Reason: Unknown("..value..")"
end

-- Dissect: Quote Cancel Reason
box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote ID: If entered by Participant Quote ID is validated against the Quote ID received in the KD
-- “Sail Bulk Quote Acknowledgment message”, On failed validation the system returns an ER “Sail
-- Error Notice” message with the expected Quote ID. An empty Quote ID is accepted and not validated
-- by the system. An empty Quote ID is defined as follows: All ‘ ‘ (blank) spaces 00000000 On all
-- outbound messages with Quote ID, the Quote ID corresponds to the Quote ID referenced in the KD
-- message.

box_boxoptions_solaorderentry_sail_v2_25.quote_id = {}

-- Size: Quote ID
box_boxoptions_solaorderentry_sail_v2_25.quote_id.size = 8

-- Parse: Quote ID
box_boxoptions_solaorderentry_sail_v2_25.quote_id.parse = TvbRange.string

-- Display: Quote ID
box_boxoptions_solaorderentry_sail_v2_25.quote_id.display = function(value)
  return "Quote ID: "..value
end

-- Dissect: Quote ID
box_boxoptions_solaorderentry_sail_v2_25.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quote_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.quote_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Number: Stated inline as Numeric (3)

box_boxoptions_solaorderentry_sail_v2_25.quote_number = {}

-- Size: Quote Number
box_boxoptions_solaorderentry_sail_v2_25.quote_number.size = 3

-- Display: Quote Number
box_boxoptions_solaorderentry_sail_v2_25.quote_number.display = function(value)
  return "Quote Number: "..value
end

-- Dissect: Quote Number
box_boxoptions_solaorderentry_sail_v2_25.quote_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quote_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_number, range, value, "Quote Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_number, range, value, "Quote Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Quote Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quote_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Price: Price with format indicator and price mantissa Format indicator (1): If the format
-- indicator is Alpha, it means that the price is negative (A means negative value with no decimal,
-- B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the
-- format indicator is Numeric, it means that the price is positive (0 means positive value with no
-- decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.).
-- If the format indicator is set to spaces, it means that the price is not significant. Price
-- mantissa (9): Represents the price value including the number of decimals defined in the format
-- indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format
-- indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa =
-- 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.quote_price = {}

-- Size: Quote Price
box_boxoptions_solaorderentry_sail_v2_25.quote_price.size = 10

-- Parse: Quote Price
box_boxoptions_solaorderentry_sail_v2_25.quote_price.parse = TvbRange.string

-- Display: Quote Price
box_boxoptions_solaorderentry_sail_v2_25.quote_price.display = function(value)
  return "Quote Price: "..value
end

-- Dissect: Quote Price
box_boxoptions_solaorderentry_sail_v2_25.quote_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quote_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.quote_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Quantity: Number of contracts or shares

box_boxoptions_solaorderentry_sail_v2_25.quote_quantity = {}

-- Size: Quote Quantity
box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.size = 8

-- Display: Quote Quantity
box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Quote Quantity: No Value"
  end

  return "Quote Quantity: "..value
end

-- Dissect: Quote Quantity
box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_quantity, range, value, "Quote Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_quantity, range, value, "Quote Quantity: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Quote Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Received Message Type: Received Message type in Error

box_boxoptions_solaorderentry_sail_v2_25.received_message_type = {}

-- Size: Received Message Type
box_boxoptions_solaorderentry_sail_v2_25.received_message_type.size = 2

-- Parse: Received Message Type
box_boxoptions_solaorderentry_sail_v2_25.received_message_type.parse = TvbRange.string

-- Display: Received Message Type
box_boxoptions_solaorderentry_sail_v2_25.received_message_type.display = function(value)
  return "Received Message Type: "..value
end

-- Dissect: Received Message Type
box_boxoptions_solaorderentry_sail_v2_25.received_message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.received_message_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.received_message_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.received_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Received User Sequence Id: Identifies all the incoming business messages for one connection. Must
-- be sequential and start at 1 at the beginning of the day. Used by SOLA® to track gaps in message
-- sequence. When the maximum User Sequence ID of 99999999 is reached, the Participant is required
-- to reset back to 0 (zero), and then increment by 1 for each new business message sent to the
-- Exchange. The same reset is required when the Participant reaches the next maximum User Sequence
-- ID of 99999999 and so on.

box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id = {}

-- Size: Received User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.size = 8

-- Display: Received User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.display = function(value)
  return "Received User Sequence Id: "..value
end

-- Dissect: Received User Sequence Id
box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_user_sequence_id, range, value, "Received User Sequence Id: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_user_sequence_id, range, value, "Received User Sequence Id: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Received User Sequence Id is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.received_user_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Id: Identifies an order. Associated with Group ID and Instrument ID; it is the Order
-- Key identifier

box_boxoptions_solaorderentry_sail_v2_25.reference_id = {}

-- Size: Reference Id
box_boxoptions_solaorderentry_sail_v2_25.reference_id.size = 8

-- Parse: Reference Id
box_boxoptions_solaorderentry_sail_v2_25.reference_id.parse = TvbRange.string

-- Display: Reference Id
box_boxoptions_solaorderentry_sail_v2_25.reference_id.display = function(value)
  return "Reference Id: "..value
end

-- Dissect: Reference Id
box_boxoptions_solaorderentry_sail_v2_25.reference_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reference_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reference_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.reference_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reference_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Id Quote: If entered by Participant Quote ID is validated against the Quote ID received
-- in the KD “Sail Bulk Quote Acknowledgment message”, On failed validation the system returns an ER
-- “Sail Error Notice” message with the expected Quote ID. An empty Quote ID is accepted and not
-- validated by the system. An empty Quote ID is defined as follows: All ‘ ‘ (blank) spaces 00000000
-- On all outbound messages with Quote ID, the Quote ID corresponds to the Quote ID referenced in
-- the KD message.

box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote = {}

-- Size: Reference Id Quote
box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.size = 8

-- Parse: Reference Id Quote
box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.parse = TvbRange.string

-- Display: Reference Id Quote
box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.display = function(value)
  return "Reference Id Quote: "..value
end

-- Dissect: Reference Id Quote
box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reference_id_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Referenced Order Id: Identifies an order. Associated with Group ID and Instrument ID; it is the
-- Order Key identifier

box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id = {}

-- Size: Referenced Order Id
box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.size = 8

-- Parse: Referenced Order Id
box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.parse = TvbRange.string

-- Display: Referenced Order Id
box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.display = function(value)
  return "Referenced Order Id: "..value
end

-- Dissect: Referenced Order Id
box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.referenced_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rejection Code: 0001: Executing Participant Discretion 0002: Auction Order failed

box_boxoptions_solaorderentry_sail_v2_25.rejection_code = {}

-- Size: Rejection Code
box_boxoptions_solaorderentry_sail_v2_25.rejection_code.size = 4

-- Display: Rejection Code
box_boxoptions_solaorderentry_sail_v2_25.rejection_code.labels = {
  [0001] = "Rejection Code: Executing Participant Discretion (0001)",
  [0002] = "Rejection Code: Auction Order Failed (0002)",
}

box_boxoptions_solaorderentry_sail_v2_25.rejection_code.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.rejection_code.labels[value] or "Rejection Code: Unknown("..value..")"
end

-- Dissect: Rejection Code
box_boxoptions_solaorderentry_sail_v2_25.rejection_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.rejection_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.rejection_code, range, value, "Rejection Code: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.rejection_code, range, value, "Rejection Code: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Rejection Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.rejection_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.rejection_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Stated inline as String (1)

box_boxoptions_solaorderentry_sail_v2_25.reserved_1 = {}

-- Size: Reserved 1
box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size = 1

-- Parse: Reserved 1
box_boxoptions_solaorderentry_sail_v2_25.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
box_boxoptions_solaorderentry_sail_v2_25.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 10: Stated inline as String (10)

box_boxoptions_solaorderentry_sail_v2_25.reserved_10 = {}

-- Size: Reserved 10
box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size = 10

-- Parse: Reserved 10
box_boxoptions_solaorderentry_sail_v2_25.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
box_boxoptions_solaorderentry_sail_v2_25.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
box_boxoptions_solaorderentry_sail_v2_25.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_10.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 17: Stated inline as String (17)

box_boxoptions_solaorderentry_sail_v2_25.reserved_17 = {}

-- Size: Reserved 17
box_boxoptions_solaorderentry_sail_v2_25.reserved_17.size = 17

-- Parse: Reserved 17
box_boxoptions_solaorderentry_sail_v2_25.reserved_17.parse = TvbRange.bytes

-- Display: Reserved 17
box_boxoptions_solaorderentry_sail_v2_25.reserved_17.display = function(value)
  return "Reserved 17: "..value
end

-- Dissect: Reserved 17
box_boxoptions_solaorderentry_sail_v2_25.reserved_17.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_17.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_17.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_17.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_17, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Stated inline as String (2)

box_boxoptions_solaorderentry_sail_v2_25.reserved_2 = {}

-- Size: Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size = 2

-- Parse: Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_2.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Stated inline as String (4)

box_boxoptions_solaorderentry_sail_v2_25.reserved_4 = {}

-- Size: Reserved 4
box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size = 4

-- Parse: Reserved 4
box_boxoptions_solaorderentry_sail_v2_25.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
box_boxoptions_solaorderentry_sail_v2_25.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 6: Stated inline as Numeric (6)

box_boxoptions_solaorderentry_sail_v2_25.reserved_6 = {}

-- Size: Reserved 6
box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size = 6

-- Parse: Reserved 6
box_boxoptions_solaorderentry_sail_v2_25.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
box_boxoptions_solaorderentry_sail_v2_25.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
box_boxoptions_solaorderentry_sail_v2_25.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_6.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Stated inline as String (8)

box_boxoptions_solaorderentry_sail_v2_25.reserved_8 = {}

-- Size: Reserved 8
box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size = 8

-- Parse: Reserved 8
box_boxoptions_solaorderentry_sail_v2_25.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
box_boxoptions_solaorderentry_sail_v2_25.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
box_boxoptions_solaorderentry_sail_v2_25.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.reserved_8.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Team Lock Out: L: Locked U: Unlocked The guide states no width for this type. One character
-- is inferred from the values it states, each of which is one character wide.

box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out = {}

-- Size: Risk Team Lock Out
box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.size = 1

-- Parse: Risk Team Lock Out
box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.parse = TvbRange.string

-- Display: Risk Team Lock Out
box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.labels = {
  ["L"] = "Risk Team Lock Out: Locked (L)",
  ["U"] = "Risk Team Lock Out: Unlocked The Guide States No Width For This Type One Character Is Inferred From The Values It States Each Of Which Is One Character Wide (U)",
}

box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.labels[value] or "Risk Team Lock Out: Unknown("..value..")"
end

-- Dissect: Risk Team Lock Out
box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.risk_team_lock_out, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 2: Stated inline as String (2)

box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2 = {}

-- Size: Second Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size = 2

-- Parse: Second Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.parse = TvbRange.bytes

-- Display: Second Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.display = function(value)
  return "Second Reserved 2: "..value
end

-- Dissect: Second Reserved 2
box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.parse(range):tohex(false, " ")
  local display = box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.second_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Selling Additional Client Memo: Free format text string can be used to transmit additional
-- information for processing. Left justified, right blank filled Format rules: None of the
-- following ascii characters: ‘%’ (percent sign), ‘,’ (comma), ‘;’ (semi-colon), ‘#’ (pound sign),
-- ‘ “ ’ (double-quote) and ‘|’ (pipe) ASCII characters in the decimal code ranges between 0 and 31
-- and 127 and up are not permitted.

box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo = {}

-- Size: Selling Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.size = 16

-- Display: Selling Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Selling Additional Client Memo: No Value"
  end

  return "Selling Additional Client Memo: "..value
end

-- Dissect: Selling Additional Client Memo
box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Selling Additional Client Memo: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_additional_client_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Selling Post Trading Instruction: String of characters This field is used for 4 reasons: Specify
-- a CMTA Specify a Give-Up Firm Specify a SubAccount at OCC. The SubAccount represents the Market
-- Maker ID (MMID) at OCC. Specify the Open Close of a Complex Order The information can be
-- specified as follows: To specify a CMTA, enclose the CMTA Firm ID (up to 4 digits) between 2 'C'
-- To specify a Give-Up Firm, enclose the Give-Up Firm ID (up to 4 digits) between 2 'G' To specify
-- a SubAccount (ClearingAccount at OCC), enclose the SubAccount between 2 ‘#’ (pound sign).
-- SubAccount is defined as a string up to 3 AlphaNumeric as is currently supported by OCC). Any
-- preceeding space is allowed, but any trailing space is ignored. o #ABC# means ‘ABC’ will be sent
-- to OCC (Sent as is) o # AB# means ‘ AB’ will be sent to OCC (Preceding space conserved) o #AB #
-- means ‘AB’ will be sent to OCC (Trailing space removed) o #ABCD# means ‘ABC’ (truncated to 3)
-- will be sent to OCC To specify the OpenClose of a Complex Order, enclose the Open (O) or Close
-- (C) position of each leg between 2 'P' - up to 16 legs Open/Close are supported. For example:
-- "C950CG980G#ABC#POOCCOCOCCCP" is interpreted as follows: The CMTA is 950 The Give-Up is 980 The
-- SubAccount is ABC The Open/Close of the 10 legs of the strategy is as follows: . Leg 1: Open .
-- Leg 2: Open . Leg 3: Close . Leg 4: Close . Leg 5: Open . Leg 6: Close . Leg 7: Open . Leg 8:
-- Close . Leg 9: Close . Leg 10: Close

box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction = {}

-- Size: Selling Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.size = 50

-- Display: Selling Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Selling Post Trading Instruction: No Value"
  end

  return "Selling Post Trading Instruction: "..value
end

-- Dissect: Selling Post Trading Instruction
box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Selling Post Trading Instruction: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_post_trading_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Identifies current session ID If set to blank spaces, this means the Participant
-- wants to connect to the current session ID.

box_boxoptions_solaorderentry_sail_v2_25.session_id = {}

-- Size: Session Id
box_boxoptions_solaorderentry_sail_v2_25.session_id.size = 4

-- Parse: Session Id
box_boxoptions_solaorderentry_sail_v2_25.session_id.parse = TvbRange.string

-- Display: Session Id
box_boxoptions_solaorderentry_sail_v2_25.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
box_boxoptions_solaorderentry_sail_v2_25.session_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.session_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.session_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Special Price Term: PIP Solicitation Facilitation B: Solicitation Auction C: Facilitation Auction
-- G: Regular PIP X: Customer Cross Order or Qualified Contingent Cross Order Note: These values
-- specify the type of Auction to be started. Order Entry ’ ’: (Blank), No Special Price Term O:
-- Directed Order P: Preferenced Order R: Floor Trade A: Indication of Interest

box_boxoptions_solaorderentry_sail_v2_25.special_price_term = {}

-- Size: Special Price Term
box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size = 1

-- Parse: Special Price Term
box_boxoptions_solaorderentry_sail_v2_25.special_price_term.parse = TvbRange.string

-- Display: Special Price Term
box_boxoptions_solaorderentry_sail_v2_25.special_price_term.labels = {
  ["B"] = "Special Price Term: Solicitation Auction (B)",
  ["C"] = "Special Price Term: Facilitation Auction (C)",
  ["G"] = "Special Price Term: Regular Pip (G)",
  ["X"] = "Special Price Term: Customer Cross Order Or Qualified Contingent Cross Order (X)",
  ["O"] = "Special Price Term: Directed Order (O)",
  ["P"] = "Special Price Term: Preferenced Order (P)",
  ["R"] = "Special Price Term: Floor Trade (R)",
  ["A"] = "Special Price Term: Indication Of Interest (A)",
}

box_boxoptions_solaorderentry_sail_v2_25.special_price_term.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.special_price_term.labels[value] or "Special Price Term: Unknown("..value..")"
end

-- Dissect: Special Price Term
box_boxoptions_solaorderentry_sail_v2_25.special_price_term.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.special_price_term, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Special Trade Indicator: Defines the type of trade A: As-Of-Trade B: Block Trade L: Late Trade O:
-- Hidden Trade S: Size Adjustment Trade R: Floor Trade D: Customer Cross Order or Qualified
-- Contingent Cross Order Applies to Solicitation, Facilitation and Floor Trade only: g: Contingent
-- Trade (trade was not controlled against the NBBO)

box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator = {}

-- Size: Special Trade Indicator
box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size = 1

-- Display: Special Trade Indicator
box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.labels = {
  ["A"] = "Special Trade Indicator: As Of Trade (A)",
  ["B"] = "Special Trade Indicator: Block Trade (B)",
  ["L"] = "Special Trade Indicator: Late Trade (L)",
  ["O"] = "Special Trade Indicator: Hidden Trade (O)",
  ["S"] = "Special Trade Indicator: Size Adjustment Trade (S)",
  ["R"] = "Special Trade Indicator: Floor Trade (R)",
  ["D"] = "Special Trade Indicator: Customer Cross Order Or Qualified Contingent Cross Order Applies To Solicitation Facilitation And Floor Trade Only (D)",
  ["g"] = "Special Trade Indicator: Contingent Trade Trade Was Not Controlled Against The Nbbo (g)",
}

box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.labels[value] or "Special Trade Indicator: Unknown("..value..")"
end

-- Dissect: Special Trade Indicator
box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Special Trade Indicator: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.special_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Of Message In Error: Stated inline as String (100)

box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error = {}

-- Size: Start Of Message In Error
box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.size = 100

-- Display: Start Of Message In Error
box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.display = function(value)
  return "Start Of Message In Error: "..value
end

-- Dissect: Start Of Message In Error
box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.start_of_message_in_error, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Provides the Participant with the outcome reserved for the order that is the subject of
-- the entry, modification, or cancellation. " ": Order put in the Order Book (having possibly been
-- partially executed) A: Order cancelled by the trader or at the end of the exposition phase B:
-- Order has been eliminated by the trading system due to invalid out of limits price D: The order
-- is a 'Directed/Routed Order' and has been received by ExecutingParticipant E: The order has been
-- eliminated by the trading system G: Cancelled By Supervisor I: Session Order has been cancelled
-- when the Participant closes or loses his connection to the SOLA trading system J: Eliminated Due
-- To Maximum Nb Triggers Limit Exceeded K: Eliminated Due To Trade Activity Limit Exceeded L: Order
-- has been sent to the away exchange M: Cancelled by the BOX Market Operations Center (MOC) O:
-- Eliminated Due To Drill Through Protection P: Order is being exposed R: Order is eliminated due
-- to trading restriction T: Eliminated Due To Trade Limit Exceeded W: Cancel Pending X: Order
-- executed in full (or partially and the remaining part could not be put in the Order Book) (Fill &
-- Kill) The guide states no width for this type. One character is inferred from the values it
-- states, each of which is one character wide.

box_boxoptions_solaorderentry_sail_v2_25.status = {}

-- Size: Status
box_boxoptions_solaorderentry_sail_v2_25.status.size = 1

-- Parse: Status
box_boxoptions_solaorderentry_sail_v2_25.status.parse = TvbRange.string

-- Display: Status
box_boxoptions_solaorderentry_sail_v2_25.status.labels = {
  ["A"] = "Status: Order Cancelled By The Trader Or At The End Of The Exposition Phase (A)",
  ["B"] = "Status: Order Has Been Eliminated By The Trading System Due To Invalid Out Of Limits Price (B)",
  ["D"] = "Status: The Order Is A Directed Routed Order And Has Been Received By Executing Participant (D)",
  ["E"] = "Status: The Order Has Been Eliminated By The Trading System (E)",
  ["G"] = "Status: Cancelled By Supervisor (G)",
  ["I"] = "Status: Session Order Has Been Cancelled When The Participant Closes Or Loses His Connection To The Sola Trading System (I)",
  ["J"] = "Status: Eliminated Due To Maximum Nb Triggers Limit Exceeded (J)",
  ["K"] = "Status: Eliminated Due To Trade Activity Limit Exceeded (K)",
  ["L"] = "Status: Order Has Been Sent To The Away Exchange (L)",
  ["M"] = "Status: Cancelled By The Box Market Operations Center Moc (M)",
  ["O"] = "Status: Eliminated Due To Drill Through Protection (O)",
  ["P"] = "Status: Order Is Being Exposed (P)",
  ["R"] = "Status: Order Is Eliminated Due To Trading Restriction (R)",
  ["T"] = "Status: Eliminated Due To Trade Limit Exceeded (T)",
  ["W"] = "Status: Cancel Pending (W)",
  ["X"] = "Status: Order Executed In Full Or Partially And The Remaining Part Could Not Be Put In The Order Book Fill Kill The Guide States No Width For This Type One Character Is Inferred From The Values It States Each Of Which Is One Character Wide (X)",
}

box_boxoptions_solaorderentry_sail_v2_25.status.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
box_boxoptions_solaorderentry_sail_v2_25.status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.status.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Group: Group Identification within the system. A Group is composed of instruments and is
-- usually associated with a specific underlying.

box_boxoptions_solaorderentry_sail_v2_25.strategy_group = {}

-- Size: Strategy Group
box_boxoptions_solaorderentry_sail_v2_25.strategy_group.size = 2

-- Parse: Strategy Group
box_boxoptions_solaorderentry_sail_v2_25.strategy_group.parse = TvbRange.string

-- Display: Strategy Group
box_boxoptions_solaorderentry_sail_v2_25.strategy_group.display = function(value)
  return "Strategy Group: "..value
end

-- Dissect: Strategy Group
box_boxoptions_solaorderentry_sail_v2_25.strategy_group.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Instrument Id: Instrument identification within a Group

box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id = {}

-- Size: Strategy Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.size = 4

-- Parse: Strategy Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.parse = TvbRange.string

-- Display: Strategy Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.display = function(value)
  return "Strategy Instrument Id: "..value
end

-- Dissect: Strategy Instrument Id
box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Trade Number: Identifies the trade number for an instrument and one day

box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number = {}

-- Size: Strategy Trade Number
box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.size = 8

-- Display: Strategy Trade Number
box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Strategy Trade Number: No Value"
  end

  return "Strategy Trade Number: "..value
end

-- Dissect: Strategy Trade Number
box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_trade_number, range, value, "Strategy Trade Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_trade_number, range, value, "Strategy Trade Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Strategy Trade Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Verb Side: Identifies an order/quote side B: Buy S: Sell

box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side = {}

-- Size: Strategy Verb Side
box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.size = 1

-- Display: Strategy Verb Side
box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.labels = {
  ["B"] = "Strategy Verb Side: Buy (B)",
  ["S"] = "Strategy Verb Side: Sell (S)",
}

box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.labels[value] or "Strategy Verb Side: Unknown("..value..")"
end

-- Dissect: Strategy Verb Side
box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Strategy Verb Side: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.strategy_verb_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Sequence ID: Sequence number the trading system assigns

box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id = {}

-- Size: System Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.size = 6

-- Parse: System Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.parse = TvbRange.string

-- Display: System Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.display = function(value)
  return "System Sequence ID: "..value
end

-- Dissect: System Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.system_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.time = {}

-- Size: Time
box_boxoptions_solaorderentry_sail_v2_25.time.size = 6

-- Parse: Time
box_boxoptions_solaorderentry_sail_v2_25.time.parse = TvbRange.string

-- Display: Time
box_boxoptions_solaorderentry_sail_v2_25.time.display = function(value)
  if #value < 6 then
    return "Time: "..value
  end

  return "Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Time
box_boxoptions_solaorderentry_sail_v2_25.time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.time.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.time.display(value, buffer, offset, packet, parent)

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    display = "Time: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Hhmmss: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss = {}

-- Size: Time Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.size = 6

-- Parse: Time Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.parse = TvbRange.string

-- Display: Time Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.display = function(value)
  if #value < 6 then
    return "Time Hhmmss: "..value
  end

  return "Time Hhmmss: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Time Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.display(value, buffer, offset, packet, parent)

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    display = "Time Hhmmss: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_hhmmss, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Local: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.time_local = {}

-- Size: Time Local
box_boxoptions_solaorderentry_sail_v2_25.time_local.size = 6

-- Display: Time Local
box_boxoptions_solaorderentry_sail_v2_25.time_local.display = function(value)
  return "Time Local: "..value
end

-- Dissect: Time Local
box_boxoptions_solaorderentry_sail_v2_25.time_local.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.time_local.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_local, range, value, "Time Local: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_local, range, value, "Time Local: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Time Local is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.time_local.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_local, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Of The Trade Hhmmss: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss = {}

-- Size: Time Of The Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.size = 6

-- Parse: Time Of The Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.parse = TvbRange.string

-- Display: Time Of The Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.display = function(value)
  if #value < 6 then
    return "Time Of The Trade Hhmmss: "..value
  end

  return "Time Of The Trade Hhmmss: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Time Of The Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.display(value, buffer, offset, packet, parent)

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    display = "Time Of The Trade Hhmmss: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_of_the_trade_hhmmss, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Trade Hhmmss: HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss = {}

-- Size: Time Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.size = 6

-- Parse: Time Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.parse = TvbRange.string

-- Display: Time Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.display = function(value)
  if #value < 6 then
    return "Time Trade Hhmmss: "..value
  end

  return "Time Trade Hhmmss: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Time Trade Hhmmss
box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.display(value, buffer, offset, packet, parent)

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    display = "Time Trade Hhmmss: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.time_trade_hhmmss, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Leg Price: Price with format indicator and price mantissa Format indicator (1): If the
-- format indicator is Alpha, it means that the price is negative (A means negative value with no
-- decimal, B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If
-- the format indicator is Numeric, it means that the price is positive (0 means positive value with
-- no decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals,
-- etc.). If the format indicator is set to spaces, it means that the price is not significant.
-- Price mantissa (9): Represents the price value including the number of decimals defined in the
-- format indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38
-- Format indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price
-- mantissa = 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price = {}

-- Size: Trade Leg Price
box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.size = 10

-- Parse: Trade Leg Price
box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.parse = TvbRange.string

-- Display: Trade Leg Price
box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.display = function(value)
  return "Trade Leg Price: "..value
end

-- Dissect: Trade Leg Price
box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_leg_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Memo: Stated inline as String (50)

box_boxoptions_solaorderentry_sail_v2_25.trade_memo = {}

-- Size: Trade Memo
box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size = 50

-- Display: Trade Memo
box_boxoptions_solaorderentry_sail_v2_25.trade_memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Memo: No Value"
  end

  return "Trade Memo: "..value
end

-- Dissect: Trade Memo
box_boxoptions_solaorderentry_sail_v2_25.trade_memo.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trade Memo: No Value"
  end

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Number: Identifies the trade number for an instrument and one day

box_boxoptions_solaorderentry_sail_v2_25.trade_number = {}

-- Size: Trade Number
box_boxoptions_solaorderentry_sail_v2_25.trade_number.size = 8

-- Display: Trade Number
box_boxoptions_solaorderentry_sail_v2_25.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
box_boxoptions_solaorderentry_sail_v2_25.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trade_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_number, range, value, "Trade Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_number, range, value, "Trade Number: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "Trade Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price with format indicator and price mantissa Format indicator (1): If the format
-- indicator is Alpha, it means that the price is negative (A means negative value with no decimal,
-- B means negative value with 1 decimal, C means negative value with 2 decimals, etc.). If the
-- format indicator is Numeric, it means that the price is positive (0 means positive value with no
-- decimal, 1 means positive value with one decimal, 2 means positive value with 2 decimals, etc.).
-- If the format indicator is set to spaces, it means that the price is not significant. Price
-- mantissa (9): Represents the price value including the number of decimals defined in the format
-- indicator. Examples: Format indicator = 2; Price mantissa = 3509438; Price = 35094.38 Format
-- indicator = A; Price mantissa = 3567838; Price = -3567838 Format indicator = ; Price mantissa =
-- 3567838; Price = not significant

box_boxoptions_solaorderentry_sail_v2_25.trade_price = {}

-- Size: Trade Price
box_boxoptions_solaorderentry_sail_v2_25.trade_price.size = 10

-- Parse: Trade Price
box_boxoptions_solaorderentry_sail_v2_25.trade_price.parse = TvbRange.string

-- Display: Trade Price
box_boxoptions_solaorderentry_sail_v2_25.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
box_boxoptions_solaorderentry_sail_v2_25.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trade_price.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.trade_price.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Identifies the origin of the trade A: Traded during a Guaranteed Auction B:
-- Solicitation Auction C: Facilitation Auction F: Traded during Continuous Trading following FIFO
-- algorithm M: Trade entered by Market Operations O: Traded during Opening

box_boxoptions_solaorderentry_sail_v2_25.trade_type = {}

-- Size: Trade Type
box_boxoptions_solaorderentry_sail_v2_25.trade_type.size = 1

-- Parse: Trade Type
box_boxoptions_solaorderentry_sail_v2_25.trade_type.parse = TvbRange.string

-- Display: Trade Type
box_boxoptions_solaorderentry_sail_v2_25.trade_type.labels = {
  ["A"] = "Trade Type: Traded During A Guaranteed Auction (A)",
  ["B"] = "Trade Type: Solicitation Auction (B)",
  ["C"] = "Trade Type: Facilitation Auction (C)",
  ["F"] = "Trade Type: Traded During Continuous Trading Following Fifo Algorithm (F)",
  ["M"] = "Trade Type: Trade Entered By Market Operations (M)",
  ["O"] = "Trade Type: Traded During Opening (O)",
}

box_boxoptions_solaorderentry_sail_v2_25.trade_type.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
box_boxoptions_solaorderentry_sail_v2_25.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trade_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.trade_type.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Id: Identifies the trader 4 first characters: Firm Identifier 4 Last characters: Trader
-- Identifier

box_boxoptions_solaorderentry_sail_v2_25.trader_id = {}

-- Size: Trader Id
box_boxoptions_solaorderentry_sail_v2_25.trader_id.size = 8

-- Parse: Trader Id
box_boxoptions_solaorderentry_sail_v2_25.trader_id.parse = TvbRange.string

-- Display: Trader Id
box_boxoptions_solaorderentry_sail_v2_25.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trader_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.trader_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Lock Out: L: Locked U: Unlocked The guide states no width for this type. One character is
-- inferred from the values it states, each of which is one character wide.

box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out = {}

-- Size: Trader Lock Out
box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.size = 1

-- Parse: Trader Lock Out
box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.parse = TvbRange.string

-- Display: Trader Lock Out
box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.labels = {
  ["L"] = "Trader Lock Out: Locked (L)",
  ["U"] = "Trader Lock Out: Unlocked The Guide States No Width For This Type One Character Is Inferred From The Values It States Each Of Which Is One Character Wide (U)",
}

box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.labels[value] or "Trader Lock Out: Unknown("..value..")"
end

-- Dissect: Trader Lock Out
box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_lock_out, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Cancellation: Type of cancellation A: All L: Locked O: OrdersOnly Q: QuotesOnly

box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation = {}

-- Size: Type Of Cancellation
box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.size = 1

-- Parse: Type Of Cancellation
box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.parse = TvbRange.string

-- Display: Type Of Cancellation
box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.labels = {
  ["A"] = "Type Of Cancellation: All (A)",
  ["L"] = "Type Of Cancellation: Locked (L)",
  ["O"] = "Type Of Cancellation: Orders Only (O)",
  ["Q"] = "Type Of Cancellation: Quotes Only (Q)",
}

box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.labels[value] or "Type Of Cancellation: Unknown("..value..")"
end

-- Dissect: Type Of Cancellation
box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.type_of_cancellation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id: Identifies the User for a connection. The User ID must be referenced in the SOLA®
-- configuration database.

box_boxoptions_solaorderentry_sail_v2_25.user_id = {}

-- Size: User Id
box_boxoptions_solaorderentry_sail_v2_25.user_id.size = 8

-- Parse: User Id
box_boxoptions_solaorderentry_sail_v2_25.user_id.parse = TvbRange.string

-- Display: User Id
box_boxoptions_solaorderentry_sail_v2_25.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
box_boxoptions_solaorderentry_sail_v2_25.user_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.user_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.user_id.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Sequence ID: Sequence number the participant assigns, incremented by one for each new
-- business message and reset to zero after 99999999

box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id = {}

-- Size: User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.size = 8

-- Display: User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.display = function(value)
  return "User Sequence ID: "..value
end

-- Dissect: User Sequence ID
box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_sequence_id, range, value, "User Sequence ID: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_sequence_id, range, value, "User Sequence ID: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "User Sequence ID is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Time: Time of day the participant states, HHMMSS

box_boxoptions_solaorderentry_sail_v2_25.user_time = {}

-- Size: User Time
box_boxoptions_solaorderentry_sail_v2_25.user_time.size = 6

-- Display: User Time
box_boxoptions_solaorderentry_sail_v2_25.user_time.display = function(value)
  return "User Time: "..value
end

-- Dissect: User Time
box_boxoptions_solaorderentry_sail_v2_25.user_time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.user_time.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_time, range, value, "User Time: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_time, range, value, "User Time: Not Applicable")
    item:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.not_a_number, "User Time is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = box_boxoptions_solaorderentry_sail_v2_25.user_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Verb: Identifies an order/quote side B: Buy S: Sell

box_boxoptions_solaorderentry_sail_v2_25.verb = {}

-- Size: Verb
box_boxoptions_solaorderentry_sail_v2_25.verb.size = 1

-- Parse: Verb
box_boxoptions_solaorderentry_sail_v2_25.verb.parse = TvbRange.string

-- Display: Verb
box_boxoptions_solaorderentry_sail_v2_25.verb.labels = {
  ["B"] = "Verb: Buy (B)",
  ["S"] = "Verb: Sell (S)",
}

box_boxoptions_solaorderentry_sail_v2_25.verb.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.verb.labels[value] or "Verb: Unknown("..value..")"
end

-- Dissect: Verb
box_boxoptions_solaorderentry_sail_v2_25.verb.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.verb.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.verb.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.verb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.verb, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Verb Side: Identifies an order/quote side B: Buy S: Sell

box_boxoptions_solaorderentry_sail_v2_25.verb_side = {}

-- Size: Verb Side
box_boxoptions_solaorderentry_sail_v2_25.verb_side.size = 1

-- Parse: Verb Side
box_boxoptions_solaorderentry_sail_v2_25.verb_side.parse = TvbRange.string

-- Display: Verb Side
box_boxoptions_solaorderentry_sail_v2_25.verb_side.labels = {
  ["B"] = "Verb Side: Buy (B)",
  ["S"] = "Verb Side: Sell (S)",
}

box_boxoptions_solaorderentry_sail_v2_25.verb_side.display = function(value)
  return box_boxoptions_solaorderentry_sail_v2_25.verb_side.labels[value] or "Verb Side: Unknown("..value..")"
end

-- Dissect: Verb Side
box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_solaorderentry_sail_v2_25.verb_side.size
  local range = buffer(offset, length)
  local value = box_boxoptions_solaorderentry_sail_v2_25.verb_side.parse(range)
  local display = box_boxoptions_solaorderentry_sail_v2_25.verb_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.verb_side, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Box BoxOptions SolaOrderEntry Sail 2.25
-----------------------------------------------------------------------

-- ***********************************************************************
-- Owner Data: The guide states these fields once, as Owner Data, for every message that carries
-- them.

box_boxoptions_solaorderentry_sail_v2_25.owner_data = {}

-- Size: Owner Data
box_boxoptions_solaorderentry_sail_v2_25.owner_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.memo.size

-- Display: Owner Data
box_boxoptions_solaorderentry_sail_v2_25.owner_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Owner Data
box_boxoptions_solaorderentry_sail_v2_25.owner_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Pound Sign: Pound Sign
  index, pound_sign = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.dissect(buffer, index, packet, parent)

  -- Memo: Memo
  index, memo = box_boxoptions_solaorderentry_sail_v2_25.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Owner Data
box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.owner_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.owner_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.owner_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.owner_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clearing Data: The guide states these fields once, as Clearing Data, for every message that
-- carries them.

box_boxoptions_solaorderentry_sail_v2_25.clearing_data = {}

-- Size: Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.open_close.size + 
  box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size

-- Display: Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.clearing_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.clearing_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Instruction: Clearing Instruction
  index, clearing_instruction = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.dissect(buffer, index, packet, parent)

  -- Account Type: Account Type
  index, account_type = box_boxoptions_solaorderentry_sail_v2_25.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: Open/Close
  index, open_close = box_boxoptions_solaorderentry_sail_v2_25.open_close.dissect(buffer, index, packet, parent)

  -- Hedge Spec: Hedge/Spec
  index, hedge_spec = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.dissect(buffer, index, packet, parent)

  -- Clearing Operation Mode: Clearing Operation Mode
  index, clearing_operation_mode = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.dissect(buffer, index, packet, parent)

  -- Clearing Destination: Firm ID
  index, clearing_destination = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.clearing_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation Notice By System: Stated by the guide as having the same number of bytes and
-- format as KZ, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system = {}

-- Size: Order Cancellation Notice By System
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Cancellation Notice By System
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Notice By System
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Auction ID: Auction ID
  index, auction_id = box_boxoptions_solaorderentry_sail_v2_25.auction_id.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Cancellation Notice By System
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation_notice_by_system, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Execution Cancellation Notice: Stated by the guide as having the same number of bytes and
-- format as NL, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice = {}

-- Size: Leg Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Leg Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Reference Id: Order ID
  index, reference_id = box_boxoptions_solaorderentry_sail_v2_25.reference_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Traded: Quantity
  index, quantity_traded = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = box_boxoptions_solaorderentry_sail_v2_25.trade_price.dissect(buffer, index, packet, parent)

  -- Time Trade Hhmmss: Time
  index, time_trade_hhmmss = box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Special Trade Indicator: Special Trade Indicator
  index, special_trade_indicator = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Trade Type: Trade Type
  index, trade_type = box_boxoptions_solaorderentry_sail_v2_25.trade_type.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Number: Trade Number
  index, trade_number = box_boxoptions_solaorderentry_sail_v2_25.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Memo: String (50)
  index, trade_memo = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.dissect(buffer, index, packet, parent)

  -- Original Reference Id: Order ID
  index, original_reference_id = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.dissect(buffer, index, packet, parent)

  -- Id Code For The Counterpart Participant: Firm ID
  index, id_code_for_the_counterpart_participant = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.dissect(buffer, index, packet, parent)

  -- Liquidity Status: Liquidity Status
  index, liquidity_status = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.dissect(buffer, index, packet, parent)

  -- Strategy Group: Group ID
  index, strategy_group = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.dissect(buffer, index, packet, parent)

  -- Strategy Instrument Id: Instrument ID
  index, strategy_instrument_id = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.dissect(buffer, index, packet, parent)

  -- Strategy Verb Side: Verb
  index, strategy_verb_side = box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.dissect(buffer, index, packet, parent)

  -- Strategy Trade Number: Trade Number
  index, strategy_trade_number = box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.dissect(buffer, index, packet, parent)

  -- Leg Number: Leg Number
  index, leg_number = box_boxoptions_solaorderentry_sail_v2_25.leg_number.dissect(buffer, index, packet, parent)

  -- Counterpart Account Type: Account Type
  index, counterpart_account_type = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Leg Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_execution_cancellation_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Cancellation Notice: Stated by the guide as having the same number of bytes and format
-- as NT, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice = {}

-- Size: Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Reference Id: Order ID
  index, reference_id = box_boxoptions_solaorderentry_sail_v2_25.reference_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Traded: Quantity
  index, quantity_traded = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = box_boxoptions_solaorderentry_sail_v2_25.trade_price.dissect(buffer, index, packet, parent)

  -- Time Of The Trade Hhmmss: Time
  index, time_of_the_trade_hhmmss = box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Special Trade Indicator: Special Trade Indicator
  index, special_trade_indicator = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Trade Type: Trade Type
  index, trade_type = box_boxoptions_solaorderentry_sail_v2_25.trade_type.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Number: Trade Number
  index, trade_number = box_boxoptions_solaorderentry_sail_v2_25.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Memo: String (50)
  index, trade_memo = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.dissect(buffer, index, packet, parent)

  -- Original Reference Id: Order ID
  index, original_reference_id = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.dissect(buffer, index, packet, parent)

  -- Id Code For The Counterpart Participant: Firm ID
  index, id_code_for_the_counterpart_participant = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.dissect(buffer, index, packet, parent)

  -- Liquidity Status: Liquidity Status
  index, liquidity_status = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.dissect(buffer, index, packet, parent)

  -- Counterpart Account Type: Account Type
  index, counterpart_account_type = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Execution Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.execution_cancellation_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Notice

box_boxoptions_solaorderentry_sail_v2_25.quote_notice = {}

-- Size: Quote Notice
box_boxoptions_solaorderentry_sail_v2_25.quote_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.action.size + 
  box_boxoptions_solaorderentry_sail_v2_25.new_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.new_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.previous_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.size

-- Display: Quote Notice
box_boxoptions_solaorderentry_sail_v2_25.quote_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Notice
box_boxoptions_solaorderentry_sail_v2_25.quote_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Reference Id Quote: Quote ID
  index, reference_id_quote = box_boxoptions_solaorderentry_sail_v2_25.reference_id_quote.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Order Type: Order Type
  index, order_type = box_boxoptions_solaorderentry_sail_v2_25.order_type.dissect(buffer, index, packet, parent)

  -- Action: Action
  index, action = box_boxoptions_solaorderentry_sail_v2_25.action.dissect(buffer, index, packet, parent)

  -- New Quantity: Quantity
  index, new_quantity = box_boxoptions_solaorderentry_sail_v2_25.new_quantity.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = box_boxoptions_solaorderentry_sail_v2_25.new_price.dissect(buffer, index, packet, parent)

  -- Previous Quantity: Quantity
  index, previous_quantity = box_boxoptions_solaorderentry_sail_v2_25.previous_quantity.dissect(buffer, index, packet, parent)

  -- Previous Price: Price
  index, previous_price = box_boxoptions_solaorderentry_sail_v2_25.previous_price.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Original Reference Id Quote Or Order Id: Order ID
  index, original_reference_id_quote_or_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id_quote_or_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Notice
box_boxoptions_solaorderentry_sail_v2_25.quote_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quote_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.quote_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.quote_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.quote_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Notice

box_boxoptions_solaorderentry_sail_v2_25.execution_notice = {}

-- Size: Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Reference Id: Order ID
  index, reference_id = box_boxoptions_solaorderentry_sail_v2_25.reference_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Traded: Quantity
  index, quantity_traded = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = box_boxoptions_solaorderentry_sail_v2_25.trade_price.dissect(buffer, index, packet, parent)

  -- Time Of The Trade Hhmmss: Time
  index, time_of_the_trade_hhmmss = box_boxoptions_solaorderentry_sail_v2_25.time_of_the_trade_hhmmss.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Special Trade Indicator: Special Trade Indicator
  index, special_trade_indicator = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Trade Type: Trade Type
  index, trade_type = box_boxoptions_solaorderentry_sail_v2_25.trade_type.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Number: Trade Number
  index, trade_number = box_boxoptions_solaorderentry_sail_v2_25.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Memo: String (50)
  index, trade_memo = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.dissect(buffer, index, packet, parent)

  -- Original Reference Id: Order ID
  index, original_reference_id = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.dissect(buffer, index, packet, parent)

  -- Id Code For The Counterpart Participant: Firm ID
  index, id_code_for_the_counterpart_participant = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.dissect(buffer, index, packet, parent)

  -- Liquidity Status: Liquidity Status
  index, liquidity_status = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.dissect(buffer, index, packet, parent)

  -- Counterpart Account Type: Account Type
  index, counterpart_account_type = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.execution_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.execution_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.execution_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.execution_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.execution_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quality Market Maker Notification

box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification = {}

-- Size: Quality Market Maker Notification
box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.size

-- Display: Quality Market Maker Notification
box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quality Market Maker Notification
box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Verb: Verb
  index, verb = box_boxoptions_solaorderentry_sail_v2_25.verb.dissect(buffer, index, packet, parent)

  -- Auction Quantity: Quantity
  index, auction_quantity = box_boxoptions_solaorderentry_sail_v2_25.auction_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: Price
  index, auction_price = box_boxoptions_solaorderentry_sail_v2_25.auction_price.dissect(buffer, index, packet, parent)

  -- Quote Quantity: Quantity
  index, quote_quantity = box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.dissect(buffer, index, packet, parent)

  -- Quote Price: Price
  index, quote_price = box_boxoptions_solaorderentry_sail_v2_25.quote_price.dissect(buffer, index, packet, parent)

  -- Qualified Quantity: Quantity
  index, qualified_quantity = box_boxoptions_solaorderentry_sail_v2_25.qualified_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quality Market Maker Notification
box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.quality_market_maker_notification, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancellation Of All Quotes Notices

box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices = {}

-- Size: Cancellation Of All Quotes Notices
box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.size

-- Display: Cancellation Of All Quotes Notices
box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancellation Of All Quotes Notices
box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Quote Cancel Reason: Quote Cancel Reason
  index, quote_cancel_reason = box_boxoptions_solaorderentry_sail_v2_25.quote_cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancellation Of All Quotes Notices
box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.cancellation_of_all_quotes_notices, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Execution Notice

box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice = {}

-- Size: Leg Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Leg Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Reference Id: Order ID
  index, reference_id = box_boxoptions_solaorderentry_sail_v2_25.reference_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Traded: Quantity
  index, quantity_traded = box_boxoptions_solaorderentry_sail_v2_25.quantity_traded.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = box_boxoptions_solaorderentry_sail_v2_25.trade_price.dissect(buffer, index, packet, parent)

  -- Time Trade Hhmmss: Time
  index, time_trade_hhmmss = box_boxoptions_solaorderentry_sail_v2_25.time_trade_hhmmss.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Special Trade Indicator: Special Trade Indicator
  index, special_trade_indicator = box_boxoptions_solaorderentry_sail_v2_25.special_trade_indicator.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Trade Type: Trade Type
  index, trade_type = box_boxoptions_solaorderentry_sail_v2_25.trade_type.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Number: Trade Number
  index, trade_number = box_boxoptions_solaorderentry_sail_v2_25.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Memo: String (50)
  index, trade_memo = box_boxoptions_solaorderentry_sail_v2_25.trade_memo.dissect(buffer, index, packet, parent)

  -- Original Reference Id: Order ID
  index, original_reference_id = box_boxoptions_solaorderentry_sail_v2_25.original_reference_id.dissect(buffer, index, packet, parent)

  -- Id Code For The Counterpart Participant: Firm ID
  index, id_code_for_the_counterpart_participant = box_boxoptions_solaorderentry_sail_v2_25.id_code_for_the_counterpart_participant.dissect(buffer, index, packet, parent)

  -- Liquidity Status: Liquidity Status
  index, liquidity_status = box_boxoptions_solaorderentry_sail_v2_25.liquidity_status.dissect(buffer, index, packet, parent)

  -- Strategy Group: Group ID
  index, strategy_group = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.dissect(buffer, index, packet, parent)

  -- Strategy Instrument Id: Instrument ID
  index, strategy_instrument_id = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.dissect(buffer, index, packet, parent)

  -- Strategy Verb Side: Verb
  index, strategy_verb_side = box_boxoptions_solaorderentry_sail_v2_25.strategy_verb_side.dissect(buffer, index, packet, parent)

  -- Strategy Trade Number: Trade Number
  index, strategy_trade_number = box_boxoptions_solaorderentry_sail_v2_25.strategy_trade_number.dissect(buffer, index, packet, parent)

  -- Leg Number: Leg Number
  index, leg_number = box_boxoptions_solaorderentry_sail_v2_25.leg_number.dissect(buffer, index, packet, parent)

  -- Counterpart Account Type: Account Type
  index, counterpart_account_type = box_boxoptions_solaorderentry_sail_v2_25.counterpart_account_type.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Leg Execution Notice
box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.leg_execution_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Group State Change

box_boxoptions_solaorderentry_sail_v2_25.group_state_change = {}

-- Size: Group State Change
box_boxoptions_solaorderentry_sail_v2_25.group_state_change.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.group_state.size

-- Display: Group State Change
box_boxoptions_solaorderentry_sail_v2_25.group_state_change.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group State Change
box_boxoptions_solaorderentry_sail_v2_25.group_state_change.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Group State: Group State
  index, group_state = box_boxoptions_solaorderentry_sail_v2_25.group_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group State Change
box_boxoptions_solaorderentry_sail_v2_25.group_state_change.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.group_state_change, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.group_state_change.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.group_state_change.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.group_state_change.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Excluded Instrument Notice

box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice = {}

-- Size: Excluded Instrument Notice
box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size + 
  box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument.size

-- Display: Excluded Instrument Notice
box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Excluded Instrument Notice
box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Reserved 2: String (2)
  if show.padding then
    index, reserved_2 = box_boxoptions_solaorderentry_sail_v2_25.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size
  end

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 2: String (2)
  if show.padding then
    index, second_reserved_2 = box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size
  end

  -- Nb Of Instruments: Numeric (4)
  index, nb_of_instruments = box_boxoptions_solaorderentry_sail_v2_25.nb_of_instruments.dissect(buffer, index, packet, parent)

  -- Instrument: Instrument ID
  index, instrument = box_boxoptions_solaorderentry_sail_v2_25.instrument.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Excluded Instrument Notice
box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.excluded_instrument_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Directed Order Notice

box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice = {}

-- Size: Directed Order Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.size

-- Display: Directed Order Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Directed Order Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Referenced Order Id: Order ID
  index, referenced_order_id = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Directed Order Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Directed Order Cancellation Notice

box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice = {}

-- Size: Directed Order Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.size

-- Display: Directed Order Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Directed Order Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Referenced Order Id: Order ID
  index, referenced_order_id = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Directed Order Cancellation Notice
box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_cancellation_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trader Status

box_boxoptions_solaorderentry_sail_v2_25.trader_status = {}

-- Size: Trader Status
box_boxoptions_solaorderentry_sail_v2_25.trader_status.size =
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.size + 
  box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.size

-- Display: Trader Status
box_boxoptions_solaorderentry_sail_v2_25.trader_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trader Status
box_boxoptions_solaorderentry_sail_v2_25.trader_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Trader Lock Out: Trader Lock Status
  index, trader_lock_out = box_boxoptions_solaorderentry_sail_v2_25.trader_lock_out.dissect(buffer, index, packet, parent)

  -- Risk Team Lock Out: Trader Lock Status
  index, risk_team_lock_out = box_boxoptions_solaorderentry_sail_v2_25.risk_team_lock_out.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trader Status
box_boxoptions_solaorderentry_sail_v2_25.trader_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.trader_status, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.trader_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.trader_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.trader_status.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Acknowledgement Occurrence: The guide states this block as 1 to 280 occurrences.

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence = {}

-- Size: Bulk Quote Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.quote_number.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_code.size

-- Display: Bulk Quote Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.fields = function(buffer, offset, packet, parent, bulk_quote_acknowledgement_occurrence_index)
  local index = offset

  -- Implicit Bulk Quote Acknowledgement Occurrence Index
  if bulk_quote_acknowledgement_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement_occurrence_index, bulk_quote_acknowledgement_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Quote Number: Numeric (3)
  index, quote_number = box_boxoptions_solaorderentry_sail_v2_25.quote_number.dissect(buffer, index, packet, parent)

  -- Error Code: Error Code
  index, error_code = box_boxoptions_solaorderentry_sail_v2_25.error_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.dissect = function(buffer, offset, packet, parent, bulk_quote_acknowledgement_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.fields(buffer, offset, packet, parent, bulk_quote_acknowledgement_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.fields(buffer, offset, packet, parent, bulk_quote_acknowledgement_occurrence_index)
  end
end

-- ***********************************************************************
-- Bulk Quote Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement = {}

-- Calculate size of: Bulk Quote Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.group.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.quote_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.size

  -- Calculate field size from count
  local bulk_quote_acknowledgement_occurrence_count = buffer(offset + index - 3, 3):string()
  index = index + bulk_quote_acknowledgement_occurrence_count * 7

  return index
end

-- Display: Bulk Quote Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Quote ID: Quote ID
  index, quote_id = box_boxoptions_solaorderentry_sail_v2_25.quote_id.dissect(buffer, index, packet, parent)

  -- Number Of Quotes In Error: Numeric (3)
  index, number_of_quotes_in_error = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes_in_error.dissect(buffer, index, packet, parent)

  -- Repeating: Bulk Quote Acknowledgement Occurrence
  for bulk_quote_acknowledgement_occurrence_index = 1, number_of_quotes_in_error do
    index, bulk_quote_acknowledgement_occurrence = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement_occurrence.dissect(buffer, index, packet, parent, bulk_quote_acknowledgement_occurrence_index)
  end

  return index
end

-- Dissect: Bulk Quote Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement = {}

-- Size: Order Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Auction ID: Auction ID
  index, auction_id = box_boxoptions_solaorderentry_sail_v2_25.auction_id.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Or Improvement Cancellation Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement = {}

-- Size: Auction Or Improvement Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id.size

-- Display: Auction Or Improvement Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Or Improvement Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Auction ID: Auction ID
  index, auction_id = box_boxoptions_solaorderentry_sail_v2_25.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Or Improvement Cancellation Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_or_improvement_cancellation_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Auction Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement = {}

-- Size: Complex Order Auction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Complex Order Auction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Auction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Complex Order Auction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Standard Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement = {}

-- Size: Standard Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_message_type.size

-- Display: Standard Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Original Message Type: Message Type
  index, original_message_type = box_boxoptions_solaorderentry_sail_v2_25.original_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Standard Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.standard_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Complex Order Instrument Acknowledgement Occurrence: The guide states this block as 2 to 16
-- occurrences.

box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence = {}

-- Size: New Complex Order Instrument Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.leg_group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_verb.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.size

-- Display: New Complex Order Instrument Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Instrument Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.fields = function(buffer, offset, packet, parent, new_complex_order_instrument_acknowledgement_occurrence_index)
  local index = offset

  -- Implicit New Complex Order Instrument Acknowledgement Occurrence Index
  if new_complex_order_instrument_acknowledgement_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement_occurrence_index, new_complex_order_instrument_acknowledgement_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Leg Group: Group ID
  index, leg_group = box_boxoptions_solaorderentry_sail_v2_25.leg_group.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Instrument ID
  index, leg_instrument_id = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Verb: Verb
  index, leg_verb = box_boxoptions_solaorderentry_sail_v2_25.leg_verb.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Leg Quantity Ratio: Quantity
  index, leg_quantity_ratio = box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Complex Order Instrument Acknowledgement Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.dissect = function(buffer, offset, packet, parent, new_complex_order_instrument_acknowledgement_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.fields(buffer, offset, packet, parent, new_complex_order_instrument_acknowledgement_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.fields(buffer, offset, packet, parent, new_complex_order_instrument_acknowledgement_occurrence_index)
  end
end

-- ***********************************************************************
-- New Complex Order Instrument Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement = {}

-- Calculate size of: New Complex Order Instrument Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.strategy_group.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.creation_status.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.size

  -- Calculate field size from count
  local new_complex_order_instrument_acknowledgement_occurrence_count = buffer(offset + index - 2, 2):string()
  index = index + new_complex_order_instrument_acknowledgement_occurrence_count * 16

  return index
end

-- Display: New Complex Order Instrument Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Instrument Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Strategy Group: Group ID
  index, strategy_group = box_boxoptions_solaorderentry_sail_v2_25.strategy_group.dissect(buffer, index, packet, parent)

  -- Strategy Instrument Id: Instrument ID
  index, strategy_instrument_id = box_boxoptions_solaorderentry_sail_v2_25.strategy_instrument_id.dissect(buffer, index, packet, parent)

  -- Creation Status: String (1)
  index, creation_status = box_boxoptions_solaorderentry_sail_v2_25.creation_status.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Numeric (2)
  index, number_of_legs = box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: New Complex Order Instrument Acknowledgement Occurrence
  for new_complex_order_instrument_acknowledgement_occurrence_index = 1, number_of_legs do
    index, new_complex_order_instrument_acknowledgement_occurrence = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement_occurrence.dissect(buffer, index, packet, parent, new_complex_order_instrument_acknowledgement_occurrence_index)
  end

  return index
end

-- Dissect: New Complex Order Instrument Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modification Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement = {}

-- Size: Order Modification Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Modification Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modification Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Reserved 6: Numeric (6)
  if show.padding then
    index, reserved_6 = box_boxoptions_solaorderentry_sail_v2_25.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size
  end

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Modification Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_modification_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Improvement Order Acknowlegment

box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment = {}

-- Size: Improvement Order Acknowlegment
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Improvement Order Acknowlegment
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Improvement Order Acknowlegment
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Auction ID: Auction ID
  index, auction_id = box_boxoptions_solaorderentry_sail_v2_25.auction_id.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Improvement Order Acknowlegment
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_acknowlegment, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Global Cancellation Confirmation

box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation = {}

-- Size: Global Cancellation Confirmation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.size

-- Display: Global Cancellation Confirmation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Cancellation Confirmation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Type Of Cancellation: Cancellation Type
  index, type_of_cancellation = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Cancellation Confirmation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.global_cancellation_confirmation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement = {}

-- Size: Order Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.status.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.assigned_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = box_boxoptions_solaorderentry_sail_v2_25.status.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Assigned Price: Assigned Price
  index, assigned_price = box_boxoptions_solaorderentry_sail_v2_25.assigned_price.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Original Order Id: Original Order ID
  index, original_order_id = box_boxoptions_solaorderentry_sail_v2_25.original_order_id.dissect(buffer, index, packet, parent)

  -- Reserved 6: Numeric (6)
  if show.padding then
    index, reserved_6 = box_boxoptions_solaorderentry_sail_v2_25.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_6.size
  end

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Data Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement = {}

-- Size: Bulk Quote Data Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_id.size

-- Display: Bulk Quote Data Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Data Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Quote ID: Quote ID
  index, quote_id = box_boxoptions_solaorderentry_sail_v2_25.quote_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Data Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_data_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Notice

box_boxoptions_solaorderentry_sail_v2_25.error_notice = {}

-- Size: Error Notice
box_boxoptions_solaorderentry_sail_v2_25.error_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.error_code.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_description.size + 
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.original_message_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_detail.size + 
  box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size

-- Display: Error Notice
box_boxoptions_solaorderentry_sail_v2_25.error_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Notice
box_boxoptions_solaorderentry_sail_v2_25.error_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Error Code: Error Code
  index, error_code = box_boxoptions_solaorderentry_sail_v2_25.error_code.dissect(buffer, index, packet, parent)

  -- Error Description: String (100)
  index, error_description = box_boxoptions_solaorderentry_sail_v2_25.error_description.dissect(buffer, index, packet, parent)

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Order Id Error Notice: ClientOrderId
  index, order_id_error_notice = box_boxoptions_solaorderentry_sail_v2_25.order_id_error_notice.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Original Message Type: Message Type
  index, original_message_type = box_boxoptions_solaorderentry_sail_v2_25.original_message_type.dissect(buffer, index, packet, parent)

  -- Error Detail: Error Detail
  index, error_detail = box_boxoptions_solaorderentry_sail_v2_25.error_detail.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Notice
box_boxoptions_solaorderentry_sail_v2_25.error_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.error_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.error_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.error_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.error_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Transmission

box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission = {}

-- Size: End Of Transmission
box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.size =
  box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time.size

-- Display: End Of Transmission
box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Transmission
box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ended Session Id: Session ID
  index, ended_session_id = box_boxoptions_solaorderentry_sail_v2_25.ended_session_id.dissect(buffer, index, packet, parent)

  -- Last User Sequence Id Received: User Sequence ID
  index, last_user_sequence_id_received = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.dissect(buffer, index, packet, parent)

  -- Time: Time
  index, time = box_boxoptions_solaorderentry_sail_v2_25.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Transmission
box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.end_of_transmission, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disconnection Acknowledgement: Stated by the guide as having the same number of bytes and format
-- as TM, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement = {}

-- Size: Disconnection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.current_session_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size

-- Display: Disconnection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disconnection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Session Id: Session ID
  index, current_session_id = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.dissect(buffer, index, packet, parent)

  -- Last User Sequence Id Received: User Sequence ID
  index, last_user_sequence_id_received = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disconnection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Connection Acknowledgement: Stated by the guide as having the same number of bytes and format as
-- TM, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement = {}

-- Size: Connection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.current_session_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size

-- Display: Connection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Connection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Session Id: Session ID
  index, current_session_id = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.dissect(buffer, index, packet, parent)

  -- Last User Sequence Id Received: User Sequence ID
  index, last_user_sequence_id_received = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Connection Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.connection_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disconnection Instruction Acknowledgement

box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement = {}

-- Size: Disconnection Instruction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.size =
  box_boxoptions_solaorderentry_sail_v2_25.current_session_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.size

-- Display: Disconnection Instruction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disconnection Instruction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Session Id: Session ID
  index, current_session_id = box_boxoptions_solaorderentry_sail_v2_25.current_session_id.dissect(buffer, index, packet, parent)

  -- Last User Sequence Id Received: User Sequence ID
  index, last_user_sequence_id_received = box_boxoptions_solaorderentry_sail_v2_25.last_user_sequence_id_received.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disconnection Instruction Acknowledgement
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_acknowledgement, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Technical Error Notice

box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice = {}

-- Size: Technical Error Notice
box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.size =
  box_boxoptions_solaorderentry_sail_v2_25.received_message_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_code.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_position.size + 
  box_boxoptions_solaorderentry_sail_v2_25.error_message.size + 
  box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.size

-- Display: Technical Error Notice
box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Technical Error Notice
box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Received Message Type: Message Type
  index, received_message_type = box_boxoptions_solaorderentry_sail_v2_25.received_message_type.dissect(buffer, index, packet, parent)

  -- Preceding User Sequence ID Received: User Sequence ID
  index, preceding_user_sequence_id_received = box_boxoptions_solaorderentry_sail_v2_25.preceding_user_sequence_id_received.dissect(buffer, index, packet, parent)

  -- Error Code: Error Code
  index, error_code = box_boxoptions_solaorderentry_sail_v2_25.error_code.dissect(buffer, index, packet, parent)

  -- Error Position: Numeric (4)
  index, error_position = box_boxoptions_solaorderentry_sail_v2_25.error_position.dissect(buffer, index, packet, parent)

  -- Error Message: String (100)
  index, error_message = box_boxoptions_solaorderentry_sail_v2_25.error_message.dissect(buffer, index, packet, parent)

  -- Start Of Message In Error: String (100)
  index, start_of_message_in_error = box_boxoptions_solaorderentry_sail_v2_25.start_of_message_in_error.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Technical Error Notice
box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.technical_error_notice, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Out Of Sequence

box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence = {}

-- Size: Out Of Sequence
box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.size =
  box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.message_time_local.size

-- Display: Out Of Sequence
box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Out Of Sequence
box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Received User Sequence Id: User Sequence ID
  index, received_user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.received_user_sequence_id.dissect(buffer, index, packet, parent)

  -- Expected Last User Sequence Id: User Sequence ID
  index, expected_last_user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.expected_last_user_sequence_id.dissect(buffer, index, packet, parent)

  -- Message Time Local: Time
  index, message_time_local = box_boxoptions_solaorderentry_sail_v2_25.message_time_local.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Out Of Sequence
box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.out_of_sequence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Question

box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question = {}

-- Size: Heartbeat Question
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.size =
  box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_local.size

-- Display: Heartbeat Question
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Question
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First User Sequence ID: User Sequence ID
  index, first_user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.dissect(buffer, index, packet, parent)

  -- Last Exchange Message Id Sent To Participant: Exchange Message ID
  index, last_exchange_message_id_sent_to_participant = box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.dissect(buffer, index, packet, parent)

  -- Time Local: Time
  index, time_local = box_boxoptions_solaorderentry_sail_v2_25.time_local.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Question
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.heartbeat_question, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Message: The message the header dispatches to, chosen by its message type.

box_boxoptions_solaorderentry_sail_v2_25.exchange_message = {}

-- Dispatch: Exchange Message
box_boxoptions_solaorderentry_sail_v2_25.exchange_message.dispatch = {
  ["TH"] = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_question.dissect,
  ["TO"] = box_boxoptions_solaorderentry_sail_v2_25.out_of_sequence.dissect,
  ["TE"] = box_boxoptions_solaorderentry_sail_v2_25.technical_error_notice.dissect,
  ["TM"] = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_acknowledgement.dissect,
  ["TK"] = box_boxoptions_solaorderentry_sail_v2_25.connection_acknowledgement.dissect,
  ["TL"] = box_boxoptions_solaorderentry_sail_v2_25.disconnection_acknowledgement.dissect,
  ["TT"] = box_boxoptions_solaorderentry_sail_v2_25.end_of_transmission.dissect,
  ["ER"] = box_boxoptions_solaorderentry_sail_v2_25.error_notice.dissect,
  ["KD"] = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data_acknowledgement.dissect,
  ["KE"] = box_boxoptions_solaorderentry_sail_v2_25.order_acknowledgement.dissect,
  ["KG"] = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation_confirmation.dissect,
  ["KI"] = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_acknowlegment.dissect,
  ["KM"] = box_boxoptions_solaorderentry_sail_v2_25.order_modification_acknowledgement.dissect,
  ["KN"] = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_acknowledgement.dissect,
  ["KO"] = box_boxoptions_solaorderentry_sail_v2_25.standard_acknowledgement.dissect,
  ["KT"] = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_acknowledgement.dissect,
  ["KY"] = box_boxoptions_solaorderentry_sail_v2_25.auction_or_improvement_cancellation_acknowledgement.dissect,
  ["KZ"] = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_acknowledgement.dissect,
  ["LA"] = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_acknowledgement.dissect,
  ["MU"] = box_boxoptions_solaorderentry_sail_v2_25.trader_status.dissect,
  ["NC"] = box_boxoptions_solaorderentry_sail_v2_25.directed_order_cancellation_notice.dissect,
  ["ND"] = box_boxoptions_solaorderentry_sail_v2_25.directed_order_notice.dissect,
  ["NE"] = box_boxoptions_solaorderentry_sail_v2_25.excluded_instrument_notice.dissect,
  ["NG"] = box_boxoptions_solaorderentry_sail_v2_25.group_state_change.dissect,
  ["NL"] = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_notice.dissect,
  ["NP"] = box_boxoptions_solaorderentry_sail_v2_25.cancellation_of_all_quotes_notices.dissect,
  ["NQ"] = box_boxoptions_solaorderentry_sail_v2_25.quality_market_maker_notification.dissect,
  ["NT"] = box_boxoptions_solaorderentry_sail_v2_25.execution_notice.dissect,
  ["NU"] = box_boxoptions_solaorderentry_sail_v2_25.quote_notice.dissect,
  ["NX"] = box_boxoptions_solaorderentry_sail_v2_25.execution_cancellation_notice.dissect,
  ["NY"] = box_boxoptions_solaorderentry_sail_v2_25.leg_execution_cancellation_notice.dissect,
  ["NZ"] = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation_notice_by_system.dissect,
}

-- Dissect: Exchange Message
box_boxoptions_solaorderentry_sail_v2_25.exchange_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = box_boxoptions_solaorderentry_sail_v2_25.exchange_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Outgoing Header: The header on all outgoing exchange messages

box_boxoptions_solaorderentry_sail_v2_25.outgoing_header = {}

-- Size: Outgoing Header
box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.size =
  box_boxoptions_solaorderentry_sail_v2_25.message_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.size + 
  box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.size

-- Display: Outgoing Header
box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outgoing Header
box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: X
  index, message_type = box_boxoptions_solaorderentry_sail_v2_25.message_type.dissect(buffer, index, packet, parent)

  -- Message Timestamp: N
  index, message_timestamp = box_boxoptions_solaorderentry_sail_v2_25.message_timestamp.dissect(buffer, index, packet, parent)

  -- User Sequence ID: N
  index, user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.dissect(buffer, index, packet, parent)

  -- Exchange Message Id: Exchange Message ID
  index, exchange_message_id = box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.dissect(buffer, index, packet, parent)

  -- Gap Sequence ID: N
  index, gap_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.gap_sequence_id.dissect(buffer, index, packet, parent)

  -- System Sequence ID: X
  index, system_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.system_sequence_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outgoing Header
box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.outgoing_header, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Packet: Sail message sent by the exchange, framed by its length and closed by an end of
-- text

box_boxoptions_solaorderentry_sail_v2_25.exchange_packet = {}

-- Verify required size of Tcp packet
box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.requiredsize = function(buffer)
  return buffer:len() >= box_boxoptions_solaorderentry_sail_v2_25.message_length.size + box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.size
end

-- Dissect Exchange Packet
box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Message Length: Endian
  index, message_length = box_boxoptions_solaorderentry_sail_v2_25.message_length.dissect(buffer, index, packet, parent)

  -- Outgoing Header: Struct of 6 fields
  index, outgoing_header = box_boxoptions_solaorderentry_sail_v2_25.outgoing_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 30, 2):string()

  -- Exchange Message: Runtime Type with 32 branches
  index = box_boxoptions_solaorderentry_sail_v2_25.exchange_message.dissect(buffer, index, packet, parent, message_type)

  -- End Of Text: Binary
  index, end_of_text = box_boxoptions_solaorderentry_sail_v2_25.end_of_text.dissect(buffer, index, packet, parent)

  return index
end

-- ***********************************************************************
-- Improvement Order Cancellation: Stated by the guide as having the same number of bytes and format
-- as XE, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation = {}

-- Size: Improvement Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.size

-- Display: Improvement Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Improvement Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Cancelled Order Id: Order ID
  index, cancelled_order_id = box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Improvement Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_cancellation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancellation

box_boxoptions_solaorderentry_sail_v2_25.order_cancellation = {}

-- Size: Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.size

-- Display: Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Cancelled Order Id: Order ID
  index, cancelled_order_id = box_boxoptions_solaorderentry_sail_v2_25.cancelled_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation
box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_cancellation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request For Quote

box_boxoptions_solaorderentry_sail_v2_25.request_for_quote = {}

-- Size: Request For Quote
box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_1.size

-- Display: Request For Quote
box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request For Quote
box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Quantity 1: Quantity
  index, quantity_1 = box_boxoptions_solaorderentry_sail_v2_25.quantity_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request For Quote
box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.request_for_quote, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Maker Protection Subscription

box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription = {}

-- Size: Market Maker Protection Subscription
box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.size

-- Display: Market Maker Protection Subscription
box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Maker Protection Subscription
box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Protection Type Advanced Normal: Protection Code
  index, protection_type_advanced_normal = box_boxoptions_solaorderentry_sail_v2_25.protection_type_advanced_normal.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Maker Protection Subscription
box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.market_maker_protection_subscription, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Executing Participant Disconnection: Stated by the guide as having the same number of bytes and
-- format as RE, whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.executing_participant_disconnection = {}

-- Display: Executing Participant Disconnection
box_boxoptions_solaorderentry_sail_v2_25.executing_participant_disconnection.display = function(packet, parent, length)
  return "Executing Participant Disconnection"
end


-- Dissect: Executing Participant Disconnection
box_boxoptions_solaorderentry_sail_v2_25.executing_participant_disconnection.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solaorderentry_sail_v2_25.executing_participant_disconnection.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Executing Participant Connection: Action

box_boxoptions_solaorderentry_sail_v2_25.executing_participant_connection = {}

-- Display: Executing Participant Connection
box_boxoptions_solaorderentry_sail_v2_25.executing_participant_connection.display = function(packet, parent, length)
  return "Executing Participant Connection"
end


-- Dissect: Executing Participant Connection
box_boxoptions_solaorderentry_sail_v2_25.executing_participant_connection.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_solaorderentry_sail_v2_25.executing_participant_connection.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Bulk Quote Occurrence: The guide states this block as 1 to 280 occurrences.

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence = {}

-- Size: Bulk Quote Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size

-- Display: Bulk Quote Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.fields = function(buffer, offset, packet, parent, bulk_quote_occurrence_index)
  local index = offset

  -- Implicit Bulk Quote Occurrence Index
  if bulk_quote_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_occurrence_index, bulk_quote_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Sign: Quantity Sign
  index, quantity_sign = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Occurrence
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.dissect = function(buffer, offset, packet, parent, bulk_quote_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.fields(buffer, offset, packet, parent, bulk_quote_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.fields(buffer, offset, packet, parent, bulk_quote_occurrence_index)
  end
end

-- ***********************************************************************
-- Bulk Quote

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote = {}

-- Calculate size of: Bulk Quote
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.group.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.quote_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.size

  -- Calculate field size from count
  local bulk_quote_occurrence_count = buffer(offset + index - 3, 3):string()
  index = index + bulk_quote_occurrence_count * 26

  return index
end

-- Display: Bulk Quote
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Quote ID: Quote ID
  index, quote_id = box_boxoptions_solaorderentry_sail_v2_25.quote_id.dissect(buffer, index, packet, parent)

  -- Mm Cat User Time: MM CAT Usertime
  index, mm_cat_user_time = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.dissect(buffer, index, packet, parent)

  -- Number Of Quotes: Numeric (3)
  index, number_of_quotes = box_boxoptions_solaorderentry_sail_v2_25.number_of_quotes.dissect(buffer, index, packet, parent)

  -- Repeating: Bulk Quote Occurrence
  for bulk_quote_occurrence_index = 1, number_of_quotes do
    index, bulk_quote_occurrence = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_occurrence.dissect(buffer, index, packet, parent, bulk_quote_occurrence_index)
  end

  return index
end

-- Dissect: Bulk Quote
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Auction Entry Occurrence: The guide states this block as 2 to 16 occurrences.

box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence = {}

-- Size: Complex Order Auction Entry Occurrence
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.leg_group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.size

-- Display: Complex Order Auction Entry Occurrence
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Auction Entry Occurrence
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.fields = function(buffer, offset, packet, parent, complex_order_auction_entry_occurrence_index)
  local index = offset

  -- Implicit Complex Order Auction Entry Occurrence Index
  if complex_order_auction_entry_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry_occurrence_index, complex_order_auction_entry_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Leg Group: Group ID
  index, leg_group = box_boxoptions_solaorderentry_sail_v2_25.leg_group.dissect(buffer, index, packet, parent)

  -- Leg Instrument: Instrument ID
  index, leg_instrument = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument.dissect(buffer, index, packet, parent)

  -- Trade Leg Price: Price
  index, trade_leg_price = box_boxoptions_solaorderentry_sail_v2_25.trade_leg_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Order Auction Entry Occurrence
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.dissect = function(buffer, offset, packet, parent, complex_order_auction_entry_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.fields(buffer, offset, packet, parent, complex_order_auction_entry_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.fields(buffer, offset, packet, parent, complex_order_auction_entry_occurrence_index)
  end
end

-- ***********************************************************************
-- Selling Owner Data: The guide states these fields once, as Owner Data, for every message that
-- carries them.

box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data = {}

-- Size: Selling Owner Data
box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.memo.size

-- Display: Selling Owner Data
box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Selling Owner Data
box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Pound Sign: Pound Sign
  index, pound_sign = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.dissect(buffer, index, packet, parent)

  -- Memo: Memo
  index, memo = box_boxoptions_solaorderentry_sail_v2_25.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Selling Owner Data
box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_owner_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Buying Owner Data: The guide states these fields once, as Owner Data, for every message that
-- carries them.

box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data = {}

-- Size: Buying Owner Data
box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.memo.size

-- Display: Buying Owner Data
box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Buying Owner Data
box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Pound Sign: Pound Sign
  index, pound_sign = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.dissect(buffer, index, packet, parent)

  -- Memo: Memo
  index, memo = box_boxoptions_solaorderentry_sail_v2_25.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Buying Owner Data
box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_owner_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Selling Clearing Data: The guide states these fields once, as Clearing Data, for every message
-- that carries them.

box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data = {}

-- Size: Selling Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.open_close.size + 
  box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size

-- Display: Selling Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Selling Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Instruction: Clearing Instruction
  index, clearing_instruction = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.dissect(buffer, index, packet, parent)

  -- Account Type: Account Type
  index, account_type = box_boxoptions_solaorderentry_sail_v2_25.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: Open/Close
  index, open_close = box_boxoptions_solaorderentry_sail_v2_25.open_close.dissect(buffer, index, packet, parent)

  -- Hedge Spec: Hedge/Spec
  index, hedge_spec = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.dissect(buffer, index, packet, parent)

  -- Clearing Operation Mode: Clearing Operation Mode
  index, clearing_operation_mode = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.dissect(buffer, index, packet, parent)

  -- Clearing Destination: Firm ID
  index, clearing_destination = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Selling Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.selling_clearing_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Buying Clearing Data: The guide states these fields once, as Clearing Data, for every message
-- that carries them.

box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data = {}

-- Size: Buying Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.open_close.size + 
  box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size

-- Display: Buying Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Buying Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Instruction: Clearing Instruction
  index, clearing_instruction = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.dissect(buffer, index, packet, parent)

  -- Account Type: Account Type
  index, account_type = box_boxoptions_solaorderentry_sail_v2_25.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: Open/Close
  index, open_close = box_boxoptions_solaorderentry_sail_v2_25.open_close.dissect(buffer, index, packet, parent)

  -- Hedge Spec: Hedge/Spec
  index, hedge_spec = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.dissect(buffer, index, packet, parent)

  -- Clearing Operation Mode: Clearing Operation Mode
  index, clearing_operation_mode = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.dissect(buffer, index, packet, parent)

  -- Clearing Destination: Firm ID
  index, clearing_destination = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Buying Clearing Data
box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.buying_clearing_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Auction Entry

box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry = {}

-- Calculate size of: Complex Order Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.group.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.verb_side.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.quantity.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.price.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.additional_price.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.nb_legs.size

  -- Calculate field size from count
  local complex_order_auction_entry_occurrence_count = buffer(offset + index - 2, 2):string()
  index = index + complex_order_auction_entry_occurrence_count * 16

  return index
end

-- Display: Complex Order Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Buying Clearing Data: Struct of 6 fields
  index, buying_clearing_data = box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.dissect(buffer, index, packet, parent)

  -- Selling Clearing Data: Struct of 6 fields
  index, selling_clearing_data = box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.dissect(buffer, index, packet, parent)

  -- Buying Owner Data: Struct of 3 fields
  index, buying_owner_data = box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.dissect(buffer, index, packet, parent)

  -- Selling Owner Data: Struct of 3 fields
  index, selling_owner_data = box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.dissect(buffer, index, packet, parent)

  -- Iml Handling: IML Handling
  index, iml_handling = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.dissect(buffer, index, packet, parent)

  -- Special Price Term: Special Price Term
  index, special_price_term = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.dissect(buffer, index, packet, parent)

  -- Additional Price: Price
  index, additional_price = box_boxoptions_solaorderentry_sail_v2_25.additional_price.dissect(buffer, index, packet, parent)

  -- Quantity Term: Quantity Term
  index, quantity_term = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.dissect(buffer, index, packet, parent)

  -- Additional Quantity: Additional Quantity
  index, additional_quantity = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.dissect(buffer, index, packet, parent)

  -- Buying Post Trading Instruction: Post Trade Instruction
  index, buying_post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Selling Post Trading Instruction: Post Trade Instruction
  index, selling_post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Buying Additional Client Memo: Additional Client Memo
  index, buying_additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.dissect(buffer, index, packet, parent)

  -- Selling Additional Client Memo: Additional Client Memo
  index, selling_additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  -- Nb Legs: Numeric (2)
  index, nb_legs = box_boxoptions_solaorderentry_sail_v2_25.nb_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Order Auction Entry Occurrence
  for complex_order_auction_entry_occurrence_index = 1, nb_legs do
    index, complex_order_auction_entry_occurrence = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry_occurrence.dissect(buffer, index, packet, parent, complex_order_auction_entry_occurrence_index)
  end

  return index
end

-- Dissect: Complex Order Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.complex_order_auction_entry, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Complex Order Instrument Occurrence: The guide states this block as 2 to 16 occurrences.

box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence = {}

-- Size: New Complex Order Instrument Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.leg_group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_verb.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.size

-- Display: New Complex Order Instrument Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Instrument Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.fields = function(buffer, offset, packet, parent, new_complex_order_instrument_occurrence_index)
  local index = offset

  -- Implicit New Complex Order Instrument Occurrence Index
  if new_complex_order_instrument_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_occurrence_index, new_complex_order_instrument_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Leg Group: Group ID
  index, leg_group = box_boxoptions_solaorderentry_sail_v2_25.leg_group.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Instrument ID
  index, leg_instrument_id = box_boxoptions_solaorderentry_sail_v2_25.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Verb: Verb
  index, leg_verb = box_boxoptions_solaorderentry_sail_v2_25.leg_verb.dissect(buffer, index, packet, parent)

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Leg Quantity Ratio: Quantity
  index, leg_quantity_ratio = box_boxoptions_solaorderentry_sail_v2_25.leg_quantity_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Complex Order Instrument Occurrence
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.dissect = function(buffer, offset, packet, parent, new_complex_order_instrument_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.fields(buffer, offset, packet, parent, new_complex_order_instrument_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.fields(buffer, offset, packet, parent, new_complex_order_instrument_occurrence_index)
  end
end

-- ***********************************************************************
-- New Complex Order Instrument

box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument = {}

-- Calculate size of: New Complex Order Instrument
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.size

  -- Calculate field size from count
  local new_complex_order_instrument_occurrence_count = buffer(offset + index - 2, 2):string()
  index = index + new_complex_order_instrument_occurrence_count * 16

  return index
end

-- Display: New Complex Order Instrument
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Instrument
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Enabled Y Yes N No: YesNoFlag
  index, enabled_y_yes_n_no = box_boxoptions_solaorderentry_sail_v2_25.enabled_y_yes_n_no.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Numeric (2)
  index, number_of_legs = box_boxoptions_solaorderentry_sail_v2_25.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: New Complex Order Instrument Occurrence
  for new_complex_order_instrument_occurrence_index = 1, number_of_legs do
    index, new_complex_order_instrument_occurrence = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument_occurrence.dissect(buffer, index, packet, parent, new_complex_order_instrument_occurrence_index)
  end

  return index
end

-- Dissect: New Complex Order Instrument
box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.new_complex_order_instrument, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modification

box_boxoptions_solaorderentry_sail_v2_25.order_modification = {}

-- Size: Order Modification
box_boxoptions_solaorderentry_sail_v2_25.order_modification.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size + 
  box_boxoptions_solaorderentry_sail_v2_25.duration_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.gtd_date.size + 
  box_boxoptions_solaorderentry_sail_v2_25.firm_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size + 
  box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Modification
box_boxoptions_solaorderentry_sail_v2_25.order_modification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modification
box_boxoptions_solaorderentry_sail_v2_25.order_modification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Sign: Quantity Sign
  index, quantity_sign = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Special Price Term: Special Price Term
  index, special_price_term = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.dissect(buffer, index, packet, parent)

  -- Reserved 10: String (10)
  if show.padding then
    index, reserved_10 = box_boxoptions_solaorderentry_sail_v2_25.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size
  end

  -- Reserved 1: String (1)
  if show.padding then
    index, reserved_1 = box_boxoptions_solaorderentry_sail_v2_25.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_1.size
  end

  -- Reserved 8: String (8)
  if show.padding then
    index, reserved_8 = box_boxoptions_solaorderentry_sail_v2_25.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size
  end

  -- Duration Type: Duration Type
  index, duration_type = box_boxoptions_solaorderentry_sail_v2_25.duration_type.dissect(buffer, index, packet, parent)

  -- Gtd Date: Date
  index, gtd_date = box_boxoptions_solaorderentry_sail_v2_25.gtd_date.dissect(buffer, index, packet, parent)

  -- Firm Id: Firm ID
  index, firm_id = box_boxoptions_solaorderentry_sail_v2_25.firm_id.dissect(buffer, index, packet, parent)

  -- Iml Handling: IML Handling
  index, iml_handling = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.dissect(buffer, index, packet, parent)

  -- Modified Order Id: Order ID
  index, modified_order_id = box_boxoptions_solaorderentry_sail_v2_25.modified_order_id.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Post Trading Instruction: Post Trade Instruction
  index, post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Modification
box_boxoptions_solaorderentry_sail_v2_25.order_modification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_modification, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_modification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_modification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_modification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Improvement Order Entry

box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry = {}

-- Size: Improvement Order Entry
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_17.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Improvement Order Entry
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Improvement Order Entry
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity Sign: Quantity Sign
  index, quantity_sign = box_boxoptions_solaorderentry_sail_v2_25.quantity_sign.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Auction ID Optional: Auction ID
  index, auction_id_optional = box_boxoptions_solaorderentry_sail_v2_25.auction_id_optional.dissect(buffer, index, packet, parent)

  -- Reserved 17: String (17)
  if show.padding then
    index, reserved_17 = box_boxoptions_solaorderentry_sail_v2_25.reserved_17.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_17.size
  end

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Post Trading Instructions: Post Trade Instruction
  index, post_trading_instructions = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Improvement Order Entry
box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.improvement_order_entry, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Entry

box_boxoptions_solaorderentry_sail_v2_25.order_entry = {}

-- Size: Order Entry
box_boxoptions_solaorderentry_sail_v2_25.order_entry.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.duration_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.gtd_date.size + 
  box_boxoptions_solaorderentry_sail_v2_25.executing_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Order Entry
box_boxoptions_solaorderentry_sail_v2_25.order_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry
box_boxoptions_solaorderentry_sail_v2_25.order_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Price Type: Price Type
  index, price_type = box_boxoptions_solaorderentry_sail_v2_25.price_type.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Special Price Term: Special Price Term
  index, special_price_term = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.dissect(buffer, index, packet, parent)

  -- Reserved 10: String (10)
  if show.padding then
    index, reserved_10 = box_boxoptions_solaorderentry_sail_v2_25.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_10.size
  end

  -- Quantity Term: Quantity Term
  index, quantity_term = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.dissect(buffer, index, packet, parent)

  -- Additional Quantity: Additional Quantity
  index, additional_quantity = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.dissect(buffer, index, packet, parent)

  -- Duration Type: Duration Type
  index, duration_type = box_boxoptions_solaorderentry_sail_v2_25.duration_type.dissect(buffer, index, packet, parent)

  -- Gtd Date: Date
  index, gtd_date = box_boxoptions_solaorderentry_sail_v2_25.gtd_date.dissect(buffer, index, packet, parent)

  -- Executing Participant: Firm ID
  index, executing_participant = box_boxoptions_solaorderentry_sail_v2_25.executing_participant.dissect(buffer, index, packet, parent)

  -- Iml Handling: IML Handling
  index, iml_handling = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Post Trading Instructions: Post Trade Instruction
  index, post_trading_instructions = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Order Entry
box_boxoptions_solaorderentry_sail_v2_25.order_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.order_entry, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.order_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.order_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.order_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Owner Data Dealer: The guide states these fields once, as Owner Data, for every message that
-- carries them.

box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer = {}

-- Size: Owner Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.size =
  box_boxoptions_solaorderentry_sail_v2_25.client_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.pound_sign.size + 
  box_boxoptions_solaorderentry_sail_v2_25.memo.size

-- Display: Owner Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Owner Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = box_boxoptions_solaorderentry_sail_v2_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Pound Sign: Pound Sign
  index, pound_sign = box_boxoptions_solaorderentry_sail_v2_25.pound_sign.dissect(buffer, index, packet, parent)

  -- Memo: Memo
  index, memo = box_boxoptions_solaorderentry_sail_v2_25.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Owner Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.owner_data_dealer, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clearing Data Dealer: The guide states these fields once, as Clearing Data, for every message
-- that carries them.

box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer = {}

-- Size: Clearing Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.size =
  box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.account_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.open_close.size + 
  box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.size

-- Display: Clearing Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clearing Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Instruction: Clearing Instruction
  index, clearing_instruction = box_boxoptions_solaorderentry_sail_v2_25.clearing_instruction.dissect(buffer, index, packet, parent)

  -- Account Type: Account Type
  index, account_type = box_boxoptions_solaorderentry_sail_v2_25.account_type.dissect(buffer, index, packet, parent)

  -- Open Close: Open/Close
  index, open_close = box_boxoptions_solaorderentry_sail_v2_25.open_close.dissect(buffer, index, packet, parent)

  -- Hedge Spec: Hedge/Spec
  index, hedge_spec = box_boxoptions_solaorderentry_sail_v2_25.hedge_spec.dissect(buffer, index, packet, parent)

  -- Clearing Operation Mode: Clearing Operation Mode
  index, clearing_operation_mode = box_boxoptions_solaorderentry_sail_v2_25.clearing_operation_mode.dissect(buffer, index, packet, parent)

  -- Clearing Destination: Firm ID
  index, clearing_destination = box_boxoptions_solaorderentry_sail_v2_25.clearing_destination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clearing Data Dealer
box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.clearing_data_dealer, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Directed Order Acceptation

box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation = {}

-- Size: Directed Order Acceptation
box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.size

-- Display: Directed Order Acceptation
box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Directed Order Acceptation
box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Referenced Order Id: Order ID
  index, referenced_order_id = box_boxoptions_solaorderentry_sail_v2_25.referenced_order_id.dissect(buffer, index, packet, parent)

  -- Auction Starting Price: Price
  index, auction_starting_price = box_boxoptions_solaorderentry_sail_v2_25.auction_starting_price.dissect(buffer, index, packet, parent)

  -- Clearing Data Dealer: Struct of 6 fields
  index, clearing_data_dealer = box_boxoptions_solaorderentry_sail_v2_25.clearing_data_dealer.dissect(buffer, index, packet, parent)

  -- Owner Data Dealer: Struct of 3 fields
  index, owner_data_dealer = box_boxoptions_solaorderentry_sail_v2_25.owner_data_dealer.dissect(buffer, index, packet, parent)

  -- Additional Price: Price
  index, additional_price = box_boxoptions_solaorderentry_sail_v2_25.additional_price.dissect(buffer, index, packet, parent)

  -- Quantity Term: Quantity Term
  index, quantity_term = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.dissect(buffer, index, packet, parent)

  -- Post Trading Instruction: Post Trade Instruction
  index, post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Additional Quantity: Additional Quantity
  index, additional_quantity = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.dissect(buffer, index, packet, parent)

  -- Additional Client Memo: Additional Client Memo
  index, additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.additional_client_memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Directed Order Acceptation
box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_order_acceptation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Entry

box_boxoptions_solaorderentry_sail_v2_25.auction_entry = {}

-- Size: Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.auction_entry.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.verb_side.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.iml_handling.size + 
  box_boxoptions_solaorderentry_sail_v2_25.special_price_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_price.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quantity_term.size + 
  box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.size + 
  box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size

-- Display: Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.auction_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.auction_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Verb Side: Verb
  index, verb_side = box_boxoptions_solaorderentry_sail_v2_25.verb_side.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = box_boxoptions_solaorderentry_sail_v2_25.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = box_boxoptions_solaorderentry_sail_v2_25.price.dissect(buffer, index, packet, parent)

  -- Buying Clearing Data: Struct of 6 fields
  index, buying_clearing_data = box_boxoptions_solaorderentry_sail_v2_25.buying_clearing_data.dissect(buffer, index, packet, parent)

  -- Selling Clearing Data: Struct of 6 fields
  index, selling_clearing_data = box_boxoptions_solaorderentry_sail_v2_25.selling_clearing_data.dissect(buffer, index, packet, parent)

  -- Buying Owner Data: Struct of 3 fields
  index, buying_owner_data = box_boxoptions_solaorderentry_sail_v2_25.buying_owner_data.dissect(buffer, index, packet, parent)

  -- Selling Owner Data: Struct of 3 fields
  index, selling_owner_data = box_boxoptions_solaorderentry_sail_v2_25.selling_owner_data.dissect(buffer, index, packet, parent)

  -- Iml Handling: IML Handling
  index, iml_handling = box_boxoptions_solaorderentry_sail_v2_25.iml_handling.dissect(buffer, index, packet, parent)

  -- Special Price Term: Special Price Term
  index, special_price_term = box_boxoptions_solaorderentry_sail_v2_25.special_price_term.dissect(buffer, index, packet, parent)

  -- Additional Price: Price
  index, additional_price = box_boxoptions_solaorderentry_sail_v2_25.additional_price.dissect(buffer, index, packet, parent)

  -- Quantity Term: Quantity Term
  index, quantity_term = box_boxoptions_solaorderentry_sail_v2_25.quantity_term.dissect(buffer, index, packet, parent)

  -- Additional Quantity: Additional Quantity
  index, additional_quantity = box_boxoptions_solaorderentry_sail_v2_25.additional_quantity.dissect(buffer, index, packet, parent)

  -- Buying Post Trading Instruction: Post Trade Instruction
  index, buying_post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.buying_post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Selling Post Trading Instruction: Post Trade Instruction
  index, selling_post_trading_instruction = box_boxoptions_solaorderentry_sail_v2_25.selling_post_trading_instruction.dissect(buffer, index, packet, parent)

  -- Buying Additional Client Memo: Additional Client Memo
  index, buying_additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.buying_additional_client_memo.dissect(buffer, index, packet, parent)

  -- Selling Additional Client Memo: Additional Client Memo
  index, selling_additional_client_memo = box_boxoptions_solaorderentry_sail_v2_25.selling_additional_client_memo.dissect(buffer, index, packet, parent)

  -- Reserved 4: String (4)
  if show.padding then
    index, reserved_4 = box_boxoptions_solaorderentry_sail_v2_25.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_4.size
  end

  return index
end

-- Dissect: Auction Entry
box_boxoptions_solaorderentry_sail_v2_25.auction_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.auction_entry, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.auction_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.auction_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.auction_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Directed Routed Order Rejection And Quote

box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote = {}

-- Size: Directed Routed Order Rejection And Quote
box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.order_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.rejection_code.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.size + 
  box_boxoptions_solaorderentry_sail_v2_25.quote_price.size

-- Display: Directed Routed Order Rejection And Quote
box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Directed Routed Order Rejection And Quote
box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Order Id: Order ID
  index, order_id = box_boxoptions_solaorderentry_sail_v2_25.order_id.dissect(buffer, index, packet, parent)

  -- Rejection Code: Rejection Code
  index, rejection_code = box_boxoptions_solaorderentry_sail_v2_25.rejection_code.dissect(buffer, index, packet, parent)

  -- Quote Quantity: Quantity
  index, quote_quantity = box_boxoptions_solaorderentry_sail_v2_25.quote_quantity.dissect(buffer, index, packet, parent)

  -- Quote Price: Price
  index, quote_price = box_boxoptions_solaorderentry_sail_v2_25.quote_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Directed Routed Order Rejection And Quote
box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.directed_routed_order_rejection_and_quote, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Global Cancellation

box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation = {}

-- Size: User Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.size + 
  box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.size + 
  box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.size + 
  box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.size

-- Display: User Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Instrument Optional: Instrument ID
  index, instrument_optional = box_boxoptions_solaorderentry_sail_v2_25.instrument_optional.dissect(buffer, index, packet, parent)

  -- Type Of Cancellation: Cancellation Type
  index, type_of_cancellation = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.dissect(buffer, index, packet, parent)

  -- Account Type Filter: String (8)
  index, account_type_filter = box_boxoptions_solaorderentry_sail_v2_25.account_type_filter.dissect(buffer, index, packet, parent)

  -- Mm Cat User Time: MM CAT Usertime
  index, mm_cat_user_time = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_global_cancellation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Global Cancellation

box_boxoptions_solaorderentry_sail_v2_25.global_cancellation = {}

-- Size: Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.size + 
  box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.size

-- Display: Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Type Of Cancellation: Cancellation Type
  index, type_of_cancellation = box_boxoptions_solaorderentry_sail_v2_25.type_of_cancellation.dissect(buffer, index, packet, parent)

  -- Mm Cat User Time: MM CAT Usertime
  index, mm_cat_user_time = box_boxoptions_solaorderentry_sail_v2_25.mm_cat_user_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Cancellation
box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.global_cancellation, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Data

box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data = {}

-- Size: Bulk Quote Data
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.size =
  box_boxoptions_solaorderentry_sail_v2_25.group.size + 
  box_boxoptions_solaorderentry_sail_v2_25.clearing_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.owner_data.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size + 
  box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size + 
  box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size + 
  box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.size + 
  box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.size + 
  box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.size + 
  box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.size + 
  box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.size + 
  box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.size + 
  box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.size

-- Display: Bulk Quote Data
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Data
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: Group ID
  index, group = box_boxoptions_solaorderentry_sail_v2_25.group.dissect(buffer, index, packet, parent)

  -- Clearing Data: Struct of 6 fields
  index, clearing_data = box_boxoptions_solaorderentry_sail_v2_25.clearing_data.dissect(buffer, index, packet, parent)

  -- Owner Data: Struct of 3 fields
  index, owner_data = box_boxoptions_solaorderentry_sail_v2_25.owner_data.dissect(buffer, index, packet, parent)

  -- Reserved 2: String (2)
  if show.padding then
    index, reserved_2 = box_boxoptions_solaorderentry_sail_v2_25.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_2.size
  end

  -- Reserved 8: String (8)
  if show.padding then
    index, reserved_8 = box_boxoptions_solaorderentry_sail_v2_25.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.reserved_8.size
  end

  -- Second Reserved 2: String (2)
  if show.padding then
    index, second_reserved_2 = box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_solaorderentry_sail_v2_25.second_reserved_2.size
  end

  -- Calculation Time Interval: Calculation Time Interval
  index, calculation_time_interval = box_boxoptions_solaorderentry_sail_v2_25.calculation_time_interval.dissect(buffer, index, packet, parent)

  -- Maximum Total Volume: Numeric (8)
  index, maximum_total_volume = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_volume.dissect(buffer, index, packet, parent)

  -- Maximum Total Value: Numeric (8)
  index, maximum_total_value = box_boxoptions_solaorderentry_sail_v2_25.maximum_total_value.dissect(buffer, index, packet, parent)

  -- Maximum Delta Volume: Numeric (8)
  index, maximum_delta_volume = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_volume.dissect(buffer, index, packet, parent)

  -- Maximum Delta Value: Numeric (8)
  index, maximum_delta_value = box_boxoptions_solaorderentry_sail_v2_25.maximum_delta_value.dissect(buffer, index, packet, parent)

  -- Percent Of Quote: Numeric (8)
  index, percent_of_quote = box_boxoptions_solaorderentry_sail_v2_25.percent_of_quote.dissect(buffer, index, packet, parent)

  -- Post Trading Instructions: Post Trade Instruction
  index, post_trading_instructions = box_boxoptions_solaorderentry_sail_v2_25.post_trading_instructions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Data
box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.bulk_quote_data, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Response: Stated by the guide as having the same number of bytes and format as TH,
-- whose fields are written out here.

box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response = {}

-- Size: Heartbeat Response
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.size =
  box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.size + 
  box_boxoptions_solaorderentry_sail_v2_25.time_local.size

-- Display: Heartbeat Response
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First User Sequence ID: User Sequence ID
  index, first_user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.first_user_sequence_id.dissect(buffer, index, packet, parent)

  -- Last Exchange Message Id Sent To Participant: Exchange Message ID
  index, last_exchange_message_id_sent_to_participant = box_boxoptions_solaorderentry_sail_v2_25.last_exchange_message_id_sent_to_participant.dissect(buffer, index, packet, parent)

  -- Time Local: Time
  index, time_local = box_boxoptions_solaorderentry_sail_v2_25.time_local.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response
box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.heartbeat_response, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disconnection Instruction Occurrence: The guide states this block as 1 to 99 occurrences.

box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence = {}

-- Size: Disconnection Instruction Occurrence
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.size + 
  box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.size

-- Display: Disconnection Instruction Occurrence
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disconnection Instruction Occurrence
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.fields = function(buffer, offset, packet, parent, disconnection_instruction_occurrence_index)
  local index = offset

  -- Implicit Disconnection Instruction Occurrence Index
  if disconnection_instruction_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_occurrence_index, disconnection_instruction_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- Disconnection Instruction Note Cancel Quotes Only Q Quotes Only: Cancellation Type
  index, disconnection_instruction_note_cancel_quotes_only_q_quotes_only = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_note_cancel_quotes_only_q_quotes_only.dissect(buffer, index, packet, parent)

  -- Active Y On N Off: YesNoFlag
  index, active_y_on_n_off = box_boxoptions_solaorderentry_sail_v2_25.active_y_on_n_off.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disconnection Instruction Occurrence
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.dissect = function(buffer, offset, packet, parent, disconnection_instruction_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.fields(buffer, offset, packet, parent, disconnection_instruction_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.fields(buffer, offset, packet, parent, disconnection_instruction_occurrence_index)
  end
end

-- ***********************************************************************
-- Disconnection Instruction

box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction = {}

-- Calculate size of: Disconnection Instruction
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.size

  -- Calculate field size from count
  local disconnection_instruction_occurrence_count = buffer(offset + index - 2, 2):string()
  index = index + disconnection_instruction_occurrence_count * 10

  return index
end

-- Display: Disconnection Instruction
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disconnection Instruction
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Instructions Present In The Message: Numeric (2)
  index, number_of_instructions_present_in_the_message = box_boxoptions_solaorderentry_sail_v2_25.number_of_instructions_present_in_the_message.dissect(buffer, index, packet, parent)

  -- Repeating: Disconnection Instruction Occurrence
  for disconnection_instruction_occurrence_index = 1, number_of_instructions_present_in_the_message do
    index, disconnection_instruction_occurrence = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction_occurrence.dissect(buffer, index, packet, parent, disconnection_instruction_occurrence_index)
  end

  return index
end

-- Dissect: Disconnection Instruction
box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.disconnection_instruction, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Disconnection

box_boxoptions_solaorderentry_sail_v2_25.user_disconnection = {}

-- Size: User Disconnection
box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.size =
  box_boxoptions_solaorderentry_sail_v2_25.user_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.session_id.size

-- Display: User Disconnection
box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Disconnection
box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: User ID
  index, user_id = box_boxoptions_solaorderentry_sail_v2_25.user_id.dissect(buffer, index, packet, parent)

  -- Session Id: Session ID
  index, session_id = box_boxoptions_solaorderentry_sail_v2_25.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Disconnection
box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_disconnection, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Connection Occurrence: The guide states this block as (1 to 99 occurrences).

box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence = {}

-- Size: User Connection Occurrence
box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.size =
  box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.size

-- Display: User Connection Occurrence
box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Connection Occurrence
box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.fields = function(buffer, offset, packet, parent, user_connection_occurrence_index)
  local index = offset

  -- Implicit User Connection Occurrence Index
  if user_connection_occurrence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection_occurrence_index, user_connection_occurrence_index)
    tree.set_generated(iteration)
  end

  -- Message Types To Be Received: Message Type
  index, message_types_to_be_received = box_boxoptions_solaorderentry_sail_v2_25.message_types_to_be_received.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Connection Occurrence
box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.dissect = function(buffer, offset, packet, parent, user_connection_occurrence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection_occurrence, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.fields(buffer, offset, packet, parent, user_connection_occurrence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.fields(buffer, offset, packet, parent, user_connection_occurrence_index)
  end
end

-- ***********************************************************************
-- User Connection

box_boxoptions_solaorderentry_sail_v2_25.user_connection = {}

-- Calculate size of: User Connection
box_boxoptions_solaorderentry_sail_v2_25.user_connection.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_solaorderentry_sail_v2_25.protocol_version.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.user_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.session_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.size

  index = index + box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.size

  -- Calculate field size from count
  local user_connection_occurrence_count = buffer(offset + index - 2, 2):string()
  index = index + user_connection_occurrence_count * 2

  return index
end

-- Display: User Connection
box_boxoptions_solaorderentry_sail_v2_25.user_connection.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Connection
box_boxoptions_solaorderentry_sail_v2_25.user_connection.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Version: Protocol
  index, protocol_version = box_boxoptions_solaorderentry_sail_v2_25.protocol_version.dissect(buffer, index, packet, parent)

  -- User Id: User ID
  index, user_id = box_boxoptions_solaorderentry_sail_v2_25.user_id.dissect(buffer, index, packet, parent)

  -- Password Md 5 Encryption: Password
  index, password_md_5_encryption = box_boxoptions_solaorderentry_sail_v2_25.password_md_5_encryption.dissect(buffer, index, packet, parent)

  -- Session Id: Session ID
  index, session_id = box_boxoptions_solaorderentry_sail_v2_25.session_id.dissect(buffer, index, packet, parent)

  -- Time Hhmmss: Time
  index, time_hhmmss = box_boxoptions_solaorderentry_sail_v2_25.time_hhmmss.dissect(buffer, index, packet, parent)

  -- Exchange Message Id: Exchange Message ID
  index, exchange_message_id = box_boxoptions_solaorderentry_sail_v2_25.exchange_message_id.dissect(buffer, index, packet, parent)

  -- Inactivity Interval: Inactivity Interval
  index, inactivity_interval = box_boxoptions_solaorderentry_sail_v2_25.inactivity_interval.dissect(buffer, index, packet, parent)

  -- Number Of Message Types To Be Received: Numeric (2)
  index, number_of_message_types_to_be_received = box_boxoptions_solaorderentry_sail_v2_25.number_of_message_types_to_be_received.dissect(buffer, index, packet, parent)

  -- Repeating: User Connection Occurrence
  for user_connection_occurrence_index = 1, number_of_message_types_to_be_received do
    index, user_connection_occurrence = box_boxoptions_solaorderentry_sail_v2_25.user_connection_occurrence.dissect(buffer, index, packet, parent, user_connection_occurrence_index)
  end

  return index
end

-- Dissect: User Connection
box_boxoptions_solaorderentry_sail_v2_25.user_connection.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.user_connection, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.user_connection.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.user_connection.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.user_connection.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Firm Message: The message the header dispatches to, chosen by its message type.

box_boxoptions_solaorderentry_sail_v2_25.firm_message = {}

-- Dispatch: Firm Message
box_boxoptions_solaorderentry_sail_v2_25.firm_message.dispatch = {
  ["TC"] = box_boxoptions_solaorderentry_sail_v2_25.user_connection.dissect,
  ["TD"] = box_boxoptions_solaorderentry_sail_v2_25.user_disconnection.dissect,
  ["TA"] = box_boxoptions_solaorderentry_sail_v2_25.disconnection_instruction.dissect,
  ["TI"] = box_boxoptions_solaorderentry_sail_v2_25.heartbeat_response.dissect,
  ["BD"] = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote_data.dissect,
  ["GC"] = box_boxoptions_solaorderentry_sail_v2_25.global_cancellation.dissect,
  ["GZ"] = box_boxoptions_solaorderentry_sail_v2_25.user_global_cancellation.dissect,
  ["KQ"] = box_boxoptions_solaorderentry_sail_v2_25.directed_routed_order_rejection_and_quote.dissect,
  ["OA"] = box_boxoptions_solaorderentry_sail_v2_25.auction_entry.dissect,
  ["OD"] = box_boxoptions_solaorderentry_sail_v2_25.directed_order_acceptation.dissect,
  ["OE"] = box_boxoptions_solaorderentry_sail_v2_25.order_entry.dissect,
  ["OI"] = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_entry.dissect,
  ["OM"] = box_boxoptions_solaorderentry_sail_v2_25.order_modification.dissect,
  ["ON"] = box_boxoptions_solaorderentry_sail_v2_25.new_complex_order_instrument.dissect,
  ["OT"] = box_boxoptions_solaorderentry_sail_v2_25.complex_order_auction_entry.dissect,
  ["QP"] = box_boxoptions_solaorderentry_sail_v2_25.bulk_quote.dissect,
  ["RE"] = box_boxoptions_solaorderentry_sail_v2_25.executing_participant_connection.dissect,
  ["RF"] = box_boxoptions_solaorderentry_sail_v2_25.executing_participant_disconnection.dissect,
  ["RP"] = box_boxoptions_solaorderentry_sail_v2_25.market_maker_protection_subscription.dissect,
  ["RQ"] = box_boxoptions_solaorderentry_sail_v2_25.request_for_quote.dissect,
  ["XE"] = box_boxoptions_solaorderentry_sail_v2_25.order_cancellation.dissect,
  ["XI"] = box_boxoptions_solaorderentry_sail_v2_25.improvement_order_cancellation.dissect,
}

-- Dissect: Firm Message
box_boxoptions_solaorderentry_sail_v2_25.firm_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = box_boxoptions_solaorderentry_sail_v2_25.firm_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Incoming Header: The header on all incoming participant business messages

box_boxoptions_solaorderentry_sail_v2_25.incoming_header = {}

-- Size: Incoming Header
box_boxoptions_solaorderentry_sail_v2_25.incoming_header.size =
  box_boxoptions_solaorderentry_sail_v2_25.message_type.size + 
  box_boxoptions_solaorderentry_sail_v2_25.user_time.size + 
  box_boxoptions_solaorderentry_sail_v2_25.trader_id.size + 
  box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.size

-- Display: Incoming Header
box_boxoptions_solaorderentry_sail_v2_25.incoming_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incoming Header
box_boxoptions_solaorderentry_sail_v2_25.incoming_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: X
  index, message_type = box_boxoptions_solaorderentry_sail_v2_25.message_type.dissect(buffer, index, packet, parent)

  -- User Time: N
  index, user_time = box_boxoptions_solaorderentry_sail_v2_25.user_time.dissect(buffer, index, packet, parent)

  -- Trader Id: Trader ID
  index, trader_id = box_boxoptions_solaorderentry_sail_v2_25.trader_id.dissect(buffer, index, packet, parent)

  -- User Sequence ID: N
  index, user_sequence_id = box_boxoptions_solaorderentry_sail_v2_25.user_sequence_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incoming Header
box_boxoptions_solaorderentry_sail_v2_25.incoming_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25.fields.incoming_header, buffer(offset, 0))
    local index = box_boxoptions_solaorderentry_sail_v2_25.incoming_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_solaorderentry_sail_v2_25.incoming_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_solaorderentry_sail_v2_25.incoming_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Firm Packet: Sail message sent by the participant, framed by its length and closed by an end of
-- text

box_boxoptions_solaorderentry_sail_v2_25.firm_packet = {}

-- Verify required size of Tcp packet
box_boxoptions_solaorderentry_sail_v2_25.firm_packet.requiredsize = function(buffer)
  return buffer:len() >= box_boxoptions_solaorderentry_sail_v2_25.message_length.size + box_boxoptions_solaorderentry_sail_v2_25.incoming_header.size
end

-- Dissect Firm Packet
box_boxoptions_solaorderentry_sail_v2_25.firm_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Message Length: Endian
  index, message_length = box_boxoptions_solaorderentry_sail_v2_25.message_length.dissect(buffer, index, packet, parent)

  -- Incoming Header: Struct of 4 fields
  index, incoming_header = box_boxoptions_solaorderentry_sail_v2_25.incoming_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 24, 2):string()

  -- Firm Message: Runtime Type with 22 branches
  index = box_boxoptions_solaorderentry_sail_v2_25.firm_message.dissect(buffer, index, packet, parent, message_type)

  -- End Of Text: Binary
  index, end_of_text = box_boxoptions_solaorderentry_sail_v2_25.end_of_text.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_box_boxoptions_solaorderentry_sail_v2_25.init()
end

-- Connection roles for Box BoxOptions SolaOrderEntry Sail 2.25: Client is the initiator, Server is the acceptor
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
box_boxoptions_solaorderentry_sail_v2_25.role = function(packet, buffer)
  if omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.acceptor_port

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
    if buffer ~= nil and not box_boxoptions_solaorderentry_sail_v2_25.firm_packet.fingerprint(buffer) and box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_box_boxoptions_solaorderentry_sail_v2_25.prefs.swap_sides then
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
box_boxoptions_solaorderentry_sail_v2_25.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Box BoxOptions SolaOrderEntry Sail 2.25
function omi_box_boxoptions_solaorderentry_sail_v2_25.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_box_boxoptions_solaorderentry_sail_v2_25.name

  local role = box_boxoptions_solaorderentry_sail_v2_25.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < box_boxoptions_solaorderentry_sail_v2_25.firm_packet.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index, 4):le_uint() + 5
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 4 then
        parent:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.message_length_too_small, "Firm Packet of "..size.." bytes ends inside its Message Length")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25, buffer(index, size), omi_box_boxoptions_solaorderentry_sail_v2_25.description, "("..size.." Bytes)")
      box_boxoptions_solaorderentry_sail_v2_25.firm_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 4):le_uint() + 5
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 4 then
      parent:add_proto_expert_info(omi_box_boxoptions_solaorderentry_sail_v2_25.experts.message_length_too_small, "Exchange Packet of "..size.." bytes ends inside its Message Length")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_box_boxoptions_solaorderentry_sail_v2_25, buffer(index, size), omi_box_boxoptions_solaorderentry_sail_v2_25.description, "("..size.." Bytes)")
    box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Firm Packet: would its message dispatch accept this frame?
box_boxoptions_solaorderentry_sail_v2_25.firm_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local message_type = buffer(4, 2):string()

  -- User Connection
  if message_type == "TC" then
    return true
  end

  -- User Disconnection
  if message_type == "TD" then
    return true
  end

  -- Disconnection Instruction
  if message_type == "TA" then
    return true
  end

  -- Heartbeat Response
  if message_type == "TI" then
    return true
  end

  -- Bulk Quote Data
  if message_type == "BD" then
    return true
  end

  -- Global Cancellation
  if message_type == "GC" then
    return true
  end

  -- User Global Cancellation
  if message_type == "GZ" then
    return true
  end

  -- Directed Routed Order Rejection And Quote
  if message_type == "KQ" then
    return true
  end

  -- Auction Entry
  if message_type == "OA" then
    return true
  end

  -- Directed Order Acceptation
  if message_type == "OD" then
    return true
  end

  -- Order Entry
  if message_type == "OE" then
    return true
  end

  -- Improvement Order Entry
  if message_type == "OI" then
    return true
  end

  -- Order Modification
  if message_type == "OM" then
    return true
  end

  -- New Complex Order Instrument
  if message_type == "ON" then
    return true
  end

  -- Complex Order Auction Entry
  if message_type == "OT" then
    return true
  end

  -- Bulk Quote
  if message_type == "QP" then
    return true
  end

  -- Executing Participant Connection
  if message_type == "RE" then
    return true
  end

  -- Executing Participant Disconnection
  if message_type == "RF" then
    return true
  end

  -- Market Maker Protection Subscription
  if message_type == "RP" then
    return true
  end

  -- Request For Quote
  if message_type == "RQ" then
    return true
  end

  -- Order Cancellation
  if message_type == "XE" then
    return true
  end

  -- Improvement Order Cancellation
  if message_type == "XI" then
    return true
  end

  return false
end

-- Fingerprint of Exchange Packet: would its message dispatch accept this frame?
box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local message_type = buffer(4, 2):string()

  -- Heartbeat Question
  if message_type == "TH" then
    return true
  end

  -- Out Of Sequence
  if message_type == "TO" then
    return true
  end

  -- Technical Error Notice
  if message_type == "TE" then
    return true
  end

  -- Disconnection Instruction Acknowledgement
  if message_type == "TM" then
    return true
  end

  -- Connection Acknowledgement
  if message_type == "TK" then
    return true
  end

  -- Disconnection Acknowledgement
  if message_type == "TL" then
    return true
  end

  -- End Of Transmission
  if message_type == "TT" then
    return true
  end

  -- Error Notice
  if message_type == "ER" then
    return true
  end

  -- Bulk Quote Data Acknowledgement
  if message_type == "KD" then
    return true
  end

  -- Order Acknowledgement
  if message_type == "KE" then
    return true
  end

  -- Global Cancellation Confirmation
  if message_type == "KG" then
    return true
  end

  -- Improvement Order Acknowlegment
  if message_type == "KI" then
    return true
  end

  -- Order Modification Acknowledgement
  if message_type == "KM" then
    return true
  end

  -- New Complex Order Instrument Acknowledgement
  if message_type == "KN" then
    return true
  end

  -- Standard Acknowledgement
  if message_type == "KO" then
    return true
  end

  -- Complex Order Auction Acknowledgement
  if message_type == "KT" then
    return true
  end

  -- Auction Or Improvement Cancellation Acknowledgement
  if message_type == "KY" then
    return true
  end

  -- Order Cancellation Acknowledgement
  if message_type == "KZ" then
    return true
  end

  -- Bulk Quote Acknowledgement
  if message_type == "LA" then
    return true
  end

  -- Trader Status
  if message_type == "MU" then
    return true
  end

  -- Directed Order Cancellation Notice
  if message_type == "NC" then
    return true
  end

  -- Directed Order Notice
  if message_type == "ND" then
    return true
  end

  -- Excluded Instrument Notice
  if message_type == "NE" then
    return true
  end

  -- Group State Change
  if message_type == "NG" then
    return true
  end

  -- Leg Execution Notice
  if message_type == "NL" then
    return true
  end

  -- Cancellation Of All Quotes Notices
  if message_type == "NP" then
    return true
  end

  -- Quality Market Maker Notification
  if message_type == "NQ" then
    return true
  end

  -- Execution Notice
  if message_type == "NT" then
    return true
  end

  -- Quote Notice
  if message_type == "NU" then
    return true
  end

  -- Execution Cancellation Notice
  if message_type == "NX" then
    return true
  end

  -- Leg Execution Cancellation Notice
  if message_type == "NY" then
    return true
  end

  -- Order Cancellation Notice By System
  if message_type == "NZ" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Box BoxOptions SolaOrderEntry Sail 2.25 (Tcp)
local function omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not box_boxoptions_solaorderentry_sail_v2_25.firm_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp firm packet message dispatch
  if not box_boxoptions_solaorderentry_sail_v2_25.firm_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_box_boxoptions_solaorderentry_sail_v2_25
  omi_box_boxoptions_solaorderentry_sail_v2_25.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Box BoxOptions SolaOrderEntry Sail 2.25 (Tcp)
local function omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp exchange packet message dispatch
  if not box_boxoptions_solaorderentry_sail_v2_25.exchange_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_box_boxoptions_solaorderentry_sail_v2_25
  omi_box_boxoptions_solaorderentry_sail_v2_25.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Box BoxOptions SolaOrderEntry Sail 2.25 (Tcp): apply the heuristic of the sender's connection role
local function omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_heuristic(buffer, packet, parent)
  local role = box_boxoptions_solaorderentry_sail_v2_25.role(packet)
  local initiator = omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_initiator_heuristic
  local acceptor = omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  box_boxoptions_solaorderentry_sail_v2_25.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  box_boxoptions_solaorderentry_sail_v2_25.swap(packet)

  return false
end

-- Register Heuristics for Box BoxOptions SolaOrderEntry Sail 2.25
omi_box_boxoptions_solaorderentry_sail_v2_25:register_heuristic("tcp", omi_box_boxoptions_solaorderentry_sail_v2_25_tcp_heuristic)

-- Register Box BoxOptions SolaOrderEntry Sail 2.25 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_box_boxoptions_solaorderentry_sail_v2_25)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Box Options Market
--   Version: 2.25
--   Date: Monday, January 20, 2025
--   Specification: BOX-SAIL-Specifications-Guide-v2.25.pdf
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
