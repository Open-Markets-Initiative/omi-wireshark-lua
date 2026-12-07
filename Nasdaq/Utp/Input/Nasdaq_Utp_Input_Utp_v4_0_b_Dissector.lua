-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq Utp Input Utp 4.0.b Protocol
local omi_nasdaq_utp_input_utp_v4_0_b = Proto("Omi.Nasdaq.Utp.Input.Utp.v4.0.b", "Nasdaq Utp Input Utp 4.0.b")

-- Protocol table
local nasdaq_utp_input_utp_v4_0_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq Utp Input Utp 4.0.b Fields
omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.utp.input.utp.v4.0.b.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next sequenced message to be sent, left padded with spaces")
omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.utp.input.utp.v4.0.b.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into, left padded with spaces")
omi_nasdaq_utp_input_utp_v4_0_b.fields.action = ProtoField.new("Action", "nasdaq.utp.input.utp.v4.0.b.action", ftypes.STRING, nil, nil, nil, "Trading Action Code (H/Q/T/P)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.action_sequence = ProtoField.new("Action Sequence", "nasdaq.utp.input.utp.v4.0.b.actionsequence", ftypes.UINT32, nil, nil, nil, "Trading Action Sequence Number — per-symbol sequence")
omi_nasdaq_utp_input_utp_v4_0_b.fields.action_time_utc = ProtoField.new("Action Time", "nasdaq.utp.input.utp.v4.0.b.actiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time Action occurred (may be prior day)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.action_time = ProtoField.new("Action Time", "nasdaq.utp.input.utp.v4.0.b.actiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time Action occurred (may be prior day)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.adf_mpid_return_price_level_attachment = ProtoField.new("Adf Mpid Return Price Level Attachment", "nasdaq.utp.input.utp.v4.0.b.adfmpidreturnpricelevelattachment", ftypes.STRING, nil, nil, nil, "ADF MPID return price level attachment of the Participant Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this form.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_long = ProtoField.new("Ask Long", "nasdaq.utp.input.utp.v4.0.b.asklong", ftypes.DOUBLE, nil, nil, nil, "Ask Price (long form, implied 6 decimal precision)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_short = ProtoField.new("Ask Short", "nasdaq.utp.input.utp.v4.0.b.askshort", ftypes.DOUBLE, nil, nil, nil, "Ask Price (short form, implied 2 decimal precision)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_size_long = ProtoField.new("Ask Size Long", "nasdaq.utp.input.utp.v4.0.b.asksizelong", ftypes.UINT32, nil, nil, nil, "Ask Size (long form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_size_short = ProtoField.new("Ask Size Short", "nasdaq.utp.input.utp.v4.0.b.asksizeshort", ftypes.UINT16, nil, nil, nil, "Ask Size (short form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask = ProtoField.new("Bbo Ask", "nasdaq.utp.input.utp.v4.0.b.bboask", ftypes.DOUBLE, nil, nil, nil, "Best Ask Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_mpid = ProtoField.new("Bbo Ask Mpid", "nasdaq.utp.input.utp.v4.0.b.bboaskmpid", ftypes.STRING, nil, nil, nil, "Best Ask Market Participant")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_price = ProtoField.new("Bbo Ask Price", "nasdaq.utp.input.utp.v4.0.b.bboaskprice", ftypes.DOUBLE, nil, nil, nil, "ADF Best Protected Ask Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_size = ProtoField.new("Bbo Ask Size", "nasdaq.utp.input.utp.v4.0.b.bboasksize", ftypes.UINT32, nil, nil, nil, "Best Ask Size")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid = ProtoField.new("Bbo Bid", "nasdaq.utp.input.utp.v4.0.b.bbobid", ftypes.DOUBLE, nil, nil, nil, "Best Bid Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_mpid = ProtoField.new("Bbo Bid Mpid", "nasdaq.utp.input.utp.v4.0.b.bbobidmpid", ftypes.STRING, nil, nil, nil, "Best Bid Market Participant")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_price = ProtoField.new("Bbo Bid Price", "nasdaq.utp.input.utp.v4.0.b.bbobidprice", ftypes.DOUBLE, nil, nil, nil, "ADF Best Protected Bid Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_size = ProtoField.new("Bbo Bid Size", "nasdaq.utp.input.utp.v4.0.b.bbobidsize", ftypes.UINT32, nil, nil, nil, "Best Bid Size")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_cond = ProtoField.new("Bbo Cond", "nasdaq.utp.input.utp.v4.0.b.bbocond", ftypes.STRING, nil, nil, nil, "BBO Quote Condition")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_indicator = ProtoField.new("Bbo Indicator", "nasdaq.utp.input.utp.v4.0.b.bboindicator", ftypes.STRING, nil, nil, nil, "FINRA BBO Indicator")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_long = ProtoField.new("Bid Long", "nasdaq.utp.input.utp.v4.0.b.bidlong", ftypes.DOUBLE, nil, nil, nil, "Bid Price (long form, implied 6 decimal precision)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_short = ProtoField.new("Bid Short", "nasdaq.utp.input.utp.v4.0.b.bidshort", ftypes.DOUBLE, nil, nil, nil, "Bid Price (short form, implied 2 decimal precision)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_size_long = ProtoField.new("Bid Size Long", "nasdaq.utp.input.utp.v4.0.b.bidsizelong", ftypes.UINT32, nil, nil, nil, "Bid Size (long form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_size_short = ProtoField.new("Bid Size Short", "nasdaq.utp.input.utp.v4.0.b.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Bid Size (short form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.cancel_type = ProtoField.new("Cancel Type", "nasdaq.utp.input.utp.v4.0.b.canceltype", ftypes.STRING, nil, nil, nil, "Trade Cancellation Type (C=Cancel, E=Error)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.utp.input.utp.v4.0.b.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying the SoupBinTCP packet type sent by the client")
omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_down_price = ProtoField.new("Collar Down Price", "nasdaq.utp.input.utp.v4.0.b.collardownprice", ftypes.DOUBLE)
omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_extension = ProtoField.new("Collar Extension", "nasdaq.utp.input.utp.v4.0.b.collarextension", ftypes.STRING, nil, nil, nil, "Collar Extension Indicator")
omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_reference_price = ProtoField.new("Collar Reference Price", "nasdaq.utp.input.utp.v4.0.b.collarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used to set collar")
omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_up_price = ProtoField.new("Collar Up Price", "nasdaq.utp.input.utp.v4.0.b.collarupprice", ftypes.DOUBLE)
omi_nasdaq_utp_input_utp_v4_0_b.fields.cond = ProtoField.new("Cond", "nasdaq.utp.input.utp.v4.0.b.cond", ftypes.STRING, nil, nil, nil, "Quote Condition code")
omi_nasdaq_utp_input_utp_v4_0_b.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.utp.input.utp.v4.0.b.debugtext", ftypes.STRING, nil, nil, nil, "Free-form human-readable text")
omi_nasdaq_utp_input_utp_v4_0_b.fields.feed_sequence = ProtoField.new("Feed Sequence", "nasdaq.utp.input.utp.v4.0.b.feedsequence", ftypes.UINT64, nil, nil, nil, "Message Sequence Number, consecutive positive integers starting at 1")
omi_nasdaq_utp_input_utp_v4_0_b.fields.first_security = ProtoField.new("First Security", "nasdaq.utp.input.utp.v4.0.b.firstsecurity", ftypes.STRING, nil, nil, nil, "First Security symbol in range")
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_administrative_messages_message = ProtoField.new("Inbound Administrative Messages Message", "nasdaq.utp.input.utp.v4.0.b.inboundadministrativemessagesmessage", ftypes.STRING, nil, nil, nil, "Inbound Administrative Messages Participant→ Sip")
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_administrative_messages_message_type = ProtoField.new("Inbound Administrative Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.inboundadministrativemessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_control_messages_message = ProtoField.new("Inbound Control Messages Message", "nasdaq.utp.input.utp.v4.0.b.inboundcontrolmessagesmessage", ftypes.STRING, nil, nil, nil, "Inbound Control Messages Participant→ Sip— Sequence And Symbol State Inquiries")
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_control_messages_message_type = ProtoField.new("Inbound Control Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.inboundcontrolmessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_quote_messages_message = ProtoField.new("Inbound Quote Messages Message", "nasdaq.utp.input.utp.v4.0.b.inboundquotemessagesmessage", ftypes.STRING, nil, nil, nil, "Inbound Quote Messages Participant→ Sip Quote Line Only Message Category Q Uppercase")
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_quote_messages_message_type = ProtoField.new("Inbound Quote Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.inboundquotemessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_trade_messages_message = ProtoField.new("Inbound Trade Messages Message", "nasdaq.utp.input.utp.v4.0.b.inboundtrademessagesmessage", ftypes.STRING, nil, nil, nil, "Inbound Trade Messages Participant→ Sip Trade Line Only Message Category T Uppercase")
omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_trade_messages_message_type = ProtoField.new("Inbound Trade Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.inboundtrademessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.last_security = ProtoField.new("Last Security", "nasdaq.utp.input.utp.v4.0.b.lastsecurity", ftypes.STRING, nil, nil, nil, "Last Security symbol in range")
omi_nasdaq_utp_input_utp_v4_0_b.fields.long_form_return_price_level_attachment = ProtoField.new("Long Form Return Price Level Attachment", "nasdaq.utp.input.utp.v4.0.b.longformreturnpricelevelattachment", ftypes.STRING, nil, nil, nil, "Long-form return price level attachment of the Participant Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this form.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.message_category = ProtoField.new("Message Category", "nasdaq.utp.input.utp.v4.0.b.messagecategory", ftypes.STRING, nil, nil, nil, "UTP message category. Uppercase letters (A/C/Q/T) denote inbound messages (Participant → SIP); lowercase letters (a/c) denote return messages (SIP → Participant)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.mpid = ProtoField.new("Mpid", "nasdaq.utp.input.utp.v4.0.b.mpid", ftypes.STRING, nil, nil, nil, "FINRA Market Participant identifier")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_price = ProtoField.new("New Price", "nasdaq.utp.input.utp.v4.0.b.newprice", ftypes.DOUBLE, nil, nil, nil, "Trade Price (new)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_ssday = ProtoField.new("New Ssday", "nasdaq.utp.input.utp.v4.0.b.newssday", ftypes.UINT16, nil, nil, nil, "Seller Sales Day (new)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_trcond = ProtoField.new("New Trcond", "nasdaq.utp.input.utp.v4.0.b.newtrcond", ftypes.STRING, nil, nil, nil, "Sale Condition (new)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_tt_exempt = ProtoField.new("New Tt Exempt", "nasdaq.utp.input.utp.v4.0.b.newttexempt", ftypes.STRING, nil, nil, nil, "Trade Through Exempt Flag (new)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_volume = ProtoField.new("New Volume", "nasdaq.utp.input.utp.v4.0.b.newvolume", ftypes.UINT32, nil, nil, nil, "Trade volume (new)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.new_volume_fractional = ProtoField.new("New Volume Fractional", "nasdaq.utp.input.utp.v4.0.b.newvolumefractional", ftypes.DOUBLE, nil, nil, nil, "Corrected Trade volume (implied 6 decimals)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.next_action_sequence = ProtoField.new("Next Action Sequence", "nasdaq.utp.input.utp.v4.0.b.nextactionsequence", ftypes.UINT32, nil, nil, nil, "Next Expected Action Sequence")
omi_nasdaq_utp_input_utp_v4_0_b.fields.next_trade_id = ProtoField.new("Next Trade Id", "nasdaq.utp.input.utp.v4.0.b.nexttradeid", ftypes.UINT32, nil, nil, nil, "Next Expected Trade Id (0 for Quote lines)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_adf_form_attachment = ProtoField.new("Odd Lot Ask Adf Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotaskadfformattachment", ftypes.STRING, nil, nil, nil, "ADF-form Odd Lot Quote Attachment for the ask side, including FINRA mpid attribution. Repeats olAskLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_long_form_attachment = ProtoField.new("Odd Lot Ask Long Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotasklongformattachment", ftypes.STRING, nil, nil, nil, "Long-form Odd Lot Quote Attachment for the ask side. Repeats olAskLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_short_form_attachment = ProtoField.new("Odd Lot Ask Short Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotaskshortformattachment", ftypes.STRING, nil, nil, nil, "Short-form Odd Lot Quote Attachment for the ask side. Repeats olAskLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_adf_form_attachment = ProtoField.new("Odd Lot Bid Adf Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotbidadfformattachment", ftypes.STRING, nil, nil, nil, "ADF-form Odd Lot Quote Attachment for the bid side, including FINRA mpid attribution. Repeats olBidLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_long_form_attachment = ProtoField.new("Odd Lot Bid Long Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotbidlongformattachment", ftypes.STRING, nil, nil, nil, "Long-form Odd Lot Quote Attachment for the bid side. Repeats olBidLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_short_form_attachment = ProtoField.new("Odd Lot Bid Short Form Attachment", "nasdaq.utp.input.utp.v4.0.b.oddlotbidshortformattachment", ftypes.STRING, nil, nil, nil, "Short-form Odd Lot Quote Attachment for the bid side. Repeats olBidLevelCount times.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_ask_level_count = ProtoField.new("Ol Ask Level Count", "nasdaq.utp.input.utp.v4.0.b.olasklevelcount", ftypes.UINT16, nil, nil, nil, "Number of Odd Lot Ask Levels Attached")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_attachmen_type = ProtoField.new("Ol Attachmen Type", "nasdaq.utp.input.utp.v4.0.b.olattachmentype", ftypes.STRING, nil, nil, nil, "Odd Lot Attachment Type (2=Short form, 3=Long form, 5=ADF MPID form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_attachment_count = ProtoField.new("Ol Attachment Count", "nasdaq.utp.input.utp.v4.0.b.olattachmentcount", ftypes.UINT16, nil, nil, nil, "Number of Odd Lot Price Level Attachments that follow")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_bid_level_count = ProtoField.new("Ol Bid Level Count", "nasdaq.utp.input.utp.v4.0.b.olbidlevelcount", ftypes.UINT16, nil, nil, nil, "Number of Odd Lot Bid Levels Attached")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_price_long = ProtoField.new("Ol Price Long", "nasdaq.utp.input.utp.v4.0.b.olpricelong", ftypes.DOUBLE, nil, nil, nil, "olPrice")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_price_short = ProtoField.new("Ol Price Short", "nasdaq.utp.input.utp.v4.0.b.olpriceshort", ftypes.DOUBLE, nil, nil, nil, "olPrice")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_side = ProtoField.new("Ol Side", "nasdaq.utp.input.utp.v4.0.b.olside", ftypes.STRING, nil, nil, nil, "olSide")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_size = ProtoField.new("Ol Size", "nasdaq.utp.input.utp.v4.0.b.olsize", ftypes.UINT16, nil, nil, nil, "olSize")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig = ProtoField.new("Orig", "nasdaq.utp.input.utp.v4.0.b.orig", ftypes.STRING, nil, nil, nil, "Originating Participant")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_price = ProtoField.new("Orig Price", "nasdaq.utp.input.utp.v4.0.b.origprice", ftypes.DOUBLE, nil, nil, nil, "Original Trade Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_side = ProtoField.new("Orig Side", "nasdaq.utp.input.utp.v4.0.b.origside", ftypes.STRING, nil, nil, nil, "Original Side of execution")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_ssday = ProtoField.new("Orig Ssday", "nasdaq.utp.input.utp.v4.0.b.origssday", ftypes.UINT16, nil, nil, nil, "Original Seller Sales Day")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_trade_id = ProtoField.new("Orig Trade Id", "nasdaq.utp.input.utp.v4.0.b.origtradeid", ftypes.UINT32, nil, nil, nil, "Original Trade Id of trade being acted on")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_trcond = ProtoField.new("Orig Trcond", "nasdaq.utp.input.utp.v4.0.b.origtrcond", ftypes.STRING, nil, nil, nil, "Original Sale Condition")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_tt_exempt = ProtoField.new("Orig Tt Exempt", "nasdaq.utp.input.utp.v4.0.b.origttexempt", ftypes.STRING, nil, nil, nil, "Original Trade Through Exempt Flag")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_volume = ProtoField.new("Orig Volume", "nasdaq.utp.input.utp.v4.0.b.origvolume", ftypes.UINT32, nil, nil, nil, "Original Trade Volume")
omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_volume_fractional = ProtoField.new("Orig Volume Fractional", "nasdaq.utp.input.utp.v4.0.b.origvolumefractional", ftypes.DOUBLE, nil, nil, nil, "Original Trade Volume (implied 6 decimals)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.utp.input.utp.v4.0.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the SoupBinTCP packet not including this field")
omi_nasdaq_utp_input_utp_v4_0_b.fields.part_token = ProtoField.new("Part Token", "nasdaq.utp.input.utp.v4.0.b.parttoken", ftypes.UINT64, nil, nil, nil, "Participant Token, pass-through value")
omi_nasdaq_utp_input_utp_v4_0_b.fields.password = ProtoField.new("Password", "nasdaq.utp.input.utp.v4.0.b.password", ftypes.STRING, nil, nil, nil, "The SoupBinTCP login password, padded on the right with spaces")
omi_nasdaq_utp_input_utp_v4_0_b.fields.price = ProtoField.new("Price", "nasdaq.utp.input.utp.v4.0.b.price", ftypes.DOUBLE, nil, nil, nil, "Trade Price")
omi_nasdaq_utp_input_utp_v4_0_b.fields.reason = ProtoField.new("Reason", "nasdaq.utp.input.utp.v4.0.b.reason", ftypes.STRING, nil, nil, nil, "Reason for the Trading Action")
omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_code = ProtoField.new("Reject Code", "nasdaq.utp.input.utp.v4.0.b.rejectcode", ftypes.UINT16, nil, nil, nil, "Error Code for the First Diagnosed Error")
omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.utp.input.utp.v4.0.b.rejectreasoncode", ftypes.STRING, nil, nil, nil, "One-byte code indicating why the login was rejected")
omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.utp.input.utp.v4.0.b.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "The next sequence number in ASCII the client wants to receive, or 0 for the most recently generated message")
omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.utp.input.utp.v4.0.b.requestedsession", ftypes.STRING, nil, nil, nil, "The requested session ID, or all spaces to log into the currently active session")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_administrative_messages_message = ProtoField.new("Return Administrative Messages Message", "nasdaq.utp.input.utp.v4.0.b.returnadministrativemessagesmessage", ftypes.STRING, nil, nil, nil, "Return Administrative Messages Sip→ Participant Message Category A Lowercase")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_administrative_messages_message_type = ProtoField.new("Return Administrative Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.returnadministrativemessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_control_messages_message = ProtoField.new("Return Control Messages Message", "nasdaq.utp.input.utp.v4.0.b.returncontrolmessagesmessage", ftypes.STRING, nil, nil, nil, "Return Control Messages Sip→ Participant Message Category C Lowercase")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_control_messages_message_type = ProtoField.new("Return Control Messages Message Type", "nasdaq.utp.input.utp.v4.0.b.returncontrolmessagesmessagetype", ftypes.STRING)
omi_nasdaq_utp_input_utp_v4_0_b.fields.reversal = ProtoField.new("Reversal", "nasdaq.utp.input.utp.v4.0.b.reversal", ftypes.STRING, nil, nil, nil, "Reversal Indicator (Y/N)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.rii = ProtoField.new("Rii", "nasdaq.utp.input.utp.v4.0.b.rii", ftypes.STRING, nil, nil, nil, "Retail Interest Indicator code")
omi_nasdaq_utp_input_utp_v4_0_b.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.utp.input.utp.v4.0.b.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying the SoupBinTCP packet type sent by the server")
omi_nasdaq_utp_input_utp_v4_0_b.fields.short_form_return_price_level_attachment = ProtoField.new("Short Form Return Price Level Attachment", "nasdaq.utp.input.utp.v4.0.b.shortformreturnpricelevelattachment", ftypes.STRING, nil, nil, nil, "Short-form return price level attachment of the Participant Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this form.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.side = ProtoField.new("Side", "nasdaq.utp.input.utp.v4.0.b.side", ftypes.STRING, nil, nil, nil, "Side of execution")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_state = ProtoField.new("Sip State", "nasdaq.utp.input.utp.v4.0.b.sipstate", ftypes.STRING, nil, nil, nil, "Present SIP State (N=Before SOD, S=After SOD, E=After EOD)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_time_utc = ProtoField.new("Sip Time", "nasdaq.utp.input.utp.v4.0.b.siptime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "SIP Timestamp")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_time = ProtoField.new("Sip Time", "nasdaq.utp.input.utp.v4.0.b.siptime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "SIP Timestamp")
omi_nasdaq_utp_input_utp_v4_0_b.fields.ssday = ProtoField.new("Ssday", "nasdaq.utp.input.utp.v4.0.b.ssday", ftypes.UINT16, nil, nil, nil, "Seller Sales Day")
omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_long = ProtoField.new("Symbol Long", "nasdaq.utp.input.utp.v4.0.b.symbollong", ftypes.STRING, nil, nil, nil, "Security Identifier (long form)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_short = ProtoField.new("Symbol Short", "nasdaq.utp.input.utp.v4.0.b.symbolshort", ftypes.STRING, nil, nil, nil, "Security Identifier (short form, 5 chars)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state = ProtoField.new("Symbol State", "nasdaq.utp.input.utp.v4.0.b.symbolstate", ftypes.STRING, nil, nil, nil, "Symbol Trading Status (H=Halt, Q=Quotation, T=Trading, P=Volatility Pause)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.syntax_violation = ProtoField.new("Syntax Violation", "nasdaq.utp.input.utp.v4.0.b.syntaxviolation", ftypes.STRING, nil, nil, nil, "Syntax Violation Flag (Y/N)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.text = ProtoField.new("Text", "nasdaq.utp.input.utp.v4.0.b.text", ftypes.STRING, nil, nil, nil, "Text body (length contained in textLen, max 300)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.text_len = ProtoField.new("Text Len", "nasdaq.utp.input.utp.v4.0.b.textlen", ftypes.UINT16, nil, nil, nil, "Text Length")
omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "nasdaq.utp.input.utp.v4.0.b.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Participant-provided timestamp, nanoseconds since Epoch")
omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_1 = ProtoField.new("Timestamp 1", "nasdaq.utp.input.utp.v4.0.b.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Participant-provided timestamp, nanoseconds since Epoch")
omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "nasdaq.utp.input.utp.v4.0.b.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "FINRA-provided timestamp")
omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_2 = ProtoField.new("Timestamp 2", "nasdaq.utp.input.utp.v4.0.b.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "FINRA-provided timestamp")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_id = ProtoField.new("Trade Id", "nasdaq.utp.input.utp.v4.0.b.tradeid", ftypes.UINT32, nil, nil, nil, "Trade Identifier — per-symbol sequence starting at 1")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_time_utc = ProtoField.new("Trade Time", "nasdaq.utp.input.utp.v4.0.b.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of trade (may be prior day, nanoseconds since Epoch)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_time = ProtoField.new("Trade Time", "nasdaq.utp.input.utp.v4.0.b.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of trade (may be prior day, nanoseconds since Epoch)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trcond = ProtoField.new("Trcond", "nasdaq.utp.input.utp.v4.0.b.trcond", ftypes.STRING, nil, nil, nil, "Sale Condition (4-byte positional)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.tt_exempt = ProtoField.new("Tt Exempt", "nasdaq.utp.input.utp.v4.0.b.ttexempt", ftypes.STRING, nil, nil, nil, "Trade Through Exempt Flag")
omi_nasdaq_utp_input_utp_v4_0_b.fields.username = ProtoField.new("Username", "nasdaq.utp.input.utp.v4.0.b.username", ftypes.STRING, nil, nil, nil, "The SoupBinTCP login username, padded on the right with spaces")
omi_nasdaq_utp_input_utp_v4_0_b.fields.version = ProtoField.new("Version", "nasdaq.utp.input.utp.v4.0.b.version", ftypes.STRING, nil, nil, nil, "UTP Participant Input protocol version, a one-byte alpha field (\"1\")")
omi_nasdaq_utp_input_utp_v4_0_b.fields.volume = ProtoField.new("Volume", "nasdaq.utp.input.utp.v4.0.b.volume", ftypes.UINT32, nil, nil, nil, "Trade Volume")
omi_nasdaq_utp_input_utp_v4_0_b.fields.volume_fractional = ProtoField.new("Volume Fractional", "nasdaq.utp.input.utp.v4.0.b.volumefractional", ftypes.DOUBLE, nil, nil, nil, "Trade Volume (implied 6 decimals)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.warning_code = ProtoField.new("Warning Code", "nasdaq.utp.input.utp.v4.0.b.warningcode", ftypes.UINT16, nil, nil, nil, "Warning Code (typically 101 for excess odd-lot levels)")

-- Nasdaq Utp Input Utp 4.0.b Framing
omi_nasdaq_utp_input_utp_v4_0_b.fields.client_packet = ProtoField.new("Packet", "nasdaq.utp.input.utp.v4.0.b.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP packet carrying UTP Participant Input messages sent by the client")
omi_nasdaq_utp_input_utp_v4_0_b.fields.client_tcp_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.utp.input.utp.v4.0.b.clienttcppacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_utp_input_utp_v4_0_b.fields.message_header = ProtoField.new("Message Header", "nasdaq.utp.input.utp.v4.0.b.messageheader", ftypes.STRING, nil, nil, nil, "UTP Participant Input message header — fixed Version + Message Category prefix common to inbound and return messages")
omi_nasdaq_utp_input_utp_v4_0_b.fields.server_packet = ProtoField.new("Packet", "nasdaq.utp.input.utp.v4.0.b.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP packet carrying UTP Participant Input messages sent by the server")
omi_nasdaq_utp_input_utp_v4_0_b.fields.server_tcp_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.utp.input.utp.v4.0.b.servertcppacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")

-- Nasdaq Utp Input 4.0.b Application Messages
omi_nasdaq_utp_input_utp_v4_0_b.fields.as_of_trade_report_message = ProtoField.new("As Of Trade Report Message", "nasdaq.utp.input.utp.v4.0.b.asoftradereportmessage", ftypes.STRING, nil, nil, nil, "As/Of Trade Report Message (TH). Reports a trade from a prior session date.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.auction_collar_message = ProtoField.new("Auction Collar Message", "nasdaq.utp.input.utp.v4.0.b.auctioncollarmessage", ftypes.STRING, nil, nil, nil, "Auction Collar Message (AE). Listing market provides new Price Protection Limits used during LULD trading pauses (and during extended operational hours).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.end_of_day_message = ProtoField.new("End Of Day Message", "nasdaq.utp.input.utp.v4.0.b.endofdaymessage", ftypes.STRING, nil, nil, nil, "End Of Day Message (cF). SIP signals it has no further data or control messages for the day and is shutting down.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.end_of_participant_reporting_message = ProtoField.new("End Of Participant Reporting Message", "nasdaq.utp.input.utp.v4.0.b.endofparticipantreportingmessage", ftypes.STRING, nil, nil, nil, "End Of Participant Reporting Message (CG). Participant signals it has finished reporting for the session.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_combined_quote_message_long_form_message = ProtoField.new("Exchange Combined Quote Message Long Form Message", "nasdaq.utp.input.utp.v4.0.b.exchangecombinedquotemessagelongformmessage", ftypes.STRING, nil, nil, nil, "Long-format Exchange Combined Quotation Message (QK).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_combined_quote_message_short_form_message = ProtoField.new("Exchange Combined Quote Message Short Form Message", "nasdaq.utp.input.utp.v4.0.b.exchangecombinedquotemessageshortformmessage", ftypes.STRING, nil, nil, nil, "Short-format Exchange Combined Quotation Message (QP).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_odd_lot_quote_message_long_form_message = ProtoField.new("Exchange Odd Lot Quote Message Long Form Message", "nasdaq.utp.input.utp.v4.0.b.exchangeoddlotquotemessagelongformmessage", ftypes.STRING, nil, nil, nil, "Long-format Exchange Odd-Lot Message (QJ).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_odd_lot_quote_message_short_form_message = ProtoField.new("Exchange Odd Lot Quote Message Short Form Message", "nasdaq.utp.input.utp.v4.0.b.exchangeoddlotquotemessageshortformmessage", ftypes.STRING, nil, nil, nil, "Short-format Exchange Odd-Lot Message (QO). Carries odd-lot price levels via repeating Short-Form Odd Lot Quote Attachments.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_adf_combined_quote_message_with_bbo = ProtoField.new("Finra Adf Combined Quote Message With Bbo", "nasdaq.utp.input.utp.v4.0.b.finraadfcombinedquotemessagewithbbo", ftypes.STRING, nil, nil, nil, "FINRA ADF Combined Quote Message with BBO (QR).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_adf_odd_lot_quotation_message = ProtoField.new("Finra Adf Odd Lot Quotation Message", "nasdaq.utp.input.utp.v4.0.b.finraadfoddlotquotationmessage", ftypes.STRING, nil, nil, nil, "ADF Odd Lot Quotation Message (QH).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_protected_quote_message_with_bbo_info_message = ProtoField.new("Finra Protected Quote Message With Bbo Info Message", "nasdaq.utp.input.utp.v4.0.b.finraprotectedquotemessagewithbboinfomessage", ftypes.STRING, nil, nil, nil, "FINRA BBO Quote Message w BBO Info (QG).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_protected_quote_message_without_bbo_info_message = ProtoField.new("Finra Protected Quote Message Without Bbo Info Message", "nasdaq.utp.input.utp.v4.0.b.finraprotectedquotemessagewithoutbboinfomessage", ftypes.STRING, nil, nil, nil, "FINRA BBO Quote Message without BBO Info (QF).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_as_of_trade_report_message = ProtoField.new("Fractional As Of Trade Report Message", "nasdaq.utp.input.utp.v4.0.b.fractionalasoftradereportmessage", ftypes.STRING, nil, nil, nil, "Fractional As/Of Trade Report Message (TQ).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_regular_trade_report_message = ProtoField.new("Fractional Regular Trade Report Message", "nasdaq.utp.input.utp.v4.0.b.fractionalregulartradereportmessage", ftypes.STRING, nil, nil, nil, "Fractional Regular Trade Report Message (TK). Last sale report with implied 6-decimal fractional volume.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_trade_cancel_error_message = ProtoField.new("Fractional Trade Cancel Error Message", "nasdaq.utp.input.utp.v4.0.b.fractionaltradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Fractional Trade Cancel/Error Message (TO).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_trade_correction_message = ProtoField.new("Fractional Trade Correction Message", "nasdaq.utp.input.utp.v4.0.b.fractionaltradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Fractional Trade Correction Message (TP).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.general_administrative_message = ProtoField.new("General Administrative Message", "nasdaq.utp.input.utp.v4.0.b.generaladministrativemessage", ftypes.STRING, nil, nil, nil, "General Administrative Message (AA). Delivers free-form text information that does not fit other admin categories. Variable-length text field with length in textLen.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.market_center_mass_trading_action_message = ProtoField.new("Market Center Mass Trading Action Message", "nasdaq.utp.input.utp.v4.0.b.marketcentermasstradingactionmessage", ftypes.STRING, nil, nil, nil, "Market Center Mass Trading Action Message (AU). Applies action across a range of securities. No acknowledgement is returned.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.market_center_trading_action_message = ProtoField.new("Market Center Trading Action Message", "nasdaq.utp.input.utp.v4.0.b.marketcentertradingactionmessage", ftypes.STRING, nil, nil, nil, "Market Center Trading Action Message (AJ). Participant-specific trading halt on the participant's own market only.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.market_closed_message = ProtoField.new("Market Closed Message", "nasdaq.utp.input.utp.v4.0.b.marketclosedmessage", ftypes.STRING, nil, nil, nil, "Market Closed Message (AY). Indicates the trading session is ready to close.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.market_open_message = ProtoField.new("Market Open Message", "nasdaq.utp.input.utp.v4.0.b.marketopenmessage", ftypes.STRING, nil, nil, nil, "Market Open Message (AX). Indicates participant quotes should be marked as opened.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.opening_reference_midpoint_price_message = ProtoField.new("Opening Reference Midpoint Price Message", "nasdaq.utp.input.utp.v4.0.b.openingreferencemidpointpricemessage", ftypes.STRING, nil, nil, nil, "Opening Reference Midpoint Price Message (AM). Listing market provides midpoint reference price for LULD calculations.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.participant_input_warning_message = ProtoField.new("Participant Input Warning Message", "nasdaq.utp.input.utp.v4.0.b.participantinputwarningmessage", ftypes.STRING, nil, nil, nil, "Participant Input Warning Message (aW). Sent when an inbound quote message would exceed odd-lot price-level limits. Carries the unprocessed price levels as an array of olAttachmentCount attachments whose form is selected by olAttachmenType (2=Short, 3=Long, 5=ADF MPID).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.protected_exchange_quote_message_long_form_message = ProtoField.new("Protected Exchange Quote Message Long Form Message", "nasdaq.utp.input.utp.v4.0.b.protectedexchangequotemessagelongformmessage", ftypes.STRING, nil, nil, nil, "Long-format Exchange Quotation Message (QL).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.protected_exchange_quote_message_short_form_message = ProtoField.new("Protected Exchange Quote Message Short Form Message", "nasdaq.utp.input.utp.v4.0.b.protectedexchangequotemessageshortformmessage", ftypes.STRING, nil, nil, nil, "Short-format Exchange Quotation Message (QQ). Transmits Bid and Ask price and size from an Exchange to the SIP.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.utp.input.utp.v4.0.b.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Reg SHO Short Sale Price Test Restricted Indicator Message (AV). Notifies that a security has breached the short sale price test threshold.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.regular_trade_report_message = ProtoField.new("Regular Trade Report Message", "nasdaq.utp.input.utp.v4.0.b.regulartradereportmessage", ftypes.STRING, nil, nil, nil, "Regular Trade Report Message (TE). Carries whole-share last sale reports from an Exchange to the SIP.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_message = ProtoField.new("Reject Message", "nasdaq.utp.input.utp.v4.0.b.rejectmessage", ftypes.STRING, nil, nil, nil, "Reject Message (aR). SIP returns this message when an inbound message is rejected. syntaxViolation 'Y' indicates a syntax error and the port will be disconnected.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_general_administrative_message = ProtoField.new("Return General Administrative Message", "nasdaq.utp.input.utp.v4.0.b.returngeneraladministrativemessage", ftypes.STRING, nil, nil, nil, "Return General Administrative Message (aA). SIP returns free-form text to the participant. Originator Id is SU.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_center_trading_action_acknowledgement_message = ProtoField.new("Return Market Center Trading Action Acknowledgement Message", "nasdaq.utp.input.utp.v4.0.b.returnmarketcentertradingactionacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Market Center Trading Action Acknowledgement Message (aJ). Acknowledges a Market Center Trading Action (AJ).")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_closed_message = ProtoField.new("Return Market Closed Message", "nasdaq.utp.input.utp.v4.0.b.returnmarketclosedmessage", ftypes.STRING, nil, nil, nil, "Return Market Closed Message (aY). SIP confirms market is closed.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_open_message = ProtoField.new("Return Market Open Message", "nasdaq.utp.input.utp.v4.0.b.returnmarketopenmessage", ftypes.STRING, nil, nil, nil, "Return Market Open Message (aX). SIP confirms market is open.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_acknowledgement_message = ProtoField.new("Sequence Acknowledgement Message", "nasdaq.utp.input.utp.v4.0.b.sequenceacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Sequence Acknowledgement Message (aK). SIP positively acknowledges receipt of an inbound message when the port is configured for acknowledgements.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_inquiry_message = ProtoField.new("Sequence Inquiry Message", "nasdaq.utp.input.utp.v4.0.b.sequenceinquirymessage", ftypes.STRING, nil, nil, nil, "Sequence Inquiry Message (CC). Participant requests current expected sequence number from SIP.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_inquiry_response_message = ProtoField.new("Sequence Inquiry Response Message", "nasdaq.utp.input.utp.v4.0.b.sequenceinquiryresponsemessage", ftypes.STRING, nil, nil, nil, "Sequence Inquiry Response Message (cC). Sent unsequenced in response to a CC inquiry. Carries the next expected feedSequence, last partToken received, and the present SIP state.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.utp.input.utp.v4.0.b.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Sequenced Data Packet wrapping a UTP Participant Input application message")
omi_nasdaq_utp_input_utp_v4_0_b.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "nasdaq.utp.input.utp.v4.0.b.startofdaymessage", ftypes.STRING, nil, nil, nil, "Start Of Day Message (cE). SIP signals it is open and ready to receive messages from participants.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state_inquiry_message = ProtoField.new("Symbol State Inquiry Message", "nasdaq.utp.input.utp.v4.0.b.symbolstateinquirymessage", ftypes.STRING, nil, nil, nil, "Symbol State Inquiry Message (CS). Participant requests current per-symbol state from SIP.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state_inquiry_response_message = ProtoField.new("Symbol State Inquiry Response Message", "nasdaq.utp.input.utp.v4.0.b.symbolstateinquiryresponsemessage", ftypes.STRING, nil, nil, nil, "Symbol State Inquiry Response Message (cS). Sent unsequenced in response to a CS inquiry. Carries next expected tradeId, next actionSequence, and the symbolState.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.t_1_adjusted_closing_price_message = ProtoField.new("T 1 Adjusted Closing Price Message", "nasdaq.utp.input.utp.v4.0.b.t1adjustedclosingpricemessage", ftypes.STRING, nil, nil, nil, "T1 Adjusted Closing Price Message (AN). Listing market provides closing price for LULD calculations.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "nasdaq.utp.input.utp.v4.0.b.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Trade Cancel/Error Message (TI). Cancels or errors a previously delivered trade.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.utp.input.utp.v4.0.b.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Trade Correction Message (TJ). Corrects a previously delivered trade with new values.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.trading_action_message = ProtoField.new("Trading Action Message", "nasdaq.utp.input.utp.v4.0.b.tradingactionmessage", ftypes.STRING, nil, nil, nil, "Trading Action Message (AO). Listing market notifies SIP of halts and other trading state events.")
omi_nasdaq_utp_input_utp_v4_0_b.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.utp.input.utp.v4.0.b.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Unsequenced Data Packet wrapping a UTP Participant Input inquiry message")

-- Nasdaq Utp Input 4.0.b Session Messages
omi_nasdaq_utp_input_utp_v4_0_b.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.utp.input.utp.v4.0.b.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP Client Heartbeat Packet")
omi_nasdaq_utp_input_utp_v4_0_b.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.utp.input.utp.v4.0.b.debugpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Debug Packet (free-form text)")
omi_nasdaq_utp_input_utp_v4_0_b.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.utp.input.utp.v4.0.b.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP End of Session Packet")
omi_nasdaq_utp_input_utp_v4_0_b.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.utp.input.utp.v4.0.b.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Login Accepted Packet")
omi_nasdaq_utp_input_utp_v4_0_b.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.utp.input.utp.v4.0.b.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Login Rejected Packet")
omi_nasdaq_utp_input_utp_v4_0_b.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.utp.input.utp.v4.0.b.loginrequestpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Login Request Packet sent by the client to begin a session")
omi_nasdaq_utp_input_utp_v4_0_b.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.utp.input.utp.v4.0.b.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP Logout Request Packet")
omi_nasdaq_utp_input_utp_v4_0_b.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.utp.input.utp.v4.0.b.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP Server Heartbeat Packet")

-- Nasdaq Utp Input Utp 4.0.b Generated Fields
omi_nasdaq_utp_input_utp_v4_0_b.fields.adf_mpid_return_price_level_attachment_index = ProtoField.new("Adf Mpid Return Price Level Attachment Index", "nasdaq.utp.input.utp.v4.0.b.adfmpidreturnpricelevelattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.long_form_return_price_level_attachment_index = ProtoField.new("Long Form Return Price Level Attachment Index", "nasdaq.utp.input.utp.v4.0.b.longformreturnpricelevelattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_adf_form_attachment_index = ProtoField.new("Odd Lot Ask Adf Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotaskadfformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_long_form_attachment_index = ProtoField.new("Odd Lot Ask Long Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotasklongformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_short_form_attachment_index = ProtoField.new("Odd Lot Ask Short Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotaskshortformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_adf_form_attachment_index = ProtoField.new("Odd Lot Bid Adf Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotbidadfformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_long_form_attachment_index = ProtoField.new("Odd Lot Bid Long Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotbidlongformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_short_form_attachment_index = ProtoField.new("Odd Lot Bid Short Form Attachment Index", "nasdaq.utp.input.utp.v4.0.b.oddlotbidshortformattachmentindex", ftypes.UINT16)
omi_nasdaq_utp_input_utp_v4_0_b.fields.short_form_return_price_level_attachment_index = ProtoField.new("Short Form Return Price Level Attachment Index", "nasdaq.utp.input.utp.v4.0.b.shortformreturnpricelevelattachmentindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_utp_input_utp_v4_0_b.experts.not_a_number = ProtoExpert.new("nasdaq.utp.input.utp.v4.0.b.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_utp_input_utp_v4_0_b.experts.packet_length_too_small = ProtoExpert.new("nasdaq.utp.input.utp.v4.0.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Tcp Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq Utp Input Utp 4.0.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_utp_input_utp_v4_0_b.timestamp_format = 3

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

-- Nasdaq Utp Input Utp 4.0.b Element Dissection Options
show.repeating_groups = true
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.indexes = true

-- Register Nasdaq Utp Input Utp 4.0.b Show Options
omi_nasdaq_utp_input_utp_v4_0_b.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_utp_input_utp_v4_0_b.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nasdaq_utp_input_utp_v4_0_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_utp_input_utp_v4_0_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_headers then
    show.headers = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_headers
  end
  if show.repeating_groups ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_structs then
    show.structs = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_indexes then
    show.indexes = omi_nasdaq_utp_input_utp_v4_0_b.prefs.show_indexes
  end
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format ~= omi_nasdaq_utp_input_utp_v4_0_b.prefs.timestamp_format then
    nasdaq_utp_input_utp_v4_0_b.timestamp_format = omi_nasdaq_utp_input_utp_v4_0_b.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- Nasdaq Utp Input Utp 4.0.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next sequenced message to be sent,
-- left padded with spaces

nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_utp_input_utp_v4_0_b.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into, left padded with spaces

nasdaq_utp_input_utp_v4_0_b.accepted_session = {}

-- Size: Accepted Session
nasdaq_utp_input_utp_v4_0_b.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_utp_input_utp_v4_0_b.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_utp_input_utp_v4_0_b.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action: Trading Action Code (H/Q/T/P)

nasdaq_utp_input_utp_v4_0_b.action = {}

-- Size: Action
nasdaq_utp_input_utp_v4_0_b.action.size = 1

-- Parse: Action
nasdaq_utp_input_utp_v4_0_b.action.parse = TvbRange.string

-- Display: Action
nasdaq_utp_input_utp_v4_0_b.action.labels = {
  ["H"] = "Action: Trading Halt (H)",
  ["Q"] = "Action: Quotation Resumption Including Revoke Emergency Market Action (Q)",
  ["T"] = "Action: Trading Resumption (T)",
  ["P"] = "Action: Volatility Trading Pause (P)",
  ["W"] = "Action: Wipeout Quote (W)",
  ["E"] = "Action: Emergency Market Action Wipeout And Reject New Quotes (E)",
  ["O"] = "Action: Clear Odd Lot Quotes (O)",
}

nasdaq_utp_input_utp_v4_0_b.action.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
nasdaq_utp_input_utp_v4_0_b.action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.action.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.action.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action Sequence: Trading Action Sequence Number — per-symbol sequence

nasdaq_utp_input_utp_v4_0_b.action_sequence = {}

-- Size: Action Sequence
nasdaq_utp_input_utp_v4_0_b.action_sequence.size = 4

-- Parse: Action Sequence
nasdaq_utp_input_utp_v4_0_b.action_sequence.parse = TvbRange.uint

-- Display: Action Sequence
nasdaq_utp_input_utp_v4_0_b.action_sequence.display = function(value)
  return "Action Sequence: "..value
end

-- Dissect: Action Sequence
nasdaq_utp_input_utp_v4_0_b.action_sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.action_sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.action_sequence.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.action_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.action_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action Time: Time Action occurred (may be prior day)

nasdaq_utp_input_utp_v4_0_b.action_time = {}

-- Size: Action Time
nasdaq_utp_input_utp_v4_0_b.action_time.size = 8

-- Parse: Action Time
nasdaq_utp_input_utp_v4_0_b.action_time.parse = TvbRange.uint64

-- Dissect: Action Time
nasdaq_utp_input_utp_v4_0_b.action_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.action_time.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.action_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utp_input_utp_v4_0_b.fields.action_time
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format == 3 then field = omi_nasdaq_utp_input_utp_v4_0_b.fields.action_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ask Long: Ask Price (long form, implied 6 decimal precision)

nasdaq_utp_input_utp_v4_0_b.ask_long = {}

-- Size: Ask Long
nasdaq_utp_input_utp_v4_0_b.ask_long.size = 8

-- Parse: Ask Long
nasdaq_utp_input_utp_v4_0_b.ask_long.parse = TvbRange.uint64

-- Display: Ask Long
nasdaq_utp_input_utp_v4_0_b.ask_long.display = function(value)
  return "Ask Long: "..value
end

-- Translate: Ask Long
nasdaq_utp_input_utp_v4_0_b.ask_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ask Long
nasdaq_utp_input_utp_v4_0_b.ask_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ask_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.ask_long.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.ask_long.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.ask_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Short: Ask Price (short form, implied 2 decimal precision)

nasdaq_utp_input_utp_v4_0_b.ask_short = {}

-- Size: Ask Short
nasdaq_utp_input_utp_v4_0_b.ask_short.size = 2

-- Parse: Ask Short
nasdaq_utp_input_utp_v4_0_b.ask_short.parse = TvbRange.uint

-- Display: Ask Short
nasdaq_utp_input_utp_v4_0_b.ask_short.display = function(value)
  return "Ask Short: "..value
end

-- Translate: Ask Short
nasdaq_utp_input_utp_v4_0_b.ask_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Short
nasdaq_utp_input_utp_v4_0_b.ask_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ask_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.ask_short.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.ask_short.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.ask_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: Ask Size (long form)

nasdaq_utp_input_utp_v4_0_b.ask_size_long = {}

-- Size: Ask Size Long
nasdaq_utp_input_utp_v4_0_b.ask_size_long.size = 4

-- Parse: Ask Size Long
nasdaq_utp_input_utp_v4_0_b.ask_size_long.parse = TvbRange.uint

-- Display: Ask Size Long
nasdaq_utp_input_utp_v4_0_b.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ask_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ask_size_long.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Short: Ask Size (short form)

nasdaq_utp_input_utp_v4_0_b.ask_size_short = {}

-- Size: Ask Size Short
nasdaq_utp_input_utp_v4_0_b.ask_size_short.size = 2

-- Parse: Ask Size Short
nasdaq_utp_input_utp_v4_0_b.ask_size_short.parse = TvbRange.uint

-- Display: Ask Size Short
nasdaq_utp_input_utp_v4_0_b.ask_size_short.display = function(value)
  return "Ask Size Short: "..value
end

-- Dissect: Ask Size Short
nasdaq_utp_input_utp_v4_0_b.ask_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ask_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ask_size_short.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ask_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ask_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Ask: Best Ask Price

nasdaq_utp_input_utp_v4_0_b.bbo_ask = {}

-- Size: Bbo Ask
nasdaq_utp_input_utp_v4_0_b.bbo_ask.size = 8

-- Parse: Bbo Ask
nasdaq_utp_input_utp_v4_0_b.bbo_ask.parse = TvbRange.uint64

-- Display: Bbo Ask
nasdaq_utp_input_utp_v4_0_b.bbo_ask.display = function(value)
  return "Bbo Ask: "..value
end

-- Translate: Bbo Ask
nasdaq_utp_input_utp_v4_0_b.bbo_ask.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bbo Ask
nasdaq_utp_input_utp_v4_0_b.bbo_ask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_ask.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bbo_ask.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_ask.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Ask Mpid: Best Ask Market Participant

nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid = {}

-- Size: Bbo Ask Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.size = 4

-- Display: Bbo Ask Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.display = function(value)
  return "Bbo Ask Mpid: "..value
end

-- Dissect: Bbo Ask Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Ask Price: ADF Best Protected Ask Price

nasdaq_utp_input_utp_v4_0_b.bbo_ask_price = {}

-- Size: Bbo Ask Price
nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.size = 8

-- Parse: Bbo Ask Price
nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.parse = TvbRange.uint64

-- Display: Bbo Ask Price
nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.display = function(value)
  return "Bbo Ask Price: "..value
end

-- Translate: Bbo Ask Price
nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bbo Ask Price
nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Ask Size: Best Ask Size

nasdaq_utp_input_utp_v4_0_b.bbo_ask_size = {}

-- Size: Bbo Ask Size
nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.size = 4

-- Parse: Bbo Ask Size
nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.parse = TvbRange.uint

-- Display: Bbo Ask Size
nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.display = function(value)
  return "Bbo Ask Size: "..value
end

-- Dissect: Bbo Ask Size
nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Bid: Best Bid Price

nasdaq_utp_input_utp_v4_0_b.bbo_bid = {}

-- Size: Bbo Bid
nasdaq_utp_input_utp_v4_0_b.bbo_bid.size = 8

-- Parse: Bbo Bid
nasdaq_utp_input_utp_v4_0_b.bbo_bid.parse = TvbRange.uint64

-- Display: Bbo Bid
nasdaq_utp_input_utp_v4_0_b.bbo_bid.display = function(value)
  return "Bbo Bid: "..value
end

-- Translate: Bbo Bid
nasdaq_utp_input_utp_v4_0_b.bbo_bid.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bbo Bid
nasdaq_utp_input_utp_v4_0_b.bbo_bid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_bid.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bbo_bid.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_bid.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Bid Mpid: Best Bid Market Participant

nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid = {}

-- Size: Bbo Bid Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.size = 4

-- Display: Bbo Bid Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.display = function(value)
  return "Bbo Bid Mpid: "..value
end

-- Dissect: Bbo Bid Mpid
nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Bid Price: ADF Best Protected Bid Price

nasdaq_utp_input_utp_v4_0_b.bbo_bid_price = {}

-- Size: Bbo Bid Price
nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.size = 8

-- Parse: Bbo Bid Price
nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.parse = TvbRange.uint64

-- Display: Bbo Bid Price
nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.display = function(value)
  return "Bbo Bid Price: "..value
end

-- Translate: Bbo Bid Price
nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bbo Bid Price
nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Bid Size: Best Bid Size

nasdaq_utp_input_utp_v4_0_b.bbo_bid_size = {}

-- Size: Bbo Bid Size
nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.size = 4

-- Parse: Bbo Bid Size
nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.parse = TvbRange.uint

-- Display: Bbo Bid Size
nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.display = function(value)
  return "Bbo Bid Size: "..value
end

-- Dissect: Bbo Bid Size
nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Cond: BBO Quote Condition

nasdaq_utp_input_utp_v4_0_b.bbo_cond = {}

-- Size: Bbo Cond
nasdaq_utp_input_utp_v4_0_b.bbo_cond.size = 1

-- Parse: Bbo Cond
nasdaq_utp_input_utp_v4_0_b.bbo_cond.parse = TvbRange.string

-- Display: Bbo Cond
nasdaq_utp_input_utp_v4_0_b.bbo_cond.labels = {
  ["A"] = "Bbo Cond: Manual Ask Automated Bid (A)",
  ["B"] = "Bbo Cond: Manual Bid Automated Ask (B)",
  ["F"] = "Bbo Cond: Fast Trading (F)",
  ["H"] = "Bbo Cond: Manual Bid And Ask (H)",
  ["I"] = "Bbo Cond: Order Imbalance (I)",
  ["L"] = "Bbo Cond: Closed Quote (L)",
  ["N"] = "Bbo Cond: Non Firm Quote (N)",
  ["O"] = "Bbo Cond: Opening Quote Automated (O)",
  ["R"] = "Bbo Cond: Regular Two Sided Open Quote Automated (R)",
}

nasdaq_utp_input_utp_v4_0_b.bbo_cond.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.bbo_cond.labels[value] or "Bbo Cond: Unknown("..value..")"
end

-- Dissect: Bbo Cond
nasdaq_utp_input_utp_v4_0_b.bbo_cond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_cond.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_cond.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_cond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_cond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Indicator: FINRA BBO Indicator

nasdaq_utp_input_utp_v4_0_b.bbo_indicator = {}

-- Size: Bbo Indicator
nasdaq_utp_input_utp_v4_0_b.bbo_indicator.size = 1

-- Parse: Bbo Indicator
nasdaq_utp_input_utp_v4_0_b.bbo_indicator.parse = TvbRange.string

-- Display: Bbo Indicator
nasdaq_utp_input_utp_v4_0_b.bbo_indicator.labels = {
  ["A"] = "Bbo Indicator: No Finra Bbo Change (A)",
  ["B"] = "Bbo Indicator: No Finra Bbo Exists (B)",
}

nasdaq_utp_input_utp_v4_0_b.bbo_indicator.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.bbo_indicator.labels[value] or "Bbo Indicator: Unknown("..value..")"
end

-- Dissect: Bbo Indicator
nasdaq_utp_input_utp_v4_0_b.bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bbo_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bbo_indicator.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Long: Bid Price (long form, implied 6 decimal precision)

nasdaq_utp_input_utp_v4_0_b.bid_long = {}

-- Size: Bid Long
nasdaq_utp_input_utp_v4_0_b.bid_long.size = 8

-- Parse: Bid Long
nasdaq_utp_input_utp_v4_0_b.bid_long.parse = TvbRange.uint64

-- Display: Bid Long
nasdaq_utp_input_utp_v4_0_b.bid_long.display = function(value)
  return "Bid Long: "..value
end

-- Translate: Bid Long
nasdaq_utp_input_utp_v4_0_b.bid_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Long
nasdaq_utp_input_utp_v4_0_b.bid_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bid_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bid_long.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bid_long.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bid_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Short: Bid Price (short form, implied 2 decimal precision)

nasdaq_utp_input_utp_v4_0_b.bid_short = {}

-- Size: Bid Short
nasdaq_utp_input_utp_v4_0_b.bid_short.size = 2

-- Parse: Bid Short
nasdaq_utp_input_utp_v4_0_b.bid_short.parse = TvbRange.uint

-- Display: Bid Short
nasdaq_utp_input_utp_v4_0_b.bid_short.display = function(value)
  return "Bid Short: "..value
end

-- Translate: Bid Short
nasdaq_utp_input_utp_v4_0_b.bid_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Short
nasdaq_utp_input_utp_v4_0_b.bid_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bid_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.bid_short.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.bid_short.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.bid_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: Bid Size (long form)

nasdaq_utp_input_utp_v4_0_b.bid_size_long = {}

-- Size: Bid Size Long
nasdaq_utp_input_utp_v4_0_b.bid_size_long.size = 4

-- Parse: Bid Size Long
nasdaq_utp_input_utp_v4_0_b.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
nasdaq_utp_input_utp_v4_0_b.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bid_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bid_size_long.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Bid Size (short form)

nasdaq_utp_input_utp_v4_0_b.bid_size_short = {}

-- Size: Bid Size Short
nasdaq_utp_input_utp_v4_0_b.bid_size_short.size = 2

-- Parse: Bid Size Short
nasdaq_utp_input_utp_v4_0_b.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
nasdaq_utp_input_utp_v4_0_b.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
nasdaq_utp_input_utp_v4_0_b.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.bid_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.bid_size_short.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Type: Trade Cancellation Type (C=Cancel, E=Error)

nasdaq_utp_input_utp_v4_0_b.cancel_type = {}

-- Size: Cancel Type
nasdaq_utp_input_utp_v4_0_b.cancel_type.size = 1

-- Parse: Cancel Type
nasdaq_utp_input_utp_v4_0_b.cancel_type.parse = TvbRange.string

-- Display: Cancel Type
nasdaq_utp_input_utp_v4_0_b.cancel_type.labels = {
  ["C"] = "Cancel Type: Cancel (C)",
  ["E"] = "Cancel Type: Error (E)",
}

nasdaq_utp_input_utp_v4_0_b.cancel_type.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.cancel_type.labels[value] or "Cancel Type: Unknown("..value..")"
end

-- Dissect: Cancel Type
nasdaq_utp_input_utp_v4_0_b.cancel_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.cancel_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.cancel_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.cancel_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.cancel_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying the SoupBinTCP packet type sent by the client

nasdaq_utp_input_utp_v4_0_b.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_utp_input_utp_v4_0_b.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_utp_input_utp_v4_0_b.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_utp_input_utp_v4_0_b.client_packet_type.labels = {
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_utp_input_utp_v4_0_b.client_packet_type.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_utp_input_utp_v4_0_b.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.client_packet_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Down Price

nasdaq_utp_input_utp_v4_0_b.collar_down_price = {}

-- Size: Collar Down Price
nasdaq_utp_input_utp_v4_0_b.collar_down_price.size = 8

-- Parse: Collar Down Price
nasdaq_utp_input_utp_v4_0_b.collar_down_price.parse = TvbRange.uint64

-- Display: Collar Down Price
nasdaq_utp_input_utp_v4_0_b.collar_down_price.display = function(value)
  return "Collar Down Price: "..value
end

-- Translate: Collar Down Price
nasdaq_utp_input_utp_v4_0_b.collar_down_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Down Price
nasdaq_utp_input_utp_v4_0_b.collar_down_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.collar_down_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.collar_down_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.collar_down_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.collar_down_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_down_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Extension: Collar Extension Indicator

nasdaq_utp_input_utp_v4_0_b.collar_extension = {}

-- Size: Collar Extension
nasdaq_utp_input_utp_v4_0_b.collar_extension.size = 1

-- Parse: Collar Extension
nasdaq_utp_input_utp_v4_0_b.collar_extension.parse = TvbRange.string

-- Display: Collar Extension
nasdaq_utp_input_utp_v4_0_b.collar_extension.display = function(value)
  return "Collar Extension: "..value
end

-- Dissect: Collar Extension
nasdaq_utp_input_utp_v4_0_b.collar_extension.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.collar_extension.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.collar_extension.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.collar_extension.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_extension, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Reference Price: Reference price used to set collar

nasdaq_utp_input_utp_v4_0_b.collar_reference_price = {}

-- Size: Collar Reference Price
nasdaq_utp_input_utp_v4_0_b.collar_reference_price.size = 8

-- Parse: Collar Reference Price
nasdaq_utp_input_utp_v4_0_b.collar_reference_price.parse = TvbRange.uint64

-- Display: Collar Reference Price
nasdaq_utp_input_utp_v4_0_b.collar_reference_price.display = function(value)
  return "Collar Reference Price: "..value
end

-- Translate: Collar Reference Price
nasdaq_utp_input_utp_v4_0_b.collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Reference Price
nasdaq_utp_input_utp_v4_0_b.collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.collar_reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.collar_reference_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.collar_reference_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Up Price

nasdaq_utp_input_utp_v4_0_b.collar_up_price = {}

-- Size: Collar Up Price
nasdaq_utp_input_utp_v4_0_b.collar_up_price.size = 8

-- Parse: Collar Up Price
nasdaq_utp_input_utp_v4_0_b.collar_up_price.parse = TvbRange.uint64

-- Display: Collar Up Price
nasdaq_utp_input_utp_v4_0_b.collar_up_price.display = function(value)
  return "Collar Up Price: "..value
end

-- Translate: Collar Up Price
nasdaq_utp_input_utp_v4_0_b.collar_up_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Up Price
nasdaq_utp_input_utp_v4_0_b.collar_up_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.collar_up_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.collar_up_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.collar_up_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.collar_up_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.collar_up_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cond: Quote Condition code

nasdaq_utp_input_utp_v4_0_b.cond = {}

-- Size: Cond
nasdaq_utp_input_utp_v4_0_b.cond.size = 1

-- Parse: Cond
nasdaq_utp_input_utp_v4_0_b.cond.parse = TvbRange.string

-- Display: Cond
nasdaq_utp_input_utp_v4_0_b.cond.labels = {
  ["A"] = "Cond: Manual Ask Automated Bid (A)",
  ["B"] = "Cond: Manual Bid Automated Ask (B)",
  ["F"] = "Cond: Fast Trading (F)",
  ["H"] = "Cond: Manual Bid And Ask (H)",
  ["I"] = "Cond: Order Imbalance (I)",
  ["L"] = "Cond: Closed Quote (L)",
  ["N"] = "Cond: Non Firm Quote (N)",
  ["O"] = "Cond: Opening Quote Automated (O)",
  ["R"] = "Cond: Regular Two Sided Open Quote Automated (R)",
  ["U"] = "Cond: Manual Bid And Ask Non Firm (U)",
  ["X"] = "Cond: Order Influx (X)",
  ["Y"] = "Cond: Automated Bid No Offer Or Automated Offer No Bid (Y)",
  ["Z"] = "Cond: No Openno Resume (Z)",
  ["4"] = "Cond: Intraday Auction (4)",
}

nasdaq_utp_input_utp_v4_0_b.cond.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.cond.labels[value] or "Cond: Unknown("..value..")"
end

-- Dissect: Cond
nasdaq_utp_input_utp_v4_0_b.cond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.cond.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.cond.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.cond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.cond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free-form human-readable text

nasdaq_utp_input_utp_v4_0_b.debug_text = {}

-- Display: Debug Text
nasdaq_utp_input_utp_v4_0_b.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_utp_input_utp_v4_0_b.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_utp_input_utp_v4_0_b.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Feed Sequence: Message Sequence Number, consecutive positive integers starting at 1

nasdaq_utp_input_utp_v4_0_b.feed_sequence = {}

-- Size: Feed Sequence
nasdaq_utp_input_utp_v4_0_b.feed_sequence.size = 8

-- Parse: Feed Sequence
nasdaq_utp_input_utp_v4_0_b.feed_sequence.parse = TvbRange.uint64

-- Display: Feed Sequence
nasdaq_utp_input_utp_v4_0_b.feed_sequence.display = function(value)
  return "Feed Sequence: "..value
end

-- Dissect: Feed Sequence
nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.feed_sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.feed_sequence.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.feed_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.feed_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Security: First Security symbol in range

nasdaq_utp_input_utp_v4_0_b.first_security = {}

-- Size: First Security
nasdaq_utp_input_utp_v4_0_b.first_security.size = 11

-- Display: First Security
nasdaq_utp_input_utp_v4_0_b.first_security.display = function(value)
  return "First Security: "..value
end

-- Dissect: First Security
nasdaq_utp_input_utp_v4_0_b.first_security.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.first_security.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.first_security.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.first_security, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inbound Administrative Messages Message Type

nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type = {}

-- Size: Inbound Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.size = 1

-- Parse: Inbound Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.parse = TvbRange.string

-- Display: Inbound Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.display = function(value)
  return "Inbound Administrative Messages Message Type: "..value
end

-- Dissect: Inbound Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_administrative_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inbound Control Messages Message Type

nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type = {}

-- Size: Inbound Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.size = 1

-- Parse: Inbound Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.parse = TvbRange.string

-- Display: Inbound Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.display = function(value)
  return "Inbound Control Messages Message Type: "..value
end

-- Dissect: Inbound Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_control_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inbound Quote Messages Message Type

nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type = {}

-- Size: Inbound Quote Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.size = 1

-- Parse: Inbound Quote Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.parse = TvbRange.string

-- Display: Inbound Quote Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.display = function(value)
  return "Inbound Quote Messages Message Type: "..value
end

-- Dissect: Inbound Quote Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_quote_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inbound Trade Messages Message Type

nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type = {}

-- Size: Inbound Trade Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.size = 1

-- Parse: Inbound Trade Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.parse = TvbRange.string

-- Display: Inbound Trade Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.display = function(value)
  return "Inbound Trade Messages Message Type: "..value
end

-- Dissect: Inbound Trade Messages Message Type
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_trade_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Security: Last Security symbol in range

nasdaq_utp_input_utp_v4_0_b.last_security = {}

-- Size: Last Security
nasdaq_utp_input_utp_v4_0_b.last_security.size = 11

-- Display: Last Security
nasdaq_utp_input_utp_v4_0_b.last_security.display = function(value)
  return "Last Security: "..value
end

-- Dissect: Last Security
nasdaq_utp_input_utp_v4_0_b.last_security.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.last_security.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.last_security.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.last_security, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: UTP message category. Uppercase letters (A/C/Q/T) denote inbound messages
-- (Participant → SIP); lowercase letters (a/c) denote return messages (SIP → Participant)

nasdaq_utp_input_utp_v4_0_b.message_category = {}

-- Size: Message Category
nasdaq_utp_input_utp_v4_0_b.message_category.size = 1

-- Parse: Message Category
nasdaq_utp_input_utp_v4_0_b.message_category.parse = TvbRange.string

-- Display: Message Category
nasdaq_utp_input_utp_v4_0_b.message_category.display = function(value)
  return "Message Category: "..value
end

-- Dissect: Message Category
nasdaq_utp_input_utp_v4_0_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.message_category.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.message_category.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: FINRA Market Participant identifier

nasdaq_utp_input_utp_v4_0_b.mpid = {}

-- Size: Mpid
nasdaq_utp_input_utp_v4_0_b.mpid.size = 4

-- Display: Mpid
nasdaq_utp_input_utp_v4_0_b.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_utp_input_utp_v4_0_b.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price: Trade Price (new)

nasdaq_utp_input_utp_v4_0_b.new_price = {}

-- Size: New Price
nasdaq_utp_input_utp_v4_0_b.new_price.size = 8

-- Parse: New Price
nasdaq_utp_input_utp_v4_0_b.new_price.parse = TvbRange.uint64

-- Display: New Price
nasdaq_utp_input_utp_v4_0_b.new_price.display = function(value)
  return "New Price: "..value
end

-- Translate: New Price
nasdaq_utp_input_utp_v4_0_b.new_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: New Price
nasdaq_utp_input_utp_v4_0_b.new_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.new_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.new_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Ssday: Seller Sales Day (new)

nasdaq_utp_input_utp_v4_0_b.new_ssday = {}

-- Size: New Ssday
nasdaq_utp_input_utp_v4_0_b.new_ssday.size = 2

-- Parse: New Ssday
nasdaq_utp_input_utp_v4_0_b.new_ssday.parse = TvbRange.uint

-- Display: New Ssday
nasdaq_utp_input_utp_v4_0_b.new_ssday.display = function(value)
  return "New Ssday: "..value
end

-- Dissect: New Ssday
nasdaq_utp_input_utp_v4_0_b.new_ssday.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_ssday.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.new_ssday.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.new_ssday.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_ssday, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Trcond: Sale Condition (new)

nasdaq_utp_input_utp_v4_0_b.new_trcond = {}

-- Size: New Trcond
nasdaq_utp_input_utp_v4_0_b.new_trcond.size = 4

-- Display: New Trcond
nasdaq_utp_input_utp_v4_0_b.new_trcond.display = function(value)
  return "New Trcond: "..value
end

-- Dissect: New Trcond
nasdaq_utp_input_utp_v4_0_b.new_trcond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_trcond.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.new_trcond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_trcond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Tt Exempt: Trade Through Exempt Flag (new)

nasdaq_utp_input_utp_v4_0_b.new_tt_exempt = {}

-- Size: New Tt Exempt
nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.size = 1

-- Parse: New Tt Exempt
nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.parse = TvbRange.string

-- Display: New Tt Exempt
nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.display = function(value)
  return "New Tt Exempt: "..value
end

-- Dissect: New Tt Exempt
nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_tt_exempt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Volume: Trade volume (new)

nasdaq_utp_input_utp_v4_0_b.new_volume = {}

-- Size: New Volume
nasdaq_utp_input_utp_v4_0_b.new_volume.size = 4

-- Parse: New Volume
nasdaq_utp_input_utp_v4_0_b.new_volume.parse = TvbRange.uint

-- Display: New Volume
nasdaq_utp_input_utp_v4_0_b.new_volume.display = function(value)
  return "New Volume: "..value
end

-- Dissect: New Volume
nasdaq_utp_input_utp_v4_0_b.new_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.new_volume.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.new_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Volume Fractional: Corrected Trade volume (implied 6 decimals)

nasdaq_utp_input_utp_v4_0_b.new_volume_fractional = {}

-- Size: New Volume Fractional
nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.size = 8

-- Parse: New Volume Fractional
nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.parse = TvbRange.uint64

-- Display: New Volume Fractional
nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.display = function(value)
  return "New Volume Fractional: "..value
end

-- Translate: New Volume Fractional
nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: New Volume Fractional
nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.new_volume_fractional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Action Sequence: Next Expected Action Sequence

nasdaq_utp_input_utp_v4_0_b.next_action_sequence = {}

-- Size: Next Action Sequence
nasdaq_utp_input_utp_v4_0_b.next_action_sequence.size = 4

-- Parse: Next Action Sequence
nasdaq_utp_input_utp_v4_0_b.next_action_sequence.parse = TvbRange.uint

-- Display: Next Action Sequence
nasdaq_utp_input_utp_v4_0_b.next_action_sequence.display = function(value)
  return "Next Action Sequence: "..value
end

-- Dissect: Next Action Sequence
nasdaq_utp_input_utp_v4_0_b.next_action_sequence.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.next_action_sequence.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.next_action_sequence.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.next_action_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.next_action_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Trade Id: Next Expected Trade Id (0 for Quote lines)

nasdaq_utp_input_utp_v4_0_b.next_trade_id = {}

-- Size: Next Trade Id
nasdaq_utp_input_utp_v4_0_b.next_trade_id.size = 4

-- Parse: Next Trade Id
nasdaq_utp_input_utp_v4_0_b.next_trade_id.parse = TvbRange.uint

-- Display: Next Trade Id
nasdaq_utp_input_utp_v4_0_b.next_trade_id.display = function(value)
  return "Next Trade Id: "..value
end

-- Dissect: Next Trade Id
nasdaq_utp_input_utp_v4_0_b.next_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.next_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.next_trade_id.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.next_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.next_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Ask Level Count: Number of Odd Lot Ask Levels Attached

nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count = {}

-- Size: Ol Ask Level Count
nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size = 2

-- Parse: Ol Ask Level Count
nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.parse = TvbRange.uint

-- Display: Ol Ask Level Count
nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.display = function(value)
  return "Ol Ask Level Count: "..value
end

-- Dissect: Ol Ask Level Count
nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_ask_level_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Attachmen Type: Odd Lot Attachment Type (2=Short form, 3=Long form, 5=ADF MPID form)

nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type = {}

-- Size: Ol Attachmen Type
nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.size = 1

-- Parse: Ol Attachmen Type
nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.parse = TvbRange.string

-- Display: Ol Attachmen Type
nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.labels = {
  ["2"] = "Ol Attachmen Type: Short Form Odd Lot Price Levels Attached (2)",
  ["3"] = "Ol Attachmen Type: Long Form Odd Lot Price Levels Attached (3)",
  ["5"] = "Ol Attachmen Type: Adf Mpid Odd Lot Price Levels Attached (5)",
}

nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.labels[value] or "Ol Attachmen Type: Unknown("..value..")"
end

-- Dissect: Ol Attachmen Type
nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_attachmen_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Attachment Count: Number of Odd Lot Price Level Attachments that follow

nasdaq_utp_input_utp_v4_0_b.ol_attachment_count = {}

-- Size: Ol Attachment Count
nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.size = 2

-- Parse: Ol Attachment Count
nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.parse = TvbRange.uint

-- Display: Ol Attachment Count
nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.display = function(value)
  return "Ol Attachment Count: "..value
end

-- Dissect: Ol Attachment Count
nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_attachment_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Bid Level Count: Number of Odd Lot Bid Levels Attached

nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count = {}

-- Size: Ol Bid Level Count
nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size = 2

-- Parse: Ol Bid Level Count
nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.parse = TvbRange.uint

-- Display: Ol Bid Level Count
nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.display = function(value)
  return "Ol Bid Level Count: "..value
end

-- Dissect: Ol Bid Level Count
nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_bid_level_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Price Long: olPrice

nasdaq_utp_input_utp_v4_0_b.ol_price_long = {}

-- Size: Ol Price Long
nasdaq_utp_input_utp_v4_0_b.ol_price_long.size = 8

-- Parse: Ol Price Long
nasdaq_utp_input_utp_v4_0_b.ol_price_long.parse = TvbRange.uint64

-- Display: Ol Price Long
nasdaq_utp_input_utp_v4_0_b.ol_price_long.display = function(value)
  return "Ol Price Long: "..value
end

-- Translate: Ol Price Long
nasdaq_utp_input_utp_v4_0_b.ol_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ol Price Long
nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.ol_price_long.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_price_long.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Price Short: olPrice

nasdaq_utp_input_utp_v4_0_b.ol_price_short = {}

-- Size: Ol Price Short
nasdaq_utp_input_utp_v4_0_b.ol_price_short.size = 2

-- Parse: Ol Price Short
nasdaq_utp_input_utp_v4_0_b.ol_price_short.parse = TvbRange.uint

-- Display: Ol Price Short
nasdaq_utp_input_utp_v4_0_b.ol_price_short.display = function(value)
  return "Ol Price Short: "..value
end

-- Translate: Ol Price Short
nasdaq_utp_input_utp_v4_0_b.ol_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ol Price Short
nasdaq_utp_input_utp_v4_0_b.ol_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.ol_price_short.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_price_short.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Side

nasdaq_utp_input_utp_v4_0_b.ol_side = {}

-- Size: Ol Side
nasdaq_utp_input_utp_v4_0_b.ol_side.size = 1

-- Parse: Ol Side
nasdaq_utp_input_utp_v4_0_b.ol_side.parse = TvbRange.string

-- Display: Ol Side
nasdaq_utp_input_utp_v4_0_b.ol_side.labels = {
  ["B"] = "Ol Side: Represents An Update For The Bid Side (B)",
  ["A"] = "Ol Side: Represents An Update For The Ask Side (A)",
}

nasdaq_utp_input_utp_v4_0_b.ol_side.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.ol_side.labels[value] or "Ol Side: Unknown("..value..")"
end

-- Dissect: Ol Side
nasdaq_utp_input_utp_v4_0_b.ol_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_side.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_side.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ol Size

nasdaq_utp_input_utp_v4_0_b.ol_size = {}

-- Size: Ol Size
nasdaq_utp_input_utp_v4_0_b.ol_size.size = 2

-- Parse: Ol Size
nasdaq_utp_input_utp_v4_0_b.ol_size.parse = TvbRange.uint

-- Display: Ol Size
nasdaq_utp_input_utp_v4_0_b.ol_size.display = function(value)
  return "Ol Size: "..value
end

-- Dissect: Ol Size
nasdaq_utp_input_utp_v4_0_b.ol_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ol_size.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ol_size.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ol_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ol_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig: Originating Participant

nasdaq_utp_input_utp_v4_0_b.orig = {}

-- Size: Orig
nasdaq_utp_input_utp_v4_0_b.orig.size = 2

-- Display: Orig
nasdaq_utp_input_utp_v4_0_b.orig.labels = {
  ["AU"] = "Orig: Nyse American Llc (AU)",
  ["BU"] = "Orig: Nasdaq Texas Llc (BU)",
  ["CU"] = "Orig: Nyse National Inc (CU)",
  ["FU"] = "Orig: Texas Stock Exchange Llc (FU)",
  ["GU"] = "Orig: 24X National Exchange, LLC (GU)",
  ["HU"] = "Orig: Miax Pearl Llc (HU)",
  ["IU"] = "Orig: Nasdaq Ise Llc (IU)",
  ["JU"] = "Orig: Cboe Edga Exchange Inc (JU)",
  ["KU"] = "Orig: Cboe Edgx Exchange Inc (KU)",
  ["LU"] = "Orig: Long Term Stock Exchange (LU)",
  ["MU"] = "Orig: Nyse Texas (MU)",
  ["ND"] = "Orig: Finra Alternative Display Facility Adf (ND)",
  ["NU"] = "Orig: New York Stock Exchange Llc (NU)",
  ["PU"] = "Orig: Nyse Arca Inc (PU)",
  ["QU"] = "Orig: Nasdaq Stock Market Llc (QU)",
  ["UU"] = "Orig: Memx Llc (UU)",
  ["VU"] = "Orig: Investors Exchange Llc (VU)",
  ["WU"] = "Orig: Cboe Exchange Inc (WU)",
  ["XU"] = "Orig: Nasdaq Psx (XU)",
  ["YU"] = "Orig: Cboe Byx Exchange Inc (YU)",
  ["ZU"] = "Orig: Cboe Bzx Exchange Inc (ZU)",
  ["SU"] = "Orig: Securities Information Processor Sip (SU)",
  ["NL"] = "Orig: Finra Nyse Trf (NL)",
  ["QL"] = "Orig: Finra Nasdaq Trf Carteret (QL)",
  ["BL"] = "Orig: Finra Nasdaq Trf Chicago (BL)",
}

nasdaq_utp_input_utp_v4_0_b.orig.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.orig.labels[value] or "Orig: Unknown("..value..")"
end

-- Dissect: Orig
nasdaq_utp_input_utp_v4_0_b.orig.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.orig.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Price: Original Trade Price

nasdaq_utp_input_utp_v4_0_b.orig_price = {}

-- Size: Orig Price
nasdaq_utp_input_utp_v4_0_b.orig_price.size = 8

-- Parse: Orig Price
nasdaq_utp_input_utp_v4_0_b.orig_price.parse = TvbRange.uint64

-- Display: Orig Price
nasdaq_utp_input_utp_v4_0_b.orig_price.display = function(value)
  return "Orig Price: "..value
end

-- Translate: Orig Price
nasdaq_utp_input_utp_v4_0_b.orig_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Orig Price
nasdaq_utp_input_utp_v4_0_b.orig_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.orig_price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Side: Original Side of execution

nasdaq_utp_input_utp_v4_0_b.orig_side = {}

-- Size: Orig Side
nasdaq_utp_input_utp_v4_0_b.orig_side.size = 1

-- Parse: Orig Side
nasdaq_utp_input_utp_v4_0_b.orig_side.parse = TvbRange.string

-- Display: Orig Side
nasdaq_utp_input_utp_v4_0_b.orig_side.display = function(value)
  return "Orig Side: "..value
end

-- Dissect: Orig Side
nasdaq_utp_input_utp_v4_0_b.orig_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_side.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_side.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Ssday: Original Seller Sales Day

nasdaq_utp_input_utp_v4_0_b.orig_ssday = {}

-- Size: Orig Ssday
nasdaq_utp_input_utp_v4_0_b.orig_ssday.size = 2

-- Parse: Orig Ssday
nasdaq_utp_input_utp_v4_0_b.orig_ssday.parse = TvbRange.uint

-- Display: Orig Ssday
nasdaq_utp_input_utp_v4_0_b.orig_ssday.display = function(value)
  return "Orig Ssday: "..value
end

-- Dissect: Orig Ssday
nasdaq_utp_input_utp_v4_0_b.orig_ssday.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_ssday.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_ssday.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_ssday.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_ssday, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Trade Id: Original Trade Id of trade being acted on

nasdaq_utp_input_utp_v4_0_b.orig_trade_id = {}

-- Size: Orig Trade Id
nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size = 4

-- Parse: Orig Trade Id
nasdaq_utp_input_utp_v4_0_b.orig_trade_id.parse = TvbRange.uint

-- Display: Orig Trade Id
nasdaq_utp_input_utp_v4_0_b.orig_trade_id.display = function(value)
  return "Orig Trade Id: "..value
end

-- Dissect: Orig Trade Id
nasdaq_utp_input_utp_v4_0_b.orig_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Trcond: Original Sale Condition

nasdaq_utp_input_utp_v4_0_b.orig_trcond = {}

-- Size: Orig Trcond
nasdaq_utp_input_utp_v4_0_b.orig_trcond.size = 4

-- Display: Orig Trcond
nasdaq_utp_input_utp_v4_0_b.orig_trcond.display = function(value)
  return "Orig Trcond: "..value
end

-- Dissect: Orig Trcond
nasdaq_utp_input_utp_v4_0_b.orig_trcond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_trcond.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.orig_trcond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_trcond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Tt Exempt: Original Trade Through Exempt Flag

nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt = {}

-- Size: Orig Tt Exempt
nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size = 1

-- Parse: Orig Tt Exempt
nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.parse = TvbRange.string

-- Display: Orig Tt Exempt
nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.display = function(value)
  return "Orig Tt Exempt: "..value
end

-- Dissect: Orig Tt Exempt
nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_tt_exempt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Volume: Original Trade Volume

nasdaq_utp_input_utp_v4_0_b.orig_volume = {}

-- Size: Orig Volume
nasdaq_utp_input_utp_v4_0_b.orig_volume.size = 4

-- Parse: Orig Volume
nasdaq_utp_input_utp_v4_0_b.orig_volume.parse = TvbRange.uint

-- Display: Orig Volume
nasdaq_utp_input_utp_v4_0_b.orig_volume.display = function(value)
  return "Orig Volume: "..value
end

-- Dissect: Orig Volume
nasdaq_utp_input_utp_v4_0_b.orig_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_volume.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Volume Fractional: Original Trade Volume (implied 6 decimals)

nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional = {}

-- Size: Orig Volume Fractional
nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.size = 8

-- Parse: Orig Volume Fractional
nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.parse = TvbRange.uint64

-- Display: Orig Volume Fractional
nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.display = function(value)
  return "Orig Volume Fractional: "..value
end

-- Translate: Orig Volume Fractional
nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Orig Volume Fractional
nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.orig_volume_fractional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the SoupBinTCP packet not including this field

nasdaq_utp_input_utp_v4_0_b.packet_length = {}

-- Size: Packet Length
nasdaq_utp_input_utp_v4_0_b.packet_length.size = 2

-- Parse: Packet Length
nasdaq_utp_input_utp_v4_0_b.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_utp_input_utp_v4_0_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_utp_input_utp_v4_0_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.packet_length.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Part Token: Participant Token, pass-through value

nasdaq_utp_input_utp_v4_0_b.part_token = {}

-- Size: Part Token
nasdaq_utp_input_utp_v4_0_b.part_token.size = 8

-- Parse: Part Token
nasdaq_utp_input_utp_v4_0_b.part_token.parse = TvbRange.uint64

-- Display: Part Token
nasdaq_utp_input_utp_v4_0_b.part_token.display = function(value)
  return "Part Token: "..value
end

-- Dissect: Part Token
nasdaq_utp_input_utp_v4_0_b.part_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.part_token.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.part_token.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.part_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.part_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: The SoupBinTCP login password, padded on the right with spaces

nasdaq_utp_input_utp_v4_0_b.password = {}

-- Size: Password
nasdaq_utp_input_utp_v4_0_b.password.size = 10

-- Display: Password
nasdaq_utp_input_utp_v4_0_b.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_utp_input_utp_v4_0_b.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Trade Price

nasdaq_utp_input_utp_v4_0_b.price = {}

-- Size: Price
nasdaq_utp_input_utp_v4_0_b.price.size = 8

-- Parse: Price
nasdaq_utp_input_utp_v4_0_b.price.parse = TvbRange.uint64

-- Display: Price
nasdaq_utp_input_utp_v4_0_b.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_utp_input_utp_v4_0_b.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
nasdaq_utp_input_utp_v4_0_b.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.price.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.price.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason for the Trading Action

nasdaq_utp_input_utp_v4_0_b.reason = {}

-- Size: Reason
nasdaq_utp_input_utp_v4_0_b.reason.size = 6

-- Display: Reason
nasdaq_utp_input_utp_v4_0_b.reason.labels = {
  ["T1"] = "Reason: Halt News Pending (T1)",
  ["T2"] = "Reason: Halt News Dissemination (T2)",
  ["T5"] = "Reason: Single Stock Trading Pause In Affect (T5)",
  ["T6"] = "Reason: Regulatory Halt Extraordinary Market Activity (T6)",
  ["T8"] = "Reason: Halt Etf (T8)",
  ["T12"] = "Reason: Trading Halted For Information Requested By Nasdaq (T12)",
  ["H4"] = "Reason: Halt Non Compliance (H4)",
  ["H9"] = "Reason: Halt Filings Not Current (H9)",
  ["H10"] = "Reason: Halt Sec Trading Suspension (H10)",
  ["H11"] = "Reason: Halt Regulatory Concern (H11)",
  ["O1"] = "Reason: Operations Halt Contact Market Operations (O1)",
  ["IPO1"] = "Reason: Ipo Issue Not Yet Trading (IPO1)",
  ["M1"] = "Reason: Corporate Action (M1)",
  ["M2"] = "Reason: Quotation Not Available (M2)",
  ["LUDP"] = "Reason: Volatility Trading Pause (LUDP)",
  ["LUDS"] = "Reason: Volatility Trading Pause Straddle Condition (LUDS)",
  ["MWC1"] = "Reason: Market Wide Circuit Breaker Halt Level 1 (MWC1)",
  ["MWC2"] = "Reason: Market Wide Circuit Breaker Halt Level 2 (MWC2)",
  ["MWC3"] = "Reason: Market Wide Circuit Breaker Halt Level 3 (MWC3)",
  ["MWC0"] = "Reason: Market Wide Circuit Breaker Halt Carry Over From Previous Day (MWC0)",
  ["T3"] = "Reason: News And Resumption Times (T3)",
  ["T7"] = "Reason: Single Stock Trading Pause Quotation Only Period (T7)",
  ["R4"] = "Reason: Qualifications Issues Reviewed Resolved Quotations Trading To Resume (R4)",
  ["R9"] = "Reason: Filing Requirements Satisfied Resolved Quotations Trading To Resume (R9)",
  ["C3"] = "Reason: Issuer News Not Forthcoming Quotations Trading To Resume (C3)",
  ["C4"] = "Reason: Qualifications Halt Ended Maint Req Met Resume (C4)",
  ["C9"] = "Reason: Qualifications Halt Concluded Filings Met Quotes Trades To Resume (C9)",
  ["C11"] = "Reason: Trade Halt Concluded By Other Regulatory Auth Quotes Trades Resume (C11)",
  ["R1"] = "Reason: New Issue Available (R1)",
  ["R2"] = "Reason: Issue Available (R2)",
  ["IPOQ"] = "Reason: Ipo Security Released For Quotation (IPOQ)",
  ["IPOE"] = "Reason: Ipo Security Positioning Window Extension (IPOE)",
  ["MWCQ"] = "Reason: Market Wide Circuit Breaker Resumption (MWCQ)",
}

nasdaq_utp_input_utp_v4_0_b.reason.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_utp_input_utp_v4_0_b.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code: Error Code for the First Diagnosed Error

nasdaq_utp_input_utp_v4_0_b.reject_code = {}

-- Size: Reject Code
nasdaq_utp_input_utp_v4_0_b.reject_code.size = 2

-- Parse: Reject Code
nasdaq_utp_input_utp_v4_0_b.reject_code.parse = TvbRange.uint

-- Display: Reject Code
nasdaq_utp_input_utp_v4_0_b.reject_code.labels = {
  [1] = "Reject Code: Invalid Message Type (1)",
  [2] = "Reject Code: Invalid Originating Participant (2)",
  [7] = "Reject Code: Missing Message Gap Detected (7)",
  [11] = "Reject Code: System Not Open (11)",
  [26] = "Reject Code: Unknown Security Id (26)",
  [27] = "Reject Code: Invalid Trade Cancellation Type (27)",
  [28] = "Reject Code: Invalid Price (28)",
  [29] = "Reject Code: Invalid Volume (29)",
  [31] = "Reject Code: Invalid Condition (31)",
  [32] = "Reject Code: Invalid Number Of Days Field (32)",
  [33] = "Reject Code: Invalid Execution Side (33)",
  [36] = "Reject Code: Security Halted (36)",
  [37] = "Reject Code: Invalid Message Format (37)",
  [48] = "Reject Code: Invalid Size (48)",
  [60] = "Reject Code: Invalid Date And Time (60)",
  [62] = "Reject Code: Market Open Message Not Received (62)",
  [66] = "Reject Code: Invalid Mpid (66)",
  [68] = "Reject Code: Invalid Finra Bbo Mpid (68)",
  [69] = "Reject Code: Invalid Finra Bbo Price (69)",
  [70] = "Reject Code: Invalid Finra Bbo Size (70)",
  [71] = "Reject Code: Invalid Finra Bbo Cond (71)",
  [73] = "Reject Code: Trade Doesnt Match (73)",
  [75] = "Reject Code: Participant Halted (75)",
  [76] = "Reject Code: Invalid Reversal Indicator (76)",
  [77] = "Reject Code: Invalid Reason (77)",
  [79] = "Reject Code: Market Wide Halt (79)",
  [80] = "Reject Code: Invalid Retail Interest Indicator (80)",
  [82] = "Reject Code: Invalid Reporting Time (82)",
  [83] = "Reject Code: Unsupported Message Version (83)",
  [84] = "Reject Code: Originating Participant Not Allowed (84)",
  [86] = "Reject Code: Invalid Bbo Indicator (86)",
  [87] = "Reject Code: Invalid Trade Through Exempt Flag (87)",
  [88] = "Reject Code: Invalid Action (88)",
  [89] = "Reject Code: Action Not Allowed (89)",
  [92] = "Reject Code: Unexpected Trade Id (92)",
  [93] = "Reject Code: Unexpected Trading Action Sequence (93)",
  [101] = "Reject Code: Invalid Odd Level (101)",
}

nasdaq_utp_input_utp_v4_0_b.reject_code.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.reject_code.labels[value] or "Reject Code: Unknown("..value..")"
end

-- Dissect: Reject Code
nasdaq_utp_input_utp_v4_0_b.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.reject_code.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.reject_code.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: One-byte code indicating why the login was rejected

nasdaq_utp_input_utp_v4_0_b.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_utp_input_utp_v4_0_b.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_utp_input_utp_v4_0_b.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_utp_input_utp_v4_0_b.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
nasdaq_utp_input_utp_v4_0_b.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.reject_reason_code.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: The next sequence number in ASCII the client wants to receive, or 0
-- for the most recently generated message

nasdaq_utp_input_utp_v4_0_b.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_utp_input_utp_v4_0_b.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: The requested session ID, or all spaces to log into the currently active
-- session

nasdaq_utp_input_utp_v4_0_b.requested_session = {}

-- Size: Requested Session
nasdaq_utp_input_utp_v4_0_b.requested_session.size = 10

-- Display: Requested Session
nasdaq_utp_input_utp_v4_0_b.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_utp_input_utp_v4_0_b.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Return Administrative Messages Message Type

nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type = {}

-- Size: Return Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.size = 1

-- Parse: Return Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.parse = TvbRange.string

-- Display: Return Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.display = function(value)
  return "Return Administrative Messages Message Type: "..value
end

-- Dissect: Return Administrative Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_administrative_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Return Control Messages Message Type

nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type = {}

-- Size: Return Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.size = 1

-- Parse: Return Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.parse = TvbRange.string

-- Display: Return Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.display = function(value)
  return "Return Control Messages Message Type: "..value
end

-- Dissect: Return Control Messages Message Type
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_control_messages_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reversal: Reversal Indicator (Y/N)

nasdaq_utp_input_utp_v4_0_b.reversal = {}

-- Size: Reversal
nasdaq_utp_input_utp_v4_0_b.reversal.size = 1

-- Parse: Reversal
nasdaq_utp_input_utp_v4_0_b.reversal.parse = TvbRange.string

-- Display: Reversal
nasdaq_utp_input_utp_v4_0_b.reversal.labels = {
  ["Y"] = "Reversal: Transaction Represents A Reversal (Y)",
  ["N"] = "Reversal: Transaction Does Not Represent A Reversal (N)",
}

nasdaq_utp_input_utp_v4_0_b.reversal.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.reversal.labels[value] or "Reversal: Unknown("..value..")"
end

-- Dissect: Reversal
nasdaq_utp_input_utp_v4_0_b.reversal.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.reversal.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.reversal.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.reversal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reversal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rii: Retail Interest Indicator code

nasdaq_utp_input_utp_v4_0_b.rii = {}

-- Size: Rii
nasdaq_utp_input_utp_v4_0_b.rii.size = 1

-- Parse: Rii
nasdaq_utp_input_utp_v4_0_b.rii.parse = TvbRange.string

-- Display: Rii
nasdaq_utp_input_utp_v4_0_b.rii.display = function(value)
  if value == " " then
    return "Rii: Retail Interest Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Rii: Retail Interest On Bid Quote (A)"
  end
  if value == "B" then
    return "Rii: Retail Interest On Ask Quote (B)"
  end
  if value == "C" then
    return "Rii: Retail Interest On Both Bid And Ask Quote (C)"
  end

  return "Rii: Unknown("..value..")"
end

-- Dissect: Rii
nasdaq_utp_input_utp_v4_0_b.rii.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.rii.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.rii.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.rii.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.rii, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying the SoupBinTCP packet type sent by the server

nasdaq_utp_input_utp_v4_0_b.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_utp_input_utp_v4_0_b.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_utp_input_utp_v4_0_b.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_utp_input_utp_v4_0_b.server_packet_type.labels = {
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_utp_input_utp_v4_0_b.server_packet_type.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_utp_input_utp_v4_0_b.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.server_packet_type.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of execution

nasdaq_utp_input_utp_v4_0_b.side = {}

-- Size: Side
nasdaq_utp_input_utp_v4_0_b.side.size = 1

-- Parse: Side
nasdaq_utp_input_utp_v4_0_b.side.parse = TvbRange.string

-- Display: Side
nasdaq_utp_input_utp_v4_0_b.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["X"] = "Side: Cross (X)",
  ["R"] = "Side: Short Sale (R)",
}

nasdaq_utp_input_utp_v4_0_b.side.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_utp_input_utp_v4_0_b.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.side.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.side.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sip State: Present SIP State (N=Before SOD, S=After SOD, E=After EOD)

nasdaq_utp_input_utp_v4_0_b.sip_state = {}

-- Size: Sip State
nasdaq_utp_input_utp_v4_0_b.sip_state.size = 1

-- Parse: Sip State
nasdaq_utp_input_utp_v4_0_b.sip_state.parse = TvbRange.string

-- Display: Sip State
nasdaq_utp_input_utp_v4_0_b.sip_state.labels = {
  ["N"] = "Sip State: Before Start Of Day Sod (N)",
  ["S"] = "Sip State: After Start Of Day Sod Before End Of Day Eod (S)",
  ["E"] = "Sip State: After End Of Day Eod (E)",
}

nasdaq_utp_input_utp_v4_0_b.sip_state.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.sip_state.labels[value] or "Sip State: Unknown("..value..")"
end

-- Dissect: Sip State
nasdaq_utp_input_utp_v4_0_b.sip_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.sip_state.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.sip_state.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.sip_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sip Time: SIP Timestamp

nasdaq_utp_input_utp_v4_0_b.sip_time = {}

-- Size: Sip Time
nasdaq_utp_input_utp_v4_0_b.sip_time.size = 8

-- Parse: Sip Time
nasdaq_utp_input_utp_v4_0_b.sip_time.parse = TvbRange.uint64

-- Dissect: Sip Time
nasdaq_utp_input_utp_v4_0_b.sip_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.sip_time.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.sip_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_time
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format == 3 then field = omi_nasdaq_utp_input_utp_v4_0_b.fields.sip_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ssday: Seller Sales Day

nasdaq_utp_input_utp_v4_0_b.ssday = {}

-- Size: Ssday
nasdaq_utp_input_utp_v4_0_b.ssday.size = 2

-- Parse: Ssday
nasdaq_utp_input_utp_v4_0_b.ssday.parse = TvbRange.uint

-- Display: Ssday
nasdaq_utp_input_utp_v4_0_b.ssday.display = function(value)
  return "Ssday: "..value
end

-- Dissect: Ssday
nasdaq_utp_input_utp_v4_0_b.ssday.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.ssday.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.ssday.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.ssday.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.ssday, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Security Identifier (long form)

nasdaq_utp_input_utp_v4_0_b.symbol_long = {}

-- Size: Symbol Long
nasdaq_utp_input_utp_v4_0_b.symbol_long.size = 11

-- Display: Symbol Long
nasdaq_utp_input_utp_v4_0_b.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Security Identifier (short form, 5 chars)

nasdaq_utp_input_utp_v4_0_b.symbol_short = {}

-- Size: Symbol Short
nasdaq_utp_input_utp_v4_0_b.symbol_short.size = 5

-- Display: Symbol Short
nasdaq_utp_input_utp_v4_0_b.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
nasdaq_utp_input_utp_v4_0_b.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol State: Symbol Trading Status (H=Halt, Q=Quotation, T=Trading, P=Volatility Pause)

nasdaq_utp_input_utp_v4_0_b.symbol_state = {}

-- Size: Symbol State
nasdaq_utp_input_utp_v4_0_b.symbol_state.size = 1

-- Parse: Symbol State
nasdaq_utp_input_utp_v4_0_b.symbol_state.parse = TvbRange.string

-- Display: Symbol State
nasdaq_utp_input_utp_v4_0_b.symbol_state.labels = {
  ["H"] = "Symbol State: Trading Halt (H)",
  ["Q"] = "Symbol State: Quotation Only (Q)",
  ["T"] = "Symbol State: Trading (T)",
  ["P"] = "Symbol State: Volatility Trading Pause (P)",
}

nasdaq_utp_input_utp_v4_0_b.symbol_state.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.symbol_state.labels[value] or "Symbol State: Unknown("..value..")"
end

-- Dissect: Symbol State
nasdaq_utp_input_utp_v4_0_b.symbol_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.symbol_state.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.symbol_state.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.symbol_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Syntax Violation: Syntax Violation Flag (Y/N)

nasdaq_utp_input_utp_v4_0_b.syntax_violation = {}

-- Size: Syntax Violation
nasdaq_utp_input_utp_v4_0_b.syntax_violation.size = 1

-- Parse: Syntax Violation
nasdaq_utp_input_utp_v4_0_b.syntax_violation.parse = TvbRange.string

-- Display: Syntax Violation
nasdaq_utp_input_utp_v4_0_b.syntax_violation.labels = {
  ["Y"] = "Syntax Violation: Syntax Violation— Port Will Disconnect (Y)",
  ["N"] = "Syntax Violation: No Syntax Violation (N)",
}

nasdaq_utp_input_utp_v4_0_b.syntax_violation.display = function(value)
  return nasdaq_utp_input_utp_v4_0_b.syntax_violation.labels[value] or "Syntax Violation: Unknown("..value..")"
end

-- Dissect: Syntax Violation
nasdaq_utp_input_utp_v4_0_b.syntax_violation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.syntax_violation.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.syntax_violation.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.syntax_violation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.syntax_violation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Text body (length contained in textLen, max 300)

nasdaq_utp_input_utp_v4_0_b.text = {}

-- Size: Text
nasdaq_utp_input_utp_v4_0_b.text.size = 0

-- Parse: Text
nasdaq_utp_input_utp_v4_0_b.text.parse = TvbRange.string

-- Display: Text
nasdaq_utp_input_utp_v4_0_b.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
nasdaq_utp_input_utp_v4_0_b.text.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.text.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.text.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text Len: Text Length

nasdaq_utp_input_utp_v4_0_b.text_len = {}

-- Size: Text Len
nasdaq_utp_input_utp_v4_0_b.text_len.size = 2

-- Parse: Text Len
nasdaq_utp_input_utp_v4_0_b.text_len.parse = TvbRange.uint

-- Display: Text Len
nasdaq_utp_input_utp_v4_0_b.text_len.display = function(value)
  return "Text Len: "..value
end

-- Dissect: Text Len
nasdaq_utp_input_utp_v4_0_b.text_len.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.text_len.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.text_len.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.text_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.text_len, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 1: Participant-provided timestamp, nanoseconds since Epoch

nasdaq_utp_input_utp_v4_0_b.timestamp_1 = {}

-- Size: Timestamp 1
nasdaq_utp_input_utp_v4_0_b.timestamp_1.size = 8

-- Parse: Timestamp 1
nasdaq_utp_input_utp_v4_0_b.timestamp_1.parse = TvbRange.uint64

-- Dissect: Timestamp 1
nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.timestamp_1.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.timestamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_1
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format == 3 then field = omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_1_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 2: FINRA-provided timestamp

nasdaq_utp_input_utp_v4_0_b.timestamp_2 = {}

-- Size: Timestamp 2
nasdaq_utp_input_utp_v4_0_b.timestamp_2.size = 8

-- Parse: Timestamp 2
nasdaq_utp_input_utp_v4_0_b.timestamp_2.parse = TvbRange.uint64

-- Dissect: Timestamp 2
nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.timestamp_2.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.timestamp_2.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_2
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format == 3 then field = omi_nasdaq_utp_input_utp_v4_0_b.fields.timestamp_2_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Trade Identifier — per-symbol sequence starting at 1

nasdaq_utp_input_utp_v4_0_b.trade_id = {}

-- Size: Trade Id
nasdaq_utp_input_utp_v4_0_b.trade_id.size = 4

-- Parse: Trade Id
nasdaq_utp_input_utp_v4_0_b.trade_id.parse = TvbRange.uint

-- Display: Trade Id
nasdaq_utp_input_utp_v4_0_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nasdaq_utp_input_utp_v4_0_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.trade_id.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time: Time of trade (may be prior day, nanoseconds since Epoch)

nasdaq_utp_input_utp_v4_0_b.trade_time = {}

-- Size: Trade Time
nasdaq_utp_input_utp_v4_0_b.trade_time.size = 8

-- Parse: Trade Time
nasdaq_utp_input_utp_v4_0_b.trade_time.parse = TvbRange.uint64

-- Dissect: Trade Time
nasdaq_utp_input_utp_v4_0_b.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.trade_time.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_time
  if nasdaq_utp_input_utp_v4_0_b.timestamp_format == 3 then field = omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trcond: Sale Condition (4-byte positional)

nasdaq_utp_input_utp_v4_0_b.trcond = {}

-- Size: Trcond
nasdaq_utp_input_utp_v4_0_b.trcond.size = 4

-- Display: Trcond
nasdaq_utp_input_utp_v4_0_b.trcond.display = function(value)
  return "Trcond: "..value
end

-- Dissect: Trcond
nasdaq_utp_input_utp_v4_0_b.trcond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.trcond.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.trcond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.trcond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tt Exempt: Trade Through Exempt Flag

nasdaq_utp_input_utp_v4_0_b.tt_exempt = {}

-- Size: Tt Exempt
nasdaq_utp_input_utp_v4_0_b.tt_exempt.size = 1

-- Parse: Tt Exempt
nasdaq_utp_input_utp_v4_0_b.tt_exempt.parse = TvbRange.string

-- Display: Tt Exempt
nasdaq_utp_input_utp_v4_0_b.tt_exempt.display = function(value)
  if value == "X" then
    return "Tt Exempt: Rule 611 Trade Through Exempt (X)"
  end
  if value == " " then
    return "Tt Exempt: Not Rule 611 Trade Through Exempt (<whitespace>)"
  end

  return "Tt Exempt: Unknown("..value..")"
end

-- Dissect: Tt Exempt
nasdaq_utp_input_utp_v4_0_b.tt_exempt.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.tt_exempt.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.tt_exempt.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.tt_exempt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.tt_exempt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: The SoupBinTCP login username, padded on the right with spaces

nasdaq_utp_input_utp_v4_0_b.username = {}

-- Size: Username
nasdaq_utp_input_utp_v4_0_b.username.size = 6

-- Display: Username
nasdaq_utp_input_utp_v4_0_b.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_utp_input_utp_v4_0_b.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utp_input_utp_v4_0_b.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: UTP Participant Input protocol version, a one-byte alpha field ("1")

nasdaq_utp_input_utp_v4_0_b.version = {}

-- Size: Version
nasdaq_utp_input_utp_v4_0_b.version.size = 1

-- Parse: Version
nasdaq_utp_input_utp_v4_0_b.version.parse = TvbRange.string

-- Display: Version
nasdaq_utp_input_utp_v4_0_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_utp_input_utp_v4_0_b.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.version.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.version.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Trade Volume

nasdaq_utp_input_utp_v4_0_b.volume = {}

-- Size: Volume
nasdaq_utp_input_utp_v4_0_b.volume.size = 4

-- Parse: Volume
nasdaq_utp_input_utp_v4_0_b.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_utp_input_utp_v4_0_b.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_utp_input_utp_v4_0_b.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.volume.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Fractional: Trade Volume (implied 6 decimals)

nasdaq_utp_input_utp_v4_0_b.volume_fractional = {}

-- Size: Volume Fractional
nasdaq_utp_input_utp_v4_0_b.volume_fractional.size = 8

-- Parse: Volume Fractional
nasdaq_utp_input_utp_v4_0_b.volume_fractional.parse = TvbRange.uint64

-- Display: Volume Fractional
nasdaq_utp_input_utp_v4_0_b.volume_fractional.display = function(value)
  return "Volume Fractional: "..value
end

-- Translate: Volume Fractional
nasdaq_utp_input_utp_v4_0_b.volume_fractional.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Volume Fractional
nasdaq_utp_input_utp_v4_0_b.volume_fractional.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.volume_fractional.size
  local range = buffer(offset, length)
  local raw = nasdaq_utp_input_utp_v4_0_b.volume_fractional.parse(range)
  local value = nasdaq_utp_input_utp_v4_0_b.volume_fractional.translate(raw)
  local display = nasdaq_utp_input_utp_v4_0_b.volume_fractional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.volume_fractional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warning Code: Warning Code (typically 101 for excess odd-lot levels)

nasdaq_utp_input_utp_v4_0_b.warning_code = {}

-- Size: Warning Code
nasdaq_utp_input_utp_v4_0_b.warning_code.size = 2

-- Parse: Warning Code
nasdaq_utp_input_utp_v4_0_b.warning_code.parse = TvbRange.uint

-- Display: Warning Code
nasdaq_utp_input_utp_v4_0_b.warning_code.display = function(value)
  return "Warning Code: "..value
end

-- Dissect: Warning Code
nasdaq_utp_input_utp_v4_0_b.warning_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utp_input_utp_v4_0_b.warning_code.size
  local range = buffer(offset, length)
  local value = nasdaq_utp_input_utp_v4_0_b.warning_code.parse(range)
  local display = nasdaq_utp_input_utp_v4_0_b.warning_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.warning_code, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq Utp Input Utp 4.0.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP End of Session Packet

nasdaq_utp_input_utp_v4_0_b.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_utp_input_utp_v4_0_b.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_utp_input_utp_v4_0_b.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_utp_input_utp_v4_0_b.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP Server Heartbeat Packet

nasdaq_utp_input_utp_v4_0_b.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_utp_input_utp_v4_0_b.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_utp_input_utp_v4_0_b.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_utp_input_utp_v4_0_b.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Rejected Packet: SoupBinTCP Login Rejected Packet

nasdaq_utp_input_utp_v4_0_b.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.size =
  nasdaq_utp_input_utp_v4_0_b.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = nasdaq_utp_input_utp_v4_0_b.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: SoupBinTCP Login Accepted Packet

nasdaq_utp_input_utp_v4_0_b.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.size =
  nasdaq_utp_input_utp_v4_0_b.accepted_session.size + 
  nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_utp_input_utp_v4_0_b.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_utp_input_utp_v4_0_b.accepted_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: SoupBinTCP Debug Packet (free-form text)

nasdaq_utp_input_utp_v4_0_b.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_utp_input_utp_v4_0_b.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_utp_input_utp_v4_0_b.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_utp_input_utp_v4_0_b.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_utp_input_utp_v4_0_b.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_utp_input_utp_v4_0_b.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol State Inquiry Response Message: Symbol State Inquiry Response Message (cS). Sent
-- unsequenced in response to a CS inquiry. Carries next expected tradeId, next actionSequence, and
-- the symbolState.

nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message = {}

-- Size: Symbol State Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.next_trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.next_action_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_state.size

-- Display: Symbol State Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol State Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Next Trade Id: int
  index, next_trade_id = nasdaq_utp_input_utp_v4_0_b.next_trade_id.dissect(buffer, index, packet, parent)

  -- Next Action Sequence: int
  index, next_action_sequence = nasdaq_utp_input_utp_v4_0_b.next_action_sequence.dissect(buffer, index, packet, parent)

  -- Symbol State: byte
  index, symbol_state = nasdaq_utp_input_utp_v4_0_b.symbol_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol State Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state_inquiry_response_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Inquiry Response Message: Sequence Inquiry Response Message (cC). Sent unsequenced in
-- response to a CC inquiry. Carries the next expected feedSequence, last partToken received, and
-- the present SIP state.

nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message = {}

-- Size: Sequence Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_state.size

-- Display: Sequence Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Sip State: byte
  index, sip_state = nasdaq_utp_input_utp_v4_0_b.sip_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Inquiry Response Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_inquiry_response_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: End Of Day Message (cF). SIP signals it has no further data or control
-- messages for the day and is shutting down.

nasdaq_utp_input_utp_v4_0_b.end_of_day_message = {}

-- Size: End Of Day Message
nasdaq_utp_input_utp_v4_0_b.end_of_day_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size

-- Display: End Of Day Message
nasdaq_utp_input_utp_v4_0_b.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
nasdaq_utp_input_utp_v4_0_b.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
nasdaq_utp_input_utp_v4_0_b.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.end_of_day_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: Start Of Day Message (cE). SIP signals it is open and ready to receive
-- messages from participants.

nasdaq_utp_input_utp_v4_0_b.start_of_day_message = {}

-- Size: Start Of Day Message
nasdaq_utp_input_utp_v4_0_b.start_of_day_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size

-- Display: Start Of Day Message
nasdaq_utp_input_utp_v4_0_b.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
nasdaq_utp_input_utp_v4_0_b.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
nasdaq_utp_input_utp_v4_0_b.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.start_of_day_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return Control Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload = {}

-- Dispatch: Return Control Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload.dispatch = {
  ["E"] = nasdaq_utp_input_utp_v4_0_b.start_of_day_message.dissect,
  ["F"] = nasdaq_utp_input_utp_v4_0_b.end_of_day_message.dissect,
  ["C"] = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_response_message.dissect,
  ["S"] = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_response_message.dissect,
}

-- Dissect: Return Control Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload.dissect = function(buffer, offset, packet, parent, return_control_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload.dispatch[return_control_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Return Control Messages Message: Return Control Messages Sip→ Participant Message Category C
-- Lowercase

nasdaq_utp_input_utp_v4_0_b.return_control_messages_message = {}

-- Calculate size of: Return Control Messages Message
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.size

  -- Calculate runtime size of Return Control Messages Message Payload field
  local return_control_messages_message_payload_offset = offset + index
  local return_control_messages_message_payload_type = buffer(return_control_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload.size(buffer, return_control_messages_message_payload_offset, return_control_messages_message_payload_type)

  return index
end

-- Display: Return Control Messages Message
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Control Messages Message
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Return Control Messages Message Type: 1 Byte Ascii String
  index, return_control_messages_message_type = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_type.dissect(buffer, index, packet, parent)

  -- Return Control Messages Message Payload: Runtime Type with 4 branches
  index = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message_payload.dissect(buffer, index, packet, parent, return_control_messages_message_type)

  return index
end

-- Dissect: Return Control Messages Message
nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_control_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adf Mpid Return Price Level Attachment: ADF MPID return price level attachment of the Participant
-- Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this form.

nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment = {}

-- Size: Adf Mpid Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_side.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size + 
  nasdaq_utp_input_utp_v4_0_b.mpid.size

-- Display: Adf Mpid Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adf Mpid Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.fields = function(buffer, offset, packet, parent, adf_mpid_return_price_level_attachment_index)
  local index = offset

  -- Implicit Adf Mpid Return Price Level Attachment Index
  if adf_mpid_return_price_level_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.adf_mpid_return_price_level_attachment_index, adf_mpid_return_price_level_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Side: byte
  index, ol_side = nasdaq_utp_input_utp_v4_0_b.ol_side.dissect(buffer, index, packet, parent)

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Adf Mpid Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.dissect = function(buffer, offset, packet, parent, adf_mpid_return_price_level_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.adf_mpid_return_price_level_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.fields(buffer, offset, packet, parent, adf_mpid_return_price_level_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.fields(buffer, offset, packet, parent, adf_mpid_return_price_level_attachment_index)
  end
end

-- ***********************************************************************
-- Long Form Return Price Level Attachment: Long-form return price level attachment of the
-- Participant Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this
-- form.

nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment = {}

-- Size: Long Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_side.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Long Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.fields = function(buffer, offset, packet, parent, long_form_return_price_level_attachment_index)
  local index = offset

  -- Implicit Long Form Return Price Level Attachment Index
  if long_form_return_price_level_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.long_form_return_price_level_attachment_index, long_form_return_price_level_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Side: byte
  index, ol_side = nasdaq_utp_input_utp_v4_0_b.ol_side.dissect(buffer, index, packet, parent)

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.dissect = function(buffer, offset, packet, parent, long_form_return_price_level_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.long_form_return_price_level_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.fields(buffer, offset, packet, parent, long_form_return_price_level_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.fields(buffer, offset, packet, parent, long_form_return_price_level_attachment_index)
  end
end

-- ***********************************************************************
-- Short Form Return Price Level Attachment: Short-form return price level attachment of the
-- Participant Input Warning. Repeats olAttachmentCount times when olAttachmenType selects this
-- form.

nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment = {}

-- Size: Short Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_side.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_price_short.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Short Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.fields = function(buffer, offset, packet, parent, short_form_return_price_level_attachment_index)
  local index = offset

  -- Implicit Short Form Return Price Level Attachment Index
  if short_form_return_price_level_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.short_form_return_price_level_attachment_index, short_form_return_price_level_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Side: byte
  index, ol_side = nasdaq_utp_input_utp_v4_0_b.ol_side.dissect(buffer, index, packet, parent)

  -- Ol Price Short: short
  index, ol_price_short = nasdaq_utp_input_utp_v4_0_b.ol_price_short.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Form Return Price Level Attachment
nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.dissect = function(buffer, offset, packet, parent, short_form_return_price_level_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.short_form_return_price_level_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.fields(buffer, offset, packet, parent, short_form_return_price_level_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.fields(buffer, offset, packet, parent, short_form_return_price_level_attachment_index)
  end
end

-- ***********************************************************************
-- Participant Input Warning Message: Participant Input Warning Message (aW). Sent when an inbound
-- quote message would exceed odd-lot price-level limits. Carries the unprocessed price levels as an
-- array of olAttachmentCount attachments whose form is selected by olAttachmenType (2=Short,
-- 3=Long, 5=ADF MPID).

nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message = {}

-- Calculate size of: Participant Input Warning Message
nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.sip_time.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.warning_code.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.size

  local ol_attachmen_type = buffer(offset + 39, 1):string()

  if ol_attachmen_type == "2" then
    -- Calculate field size from count
    local short_form_return_price_level_attachment_count = buffer(offset + index - 2, 2):uint()
    index = index + short_form_return_price_level_attachment_count * 5

  end

  local ol_attachmen_type = buffer(offset + 39, 1):string()

  if ol_attachmen_type == "3" then
    -- Calculate field size from count
    local long_form_return_price_level_attachment_count = buffer(offset + 40, 2):uint()
    index = index + long_form_return_price_level_attachment_count * 11

  end

  local ol_attachmen_type = buffer(offset + 39, 1):string()

  if ol_attachmen_type == "5" then
    -- Calculate field size from count
    local adf_mpid_return_price_level_attachment_count = buffer(offset + 40, 2):uint()
    index = index + adf_mpid_return_price_level_attachment_count * 15

  end

  return index
end

-- Display: Participant Input Warning Message
nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Input Warning Message
nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Warning Code: short
  index, warning_code = nasdaq_utp_input_utp_v4_0_b.warning_code.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Ol Attachmen Type: byte
  index, ol_attachmen_type = nasdaq_utp_input_utp_v4_0_b.ol_attachmen_type.dissect(buffer, index, packet, parent)

  -- Ol Attachment Count: short
  index, ol_attachment_count = nasdaq_utp_input_utp_v4_0_b.ol_attachment_count.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Short Form Return Price Level Attachment
  local short_form_return_price_level_attachment = nil

  local short_form_return_price_level_attachment_exists = ol_attachmen_type == "2"

  if short_form_return_price_level_attachment_exists then

    -- Repeating: Short Form Return Price Level Attachment
    for short_form_return_price_level_attachment_index = 1, ol_attachment_count do
      index, short_form_return_price_level_attachment = nasdaq_utp_input_utp_v4_0_b.short_form_return_price_level_attachment.dissect(buffer, index, packet, parent, short_form_return_price_level_attachment_index)
    end
  end

  -- Runtime optional field: Long Form Return Price Level Attachment
  local long_form_return_price_level_attachment = nil

  local long_form_return_price_level_attachment_exists = ol_attachmen_type == "3"

  if long_form_return_price_level_attachment_exists then

    -- Repeating: Long Form Return Price Level Attachment
    for long_form_return_price_level_attachment_index = 1, ol_attachment_count do
      index, long_form_return_price_level_attachment = nasdaq_utp_input_utp_v4_0_b.long_form_return_price_level_attachment.dissect(buffer, index, packet, parent, long_form_return_price_level_attachment_index)
    end
  end

  -- Runtime optional field: Adf Mpid Return Price Level Attachment
  local adf_mpid_return_price_level_attachment = nil

  local adf_mpid_return_price_level_attachment_exists = ol_attachmen_type == "5"

  if adf_mpid_return_price_level_attachment_exists then

    -- Repeating: Adf Mpid Return Price Level Attachment
    for adf_mpid_return_price_level_attachment_index = 1, ol_attachment_count do
      index, adf_mpid_return_price_level_attachment = nasdaq_utp_input_utp_v4_0_b.adf_mpid_return_price_level_attachment.dissect(buffer, index, packet, parent, adf_mpid_return_price_level_attachment_index)
    end
  end

  return index
end

-- Dissect: Participant Input Warning Message
nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.participant_input_warning_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Acknowledgement Message: Sequence Acknowledgement Message (aK). SIP positively
-- acknowledges receipt of an inbound message when the port is configured for acknowledgements.

nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message = {}

-- Size: Sequence Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size

-- Display: Sequence Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_acknowledgement_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message: Reject Message (aR). SIP returns this message when an inbound message is
-- rejected. syntaxViolation 'Y' indicates a syntax error and the port will be disconnected.

nasdaq_utp_input_utp_v4_0_b.reject_message = {}

-- Size: Reject Message
nasdaq_utp_input_utp_v4_0_b.reject_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.reject_code.size + 
  nasdaq_utp_input_utp_v4_0_b.syntax_violation.size

-- Display: Reject Message
nasdaq_utp_input_utp_v4_0_b.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
nasdaq_utp_input_utp_v4_0_b.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Reject Code: short
  index, reject_code = nasdaq_utp_input_utp_v4_0_b.reject_code.dissect(buffer, index, packet, parent)

  -- Syntax Violation: byte
  index, syntax_violation = nasdaq_utp_input_utp_v4_0_b.syntax_violation.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
nasdaq_utp_input_utp_v4_0_b.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reject_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return Market Closed Message: Return Market Closed Message (aY). SIP confirms market is closed.

nasdaq_utp_input_utp_v4_0_b.return_market_closed_message = {}

-- Size: Return Market Closed Message
nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size

-- Display: Return Market Closed Message
nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Market Closed Message
nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Return Market Closed Message
nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_closed_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return Market Open Message: Return Market Open Message (aX). SIP confirms market is open.

nasdaq_utp_input_utp_v4_0_b.return_market_open_message = {}

-- Size: Return Market Open Message
nasdaq_utp_input_utp_v4_0_b.return_market_open_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size

-- Display: Return Market Open Message
nasdaq_utp_input_utp_v4_0_b.return_market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Market Open Message
nasdaq_utp_input_utp_v4_0_b.return_market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Return Market Open Message
nasdaq_utp_input_utp_v4_0_b.return_market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_open_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_market_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return Market Center Trading Action Acknowledgement Message: Market Center Trading Action
-- Acknowledgement Message (aJ). Acknowledges a Market Center Trading Action (AJ).

nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message = {}

-- Size: Return Market Center Trading Action Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.action.size + 
  nasdaq_utp_input_utp_v4_0_b.action_time.size

-- Display: Return Market Center Trading Action Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Market Center Trading Action Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Action: byte
  index, action = nasdaq_utp_input_utp_v4_0_b.action.dissect(buffer, index, packet, parent)

  -- Action Time: long
  index, action_time = nasdaq_utp_input_utp_v4_0_b.action_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Return Market Center Trading Action Acknowledgement Message
nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_market_center_trading_action_acknowledgement_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return General Administrative Message: Return General Administrative Message (aA). SIP returns
-- free-form text to the participant. Originator Id is SU.

nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message = {}

-- Size: Return General Administrative Message
nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.sip_time.size + 
  nasdaq_utp_input_utp_v4_0_b.text_len.size + 
  nasdaq_utp_input_utp_v4_0_b.text.size

-- Display: Return General Administrative Message
nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return General Administrative Message
nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Sip Time: long
  index, sip_time = nasdaq_utp_input_utp_v4_0_b.sip_time.dissect(buffer, index, packet, parent)

  -- Text Len: short
  index, text_len = nasdaq_utp_input_utp_v4_0_b.text_len.dissect(buffer, index, packet, parent)

  -- Text: varbyte[]
  index, text = nasdaq_utp_input_utp_v4_0_b.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Return General Administrative Message
nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_general_administrative_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Return Administrative Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload = {}

-- Dispatch: Return Administrative Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload.dispatch = {
  ["A"] = nasdaq_utp_input_utp_v4_0_b.return_general_administrative_message.dissect,
  ["J"] = nasdaq_utp_input_utp_v4_0_b.return_market_center_trading_action_acknowledgement_message.dissect,
  ["X"] = nasdaq_utp_input_utp_v4_0_b.return_market_open_message.dissect,
  ["Y"] = nasdaq_utp_input_utp_v4_0_b.return_market_closed_message.dissect,
  ["R"] = nasdaq_utp_input_utp_v4_0_b.reject_message.dissect,
  ["K"] = nasdaq_utp_input_utp_v4_0_b.sequence_acknowledgement_message.dissect,
  ["W"] = nasdaq_utp_input_utp_v4_0_b.participant_input_warning_message.dissect,
}

-- Dissect: Return Administrative Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload.dissect = function(buffer, offset, packet, parent, return_administrative_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload.dispatch[return_administrative_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Return Administrative Messages Message: Return Administrative Messages Sip→ Participant Message
-- Category A Lowercase

nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message = {}

-- Calculate size of: Return Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.size

  -- Calculate runtime size of Return Administrative Messages Message Payload field
  local return_administrative_messages_message_payload_offset = offset + index
  local return_administrative_messages_message_payload_type = buffer(return_administrative_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload.size(buffer, return_administrative_messages_message_payload_offset, return_administrative_messages_message_payload_type)

  return index
end

-- Display: Return Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Return Administrative Messages Message Type: 1 Byte Ascii String
  index, return_administrative_messages_message_type = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_type.dissect(buffer, index, packet, parent)

  -- Return Administrative Messages Message Payload: Runtime Type with 7 branches
  index = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message_payload.dissect(buffer, index, packet, parent, return_administrative_messages_message_type)

  return index
end

-- Dissect: Return Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.return_administrative_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Participant Reporting Message: End Of Participant Reporting Message (CG). Participant
-- signals it has finished reporting for the session.

nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message = {}

-- Size: End Of Participant Reporting Message
nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size

-- Display: End Of Participant Reporting Message
nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Participant Reporting Message
nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Participant Reporting Message
nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.end_of_participant_reporting_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol State Inquiry Message: Symbol State Inquiry Message (CS). Participant requests current
-- per-symbol state from SIP.

nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message = {}

-- Size: Symbol State Inquiry Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size

-- Display: Symbol State Inquiry Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol State Inquiry Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol State Inquiry Message
nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.symbol_state_inquiry_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Inquiry Message: Sequence Inquiry Message (CC). Participant requests current expected
-- sequence number from SIP.

nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message = {}

-- Size: Sequence Inquiry Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size

-- Display: Sequence Inquiry Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Inquiry Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Inquiry Message
nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.sequence_inquiry_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inbound Control Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload = {}

-- Dispatch: Inbound Control Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload.dispatch = {
  ["C"] = nasdaq_utp_input_utp_v4_0_b.sequence_inquiry_message.dissect,
  ["S"] = nasdaq_utp_input_utp_v4_0_b.symbol_state_inquiry_message.dissect,
  ["G"] = nasdaq_utp_input_utp_v4_0_b.end_of_participant_reporting_message.dissect,
}

-- Dissect: Inbound Control Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload.dissect = function(buffer, offset, packet, parent, inbound_control_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload.dispatch[inbound_control_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Inbound Control Messages Message: Inbound Control Messages Participant→ Sip— Sequence And Symbol
-- State Inquiries

nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message = {}

-- Calculate size of: Inbound Control Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.size

  -- Calculate runtime size of Inbound Control Messages Message Payload field
  local inbound_control_messages_message_payload_offset = offset + index
  local inbound_control_messages_message_payload_type = buffer(inbound_control_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload.size(buffer, inbound_control_messages_message_payload_offset, inbound_control_messages_message_payload_type)

  return index
end

-- Display: Inbound Control Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inbound Control Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inbound Control Messages Message Type: 1 Byte Ascii String
  index, inbound_control_messages_message_type = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_type.dissect(buffer, index, packet, parent)

  -- Inbound Control Messages Message Payload: Runtime Type with 3 branches
  index = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message_payload.dissect(buffer, index, packet, parent, inbound_control_messages_message_type)

  return index
end

-- Dissect: Inbound Control Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_control_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Collar Message: Auction Collar Message (AE). Listing market provides new Price Protection
-- Limits used during LULD trading pauses (and during extended operational hours).

nasdaq_utp_input_utp_v4_0_b.auction_collar_message = {}

-- Size: Auction Collar Message
nasdaq_utp_input_utp_v4_0_b.auction_collar_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.action_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.collar_reference_price.size + 
  nasdaq_utp_input_utp_v4_0_b.collar_up_price.size + 
  nasdaq_utp_input_utp_v4_0_b.collar_down_price.size + 
  nasdaq_utp_input_utp_v4_0_b.collar_extension.size

-- Display: Auction Collar Message
nasdaq_utp_input_utp_v4_0_b.auction_collar_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Collar Message
nasdaq_utp_input_utp_v4_0_b.auction_collar_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Action Sequence: int
  index, action_sequence = nasdaq_utp_input_utp_v4_0_b.action_sequence.dissect(buffer, index, packet, parent)

  -- Collar Reference Price: long
  index, collar_reference_price = nasdaq_utp_input_utp_v4_0_b.collar_reference_price.dissect(buffer, index, packet, parent)

  -- Collar Up Price: long
  index, collar_up_price = nasdaq_utp_input_utp_v4_0_b.collar_up_price.dissect(buffer, index, packet, parent)

  -- Collar Down Price: long
  index, collar_down_price = nasdaq_utp_input_utp_v4_0_b.collar_down_price.dissect(buffer, index, packet, parent)

  -- Collar Extension: byte
  index, collar_extension = nasdaq_utp_input_utp_v4_0_b.collar_extension.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Collar Message
nasdaq_utp_input_utp_v4_0_b.auction_collar_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.auction_collar_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.auction_collar_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.auction_collar_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.auction_collar_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Closed Message: Market Closed Message (AY). Indicates the trading session is ready to
-- close.

nasdaq_utp_input_utp_v4_0_b.market_closed_message = {}

-- Size: Market Closed Message
nasdaq_utp_input_utp_v4_0_b.market_closed_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size

-- Display: Market Closed Message
nasdaq_utp_input_utp_v4_0_b.market_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Closed Message
nasdaq_utp_input_utp_v4_0_b.market_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Closed Message
nasdaq_utp_input_utp_v4_0_b.market_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.market_closed_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.market_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.market_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.market_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Open Message: Market Open Message (AX). Indicates participant quotes should be marked as
-- opened.

nasdaq_utp_input_utp_v4_0_b.market_open_message = {}

-- Size: Market Open Message
nasdaq_utp_input_utp_v4_0_b.market_open_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size

-- Display: Market Open Message
nasdaq_utp_input_utp_v4_0_b.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
nasdaq_utp_input_utp_v4_0_b.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
nasdaq_utp_input_utp_v4_0_b.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.market_open_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- T 1 Adjusted Closing Price Message: T1 Adjusted Closing Price Message (AN). Listing market
-- provides closing price for LULD calculations.

nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message = {}

-- Size: T 1 Adjusted Closing Price Message
nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size

-- Display: T 1 Adjusted Closing Price Message
nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: T 1 Adjusted Closing Price Message
nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: T 1 Adjusted Closing Price Message
nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.t_1_adjusted_closing_price_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Opening Reference Midpoint Price Message: Opening Reference Midpoint Price Message (AM). Listing
-- market provides midpoint reference price for LULD calculations.

nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message = {}

-- Size: Opening Reference Midpoint Price Message
nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size

-- Display: Opening Reference Midpoint Price Message
nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Opening Reference Midpoint Price Message
nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Opening Reference Midpoint Price Message
nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.opening_reference_midpoint_price_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: Reg SHO Short Sale Price Test
-- Restricted Indicator Message (AV). Notifies that a security has breached the short sale price
-- test threshold.

nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Action: byte
  index, action = nasdaq_utp_input_utp_v4_0_b.action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Center Mass Trading Action Message: Market Center Mass Trading Action Message (AU).
-- Applies action across a range of securities. No acknowledgement is returned.

nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message = {}

-- Size: Market Center Mass Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.first_security.size + 
  nasdaq_utp_input_utp_v4_0_b.last_security.size + 
  nasdaq_utp_input_utp_v4_0_b.action.size + 
  nasdaq_utp_input_utp_v4_0_b.action_time.size

-- Display: Market Center Mass Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Center Mass Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- First Security: byte[]
  index, first_security = nasdaq_utp_input_utp_v4_0_b.first_security.dissect(buffer, index, packet, parent)

  -- Last Security: byte[]
  index, last_security = nasdaq_utp_input_utp_v4_0_b.last_security.dissect(buffer, index, packet, parent)

  -- Action: byte
  index, action = nasdaq_utp_input_utp_v4_0_b.action.dissect(buffer, index, packet, parent)

  -- Action Time: long
  index, action_time = nasdaq_utp_input_utp_v4_0_b.action_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Center Mass Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.market_center_mass_trading_action_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Center Trading Action Message: Market Center Trading Action Message (AJ).
-- Participant-specific trading halt on the participant's own market only.

nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message = {}

-- Size: Market Center Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.action.size + 
  nasdaq_utp_input_utp_v4_0_b.action_time.size

-- Display: Market Center Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Center Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Action: byte
  index, action = nasdaq_utp_input_utp_v4_0_b.action.dissect(buffer, index, packet, parent)

  -- Action Time: long
  index, action_time = nasdaq_utp_input_utp_v4_0_b.action_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Center Trading Action Message
nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.market_center_trading_action_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: Trading Action Message (AO). Listing market notifies SIP of halts and
-- other trading state events.

nasdaq_utp_input_utp_v4_0_b.trading_action_message = {}

-- Size: Trading Action Message
nasdaq_utp_input_utp_v4_0_b.trading_action_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.action.size + 
  nasdaq_utp_input_utp_v4_0_b.action_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.action_time.size + 
  nasdaq_utp_input_utp_v4_0_b.reason.size

-- Display: Trading Action Message
nasdaq_utp_input_utp_v4_0_b.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
nasdaq_utp_input_utp_v4_0_b.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Action: byte
  index, action = nasdaq_utp_input_utp_v4_0_b.action.dissect(buffer, index, packet, parent)

  -- Action Sequence: int
  index, action_sequence = nasdaq_utp_input_utp_v4_0_b.action_sequence.dissect(buffer, index, packet, parent)

  -- Action Time: long
  index, action_time = nasdaq_utp_input_utp_v4_0_b.action_time.dissect(buffer, index, packet, parent)

  -- Reason: byte[]
  index, reason = nasdaq_utp_input_utp_v4_0_b.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
nasdaq_utp_input_utp_v4_0_b.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.trading_action_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- General Administrative Message: General Administrative Message (AA). Delivers free-form text
-- information that does not fit other admin categories. Variable-length text field with length in
-- textLen.

nasdaq_utp_input_utp_v4_0_b.general_administrative_message = {}

-- Size: General Administrative Message
nasdaq_utp_input_utp_v4_0_b.general_administrative_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.text_len.size + 
  nasdaq_utp_input_utp_v4_0_b.text.size

-- Display: General Administrative Message
nasdaq_utp_input_utp_v4_0_b.general_administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Administrative Message
nasdaq_utp_input_utp_v4_0_b.general_administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Text Len: short
  index, text_len = nasdaq_utp_input_utp_v4_0_b.text_len.dissect(buffer, index, packet, parent)

  -- Text: varbyte[]
  index, text = nasdaq_utp_input_utp_v4_0_b.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: General Administrative Message
nasdaq_utp_input_utp_v4_0_b.general_administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.general_administrative_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.general_administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.general_administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.general_administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inbound Administrative Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload = {}

-- Dispatch: Inbound Administrative Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload.dispatch = {
  ["A"] = nasdaq_utp_input_utp_v4_0_b.general_administrative_message.dissect,
  ["O"] = nasdaq_utp_input_utp_v4_0_b.trading_action_message.dissect,
  ["J"] = nasdaq_utp_input_utp_v4_0_b.market_center_trading_action_message.dissect,
  ["U"] = nasdaq_utp_input_utp_v4_0_b.market_center_mass_trading_action_message.dissect,
  ["V"] = nasdaq_utp_input_utp_v4_0_b.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["M"] = nasdaq_utp_input_utp_v4_0_b.opening_reference_midpoint_price_message.dissect,
  ["N"] = nasdaq_utp_input_utp_v4_0_b.t_1_adjusted_closing_price_message.dissect,
  ["X"] = nasdaq_utp_input_utp_v4_0_b.market_open_message.dissect,
  ["Y"] = nasdaq_utp_input_utp_v4_0_b.market_closed_message.dissect,
  ["E"] = nasdaq_utp_input_utp_v4_0_b.auction_collar_message.dissect,
}

-- Dissect: Inbound Administrative Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload.dissect = function(buffer, offset, packet, parent, inbound_administrative_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload.dispatch[inbound_administrative_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Inbound Administrative Messages Message: Inbound Administrative Messages Participant→ Sip

nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message = {}

-- Calculate size of: Inbound Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.size

  -- Calculate runtime size of Inbound Administrative Messages Message Payload field
  local inbound_administrative_messages_message_payload_offset = offset + index
  local inbound_administrative_messages_message_payload_type = buffer(inbound_administrative_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload.size(buffer, inbound_administrative_messages_message_payload_offset, inbound_administrative_messages_message_payload_type)

  return index
end

-- Display: Inbound Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inbound Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inbound Administrative Messages Message Type: 1 Byte Ascii String
  index, inbound_administrative_messages_message_type = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_type.dissect(buffer, index, packet, parent)

  -- Inbound Administrative Messages Message Payload: Runtime Type with 10 branches
  index = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message_payload.dissect(buffer, index, packet, parent, inbound_administrative_messages_message_type)

  return index
end

-- Dissect: Inbound Administrative Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_administrative_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional As Of Trade Report Message: Fractional As/Of Trade Report Message (TQ).

nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message = {}

-- Size: Fractional As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size + 
  nasdaq_utp_input_utp_v4_0_b.volume_fractional.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_time.size + 
  nasdaq_utp_input_utp_v4_0_b.reversal.size

-- Display: Fractional As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Tt Exempt: byte
  index, tt_exempt = nasdaq_utp_input_utp_v4_0_b.tt_exempt.dissect(buffer, index, packet, parent)

  -- Trcond: byte[]
  index, trcond = nasdaq_utp_input_utp_v4_0_b.trcond.dissect(buffer, index, packet, parent)

  -- Ssday: short
  index, ssday = nasdaq_utp_input_utp_v4_0_b.ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  -- Volume Fractional: long
  index, volume_fractional = nasdaq_utp_input_utp_v4_0_b.volume_fractional.dissect(buffer, index, packet, parent)

  -- Trade Time: long
  index, trade_time = nasdaq_utp_input_utp_v4_0_b.trade_time.dissect(buffer, index, packet, parent)

  -- Reversal: byte
  index, reversal = nasdaq_utp_input_utp_v4_0_b.reversal.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_as_of_trade_report_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Correction Message: Fractional Trade Correction Message (TP).

nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message = {}

-- Size: Fractional Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_price.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.size + 
  nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.new_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.new_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.new_price.size + 
  nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.size

-- Display: Fractional Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Orig Tt Exempt: byte
  index, orig_tt_exempt = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.dissect(buffer, index, packet, parent)

  -- Orig Trcond: byte[]
  index, orig_trcond = nasdaq_utp_input_utp_v4_0_b.orig_trcond.dissect(buffer, index, packet, parent)

  -- Orig Ssday: short
  index, orig_ssday = nasdaq_utp_input_utp_v4_0_b.orig_ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Orig Price: long
  index, orig_price = nasdaq_utp_input_utp_v4_0_b.orig_price.dissect(buffer, index, packet, parent)

  -- Orig Volume Fractional: long
  index, orig_volume_fractional = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.dissect(buffer, index, packet, parent)

  -- New Tt Exempt: byte
  index, new_tt_exempt = nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.dissect(buffer, index, packet, parent)

  -- New Trcond: byte[]
  index, new_trcond = nasdaq_utp_input_utp_v4_0_b.new_trcond.dissect(buffer, index, packet, parent)

  -- New Ssday: short
  index, new_ssday = nasdaq_utp_input_utp_v4_0_b.new_ssday.dissect(buffer, index, packet, parent)

  -- New Price: long
  index, new_price = nasdaq_utp_input_utp_v4_0_b.new_price.dissect(buffer, index, packet, parent)

  -- New Volume Fractional: long
  index, new_volume_fractional = nasdaq_utp_input_utp_v4_0_b.new_volume_fractional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_trade_correction_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Cancel Error Message: Fractional Trade Cancel/Error Message (TO).

nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message = {}

-- Size: Fractional Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.cancel_type.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_side.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_price.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.size

-- Display: Fractional Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Cancel Type: byte
  index, cancel_type = nasdaq_utp_input_utp_v4_0_b.cancel_type.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Orig Tt Exempt: byte
  index, orig_tt_exempt = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.dissect(buffer, index, packet, parent)

  -- Orig Trcond: byte[]
  index, orig_trcond = nasdaq_utp_input_utp_v4_0_b.orig_trcond.dissect(buffer, index, packet, parent)

  -- Orig Ssday: short
  index, orig_ssday = nasdaq_utp_input_utp_v4_0_b.orig_ssday.dissect(buffer, index, packet, parent)

  -- Orig Side: byte
  index, orig_side = nasdaq_utp_input_utp_v4_0_b.orig_side.dissect(buffer, index, packet, parent)

  -- Orig Price: long
  index, orig_price = nasdaq_utp_input_utp_v4_0_b.orig_price.dissect(buffer, index, packet, parent)

  -- Orig Volume Fractional: long
  index, orig_volume_fractional = nasdaq_utp_input_utp_v4_0_b.orig_volume_fractional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Regular Trade Report Message: Fractional Regular Trade Report Message (TK). Last sale
-- report with implied 6-decimal fractional volume.

nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message = {}

-- Size: Fractional Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size + 
  nasdaq_utp_input_utp_v4_0_b.volume_fractional.size

-- Display: Fractional Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Tt Exempt: byte
  index, tt_exempt = nasdaq_utp_input_utp_v4_0_b.tt_exempt.dissect(buffer, index, packet, parent)

  -- Trcond: byte[]
  index, trcond = nasdaq_utp_input_utp_v4_0_b.trcond.dissect(buffer, index, packet, parent)

  -- Ssday: short
  index, ssday = nasdaq_utp_input_utp_v4_0_b.ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  -- Volume Fractional: long
  index, volume_fractional = nasdaq_utp_input_utp_v4_0_b.volume_fractional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.fractional_regular_trade_report_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- As Of Trade Report Message: As/Of Trade Report Message (TH). Reports a trade from a prior session
-- date.

nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message = {}

-- Size: As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size + 
  nasdaq_utp_input_utp_v4_0_b.volume.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_time.size + 
  nasdaq_utp_input_utp_v4_0_b.reversal.size

-- Display: As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Tt Exempt: byte
  index, tt_exempt = nasdaq_utp_input_utp_v4_0_b.tt_exempt.dissect(buffer, index, packet, parent)

  -- Trcond: byte[]
  index, trcond = nasdaq_utp_input_utp_v4_0_b.trcond.dissect(buffer, index, packet, parent)

  -- Ssday: short
  index, ssday = nasdaq_utp_input_utp_v4_0_b.ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  -- Volume: int
  index, volume = nasdaq_utp_input_utp_v4_0_b.volume.dissect(buffer, index, packet, parent)

  -- Trade Time: long
  index, trade_time = nasdaq_utp_input_utp_v4_0_b.trade_time.dissect(buffer, index, packet, parent)

  -- Reversal: byte
  index, reversal = nasdaq_utp_input_utp_v4_0_b.reversal.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: As Of Trade Report Message
nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.as_of_trade_report_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: Trade Correction Message (TJ). Corrects a previously delivered trade
-- with new values.

nasdaq_utp_input_utp_v4_0_b.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.trade_correction_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_price.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_volume.size + 
  nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.new_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.new_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.new_price.size + 
  nasdaq_utp_input_utp_v4_0_b.new_volume.size

-- Display: Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Orig Tt Exempt: byte
  index, orig_tt_exempt = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.dissect(buffer, index, packet, parent)

  -- Orig Trcond: byte[]
  index, orig_trcond = nasdaq_utp_input_utp_v4_0_b.orig_trcond.dissect(buffer, index, packet, parent)

  -- Orig Ssday: short
  index, orig_ssday = nasdaq_utp_input_utp_v4_0_b.orig_ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Orig Price: long
  index, orig_price = nasdaq_utp_input_utp_v4_0_b.orig_price.dissect(buffer, index, packet, parent)

  -- Orig Volume: int
  index, orig_volume = nasdaq_utp_input_utp_v4_0_b.orig_volume.dissect(buffer, index, packet, parent)

  -- New Tt Exempt: byte
  index, new_tt_exempt = nasdaq_utp_input_utp_v4_0_b.new_tt_exempt.dissect(buffer, index, packet, parent)

  -- New Trcond: byte[]
  index, new_trcond = nasdaq_utp_input_utp_v4_0_b.new_trcond.dissect(buffer, index, packet, parent)

  -- New Ssday: short
  index, new_ssday = nasdaq_utp_input_utp_v4_0_b.new_ssday.dissect(buffer, index, packet, parent)

  -- New Price: long
  index, new_price = nasdaq_utp_input_utp_v4_0_b.new_price.dissect(buffer, index, packet, parent)

  -- New Volume: int
  index, new_volume = nasdaq_utp_input_utp_v4_0_b.new_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_utp_input_utp_v4_0_b.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: Trade Cancel/Error Message (TI). Cancels or errors a previously
-- delivered trade.

nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.cancel_type.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_side.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_price.size + 
  nasdaq_utp_input_utp_v4_0_b.orig_volume.size

-- Display: Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Cancel Type: byte
  index, cancel_type = nasdaq_utp_input_utp_v4_0_b.cancel_type.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = nasdaq_utp_input_utp_v4_0_b.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Orig Tt Exempt: byte
  index, orig_tt_exempt = nasdaq_utp_input_utp_v4_0_b.orig_tt_exempt.dissect(buffer, index, packet, parent)

  -- Orig Trcond: byte[]
  index, orig_trcond = nasdaq_utp_input_utp_v4_0_b.orig_trcond.dissect(buffer, index, packet, parent)

  -- Orig Ssday: short
  index, orig_ssday = nasdaq_utp_input_utp_v4_0_b.orig_ssday.dissect(buffer, index, packet, parent)

  -- Orig Side: byte
  index, orig_side = nasdaq_utp_input_utp_v4_0_b.orig_side.dissect(buffer, index, packet, parent)

  -- Orig Price: long
  index, orig_price = nasdaq_utp_input_utp_v4_0_b.orig_price.dissect(buffer, index, packet, parent)

  -- Orig Volume: int
  index, orig_volume = nasdaq_utp_input_utp_v4_0_b.orig_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Regular Trade Report Message: Regular Trade Report Message (TE). Carries whole-share last sale
-- reports from an Exchange to the SIP.

nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message = {}

-- Size: Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.trade_id.size + 
  nasdaq_utp_input_utp_v4_0_b.tt_exempt.size + 
  nasdaq_utp_input_utp_v4_0_b.trcond.size + 
  nasdaq_utp_input_utp_v4_0_b.ssday.size + 
  nasdaq_utp_input_utp_v4_0_b.side.size + 
  nasdaq_utp_input_utp_v4_0_b.price.size + 
  nasdaq_utp_input_utp_v4_0_b.volume.size

-- Display: Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = nasdaq_utp_input_utp_v4_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Tt Exempt: byte
  index, tt_exempt = nasdaq_utp_input_utp_v4_0_b.tt_exempt.dissect(buffer, index, packet, parent)

  -- Trcond: byte[]
  index, trcond = nasdaq_utp_input_utp_v4_0_b.trcond.dissect(buffer, index, packet, parent)

  -- Ssday: short
  index, ssday = nasdaq_utp_input_utp_v4_0_b.ssday.dissect(buffer, index, packet, parent)

  -- Side: byte
  index, side = nasdaq_utp_input_utp_v4_0_b.side.dissect(buffer, index, packet, parent)

  -- Price: long
  index, price = nasdaq_utp_input_utp_v4_0_b.price.dissect(buffer, index, packet, parent)

  -- Volume: int
  index, volume = nasdaq_utp_input_utp_v4_0_b.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Regular Trade Report Message
nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.regular_trade_report_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inbound Trade Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload = {}

-- Dispatch: Inbound Trade Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload.dispatch = {
  ["E"] = nasdaq_utp_input_utp_v4_0_b.regular_trade_report_message.dissect,
  ["I"] = nasdaq_utp_input_utp_v4_0_b.trade_cancel_error_message.dissect,
  ["J"] = nasdaq_utp_input_utp_v4_0_b.trade_correction_message.dissect,
  ["H"] = nasdaq_utp_input_utp_v4_0_b.as_of_trade_report_message.dissect,
  ["K"] = nasdaq_utp_input_utp_v4_0_b.fractional_regular_trade_report_message.dissect,
  ["O"] = nasdaq_utp_input_utp_v4_0_b.fractional_trade_cancel_error_message.dissect,
  ["P"] = nasdaq_utp_input_utp_v4_0_b.fractional_trade_correction_message.dissect,
  ["Q"] = nasdaq_utp_input_utp_v4_0_b.fractional_as_of_trade_report_message.dissect,
}

-- Dissect: Inbound Trade Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload.dissect = function(buffer, offset, packet, parent, inbound_trade_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload.dispatch[inbound_trade_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Inbound Trade Messages Message: Inbound Trade Messages Participant→ Sip Trade Line Only Message
-- Category T Uppercase

nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message = {}

-- Calculate size of: Inbound Trade Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.size

  -- Calculate runtime size of Inbound Trade Messages Message Payload field
  local inbound_trade_messages_message_payload_offset = offset + index
  local inbound_trade_messages_message_payload_type = buffer(inbound_trade_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload.size(buffer, inbound_trade_messages_message_payload_offset, inbound_trade_messages_message_payload_type)

  return index
end

-- Display: Inbound Trade Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inbound Trade Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inbound Trade Messages Message Type: 1 Byte Ascii String
  index, inbound_trade_messages_message_type = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_type.dissect(buffer, index, packet, parent)

  -- Inbound Trade Messages Message Payload: Runtime Type with 8 branches
  index = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message_payload.dissect(buffer, index, packet, parent, inbound_trade_messages_message_type)

  return index
end

-- Dissect: Inbound Trade Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_trade_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Ask Adf Form Attachment: ADF-form Odd Lot Quote Attachment for the ask side, including
-- FINRA mpid attribution. Repeats olAskLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment = {}

-- Size: Odd Lot Ask Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size + 
  nasdaq_utp_input_utp_v4_0_b.mpid.size

-- Display: Odd Lot Ask Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Ask Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_ask_adf_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Ask Adf Form Attachment Index
  if odd_lot_ask_adf_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_adf_form_attachment_index, odd_lot_ask_adf_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Ask Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_ask_adf_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_adf_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_adf_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_adf_form_attachment_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Adf Form Attachment: ADF-form Odd Lot Quote Attachment for the bid side, including
-- FINRA mpid attribution. Repeats olBidLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment = {}

-- Size: Odd Lot Bid Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size + 
  nasdaq_utp_input_utp_v4_0_b.mpid.size

-- Display: Odd Lot Bid Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_bid_adf_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Bid Adf Form Attachment Index
  if odd_lot_bid_adf_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_adf_form_attachment_index, odd_lot_bid_adf_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Adf Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_bid_adf_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_adf_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_adf_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_adf_form_attachment_index)
  end
end

-- ***********************************************************************
-- Finra Adf Combined Quote Message With Bbo: FINRA ADF Combined Quote Message with BBO (QR).

nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo = {}

-- Calculate size of: Finra Adf Combined Quote Message With Bbo
nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_2.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_size_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_size_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.cond.size

  index = index + nasdaq_utp_input_utp_v4_0_b.mpid.size

  index = index + nasdaq_utp_input_utp_v4_0_b.rii.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bbo_cond.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_adf_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_adf_form_attachment_count * 14

  -- Calculate field size from count
  local odd_lot_ask_adf_form_attachment_count = buffer(offset + 110, 2):uint()
  index = index + odd_lot_ask_adf_form_attachment_count * 14

  return index
end

-- Display: Finra Adf Combined Quote Message With Bbo
nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Adf Combined Quote Message With Bbo
nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Bid Long: long
  index, bid_long = nasdaq_utp_input_utp_v4_0_b.bid_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: int
  index, bid_size_long = nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Long: long
  index, ask_long = nasdaq_utp_input_utp_v4_0_b.ask_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: int
  index, ask_size_long = nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  -- Rii: byte
  index, rii = nasdaq_utp_input_utp_v4_0_b.rii.dissect(buffer, index, packet, parent)

  -- Bbo Bid Price: long
  index, bbo_bid_price = nasdaq_utp_input_utp_v4_0_b.bbo_bid_price.dissect(buffer, index, packet, parent)

  -- Bbo Bid Size: int
  index, bbo_bid_size = nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.dissect(buffer, index, packet, parent)

  -- Bbo Bid Mpid: byte[]
  index, bbo_bid_mpid = nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.dissect(buffer, index, packet, parent)

  -- Bbo Ask Price: long
  index, bbo_ask_price = nasdaq_utp_input_utp_v4_0_b.bbo_ask_price.dissect(buffer, index, packet, parent)

  -- Bbo Ask Size: int
  index, bbo_ask_size = nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.dissect(buffer, index, packet, parent)

  -- Bbo Ask Mpid: byte[]
  index, bbo_ask_mpid = nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.dissect(buffer, index, packet, parent)

  -- Bbo Cond: byte
  index, bbo_cond = nasdaq_utp_input_utp_v4_0_b.bbo_cond.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Adf Form Attachment
  for odd_lot_bid_adf_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_adf_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_adf_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Adf Form Attachment
  for odd_lot_ask_adf_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_adf_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_adf_form_attachment_index)
  end

  return index
end

-- Dissect: Finra Adf Combined Quote Message With Bbo
nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_adf_combined_quote_message_with_bbo, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Adf Odd Lot Quotation Message: ADF Odd Lot Quotation Message (QH).

nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message = {}

-- Calculate size of: Finra Adf Odd Lot Quotation Message
nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_2.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_adf_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_adf_form_attachment_count * 14

  -- Calculate field size from count
  local odd_lot_ask_adf_form_attachment_count = buffer(offset + 47, 2):uint()
  index = index + odd_lot_ask_adf_form_attachment_count * 14

  return index
end

-- Display: Finra Adf Odd Lot Quotation Message
nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Adf Odd Lot Quotation Message
nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Adf Form Attachment
  for odd_lot_bid_adf_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_adf_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_adf_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_adf_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Adf Form Attachment
  for odd_lot_ask_adf_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_adf_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_adf_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_adf_form_attachment_index)
  end

  return index
end

-- Dissect: Finra Adf Odd Lot Quotation Message
nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_adf_odd_lot_quotation_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Protected Quote Message Without Bbo Info Message: FINRA BBO Quote Message without BBO Info
-- (QF).

nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message = {}

-- Size: Finra Protected Quote Message Without Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.cond.size + 
  nasdaq_utp_input_utp_v4_0_b.mpid.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_indicator.size

-- Display: Finra Protected Quote Message Without Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Protected Quote Message Without Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Bid Long: long
  index, bid_long = nasdaq_utp_input_utp_v4_0_b.bid_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: int
  index, bid_size_long = nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Long: long
  index, ask_long = nasdaq_utp_input_utp_v4_0_b.ask_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: int
  index, ask_size_long = nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  -- Bbo Indicator: byte
  index, bbo_indicator = nasdaq_utp_input_utp_v4_0_b.bbo_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Protected Quote Message Without Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_protected_quote_message_without_bbo_info_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Protected Quote Message With Bbo Info Message: FINRA BBO Quote Message w BBO Info (QG).

nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message = {}

-- Size: Finra Protected Quote Message With Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_2.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.cond.size + 
  nasdaq_utp_input_utp_v4_0_b.mpid.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_bid.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_ask.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.size + 
  nasdaq_utp_input_utp_v4_0_b.bbo_cond.size

-- Display: Finra Protected Quote Message With Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Protected Quote Message With Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Timestamp 2: long
  index, timestamp_2 = nasdaq_utp_input_utp_v4_0_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Bid Long: long
  index, bid_long = nasdaq_utp_input_utp_v4_0_b.bid_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: int
  index, bid_size_long = nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Long: long
  index, ask_long = nasdaq_utp_input_utp_v4_0_b.ask_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: int
  index, ask_size_long = nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Mpid: byte[]
  index, mpid = nasdaq_utp_input_utp_v4_0_b.mpid.dissect(buffer, index, packet, parent)

  -- Bbo Bid: long
  index, bbo_bid = nasdaq_utp_input_utp_v4_0_b.bbo_bid.dissect(buffer, index, packet, parent)

  -- Bbo Bid Size: int
  index, bbo_bid_size = nasdaq_utp_input_utp_v4_0_b.bbo_bid_size.dissect(buffer, index, packet, parent)

  -- Bbo Bid Mpid: byte[]
  index, bbo_bid_mpid = nasdaq_utp_input_utp_v4_0_b.bbo_bid_mpid.dissect(buffer, index, packet, parent)

  -- Bbo Ask: long
  index, bbo_ask = nasdaq_utp_input_utp_v4_0_b.bbo_ask.dissect(buffer, index, packet, parent)

  -- Bbo Ask Size: int
  index, bbo_ask_size = nasdaq_utp_input_utp_v4_0_b.bbo_ask_size.dissect(buffer, index, packet, parent)

  -- Bbo Ask Mpid: byte[]
  index, bbo_ask_mpid = nasdaq_utp_input_utp_v4_0_b.bbo_ask_mpid.dissect(buffer, index, packet, parent)

  -- Bbo Cond: byte
  index, bbo_cond = nasdaq_utp_input_utp_v4_0_b.bbo_cond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Protected Quote Message With Bbo Info Message
nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.finra_protected_quote_message_with_bbo_info_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Ask Long Form Attachment: Long-form Odd Lot Quote Attachment for the ask side. Repeats
-- olAskLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment = {}

-- Size: Odd Lot Ask Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Odd Lot Ask Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Ask Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_ask_long_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Ask Long Form Attachment Index
  if odd_lot_ask_long_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_long_form_attachment_index, odd_lot_ask_long_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Ask Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_ask_long_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_long_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_long_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_long_form_attachment_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Long Form Attachment: Long-form Odd Lot Quote Attachment for the bid side. Repeats
-- olBidLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment = {}

-- Size: Odd Lot Bid Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Odd Lot Bid Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_bid_long_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Bid Long Form Attachment Index
  if odd_lot_bid_long_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_long_form_attachment_index, odd_lot_bid_long_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Long: long
  index, ol_price_long = nasdaq_utp_input_utp_v4_0_b.ol_price_long.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Long Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_bid_long_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_long_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_long_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_long_form_attachment_index)
  end
end

-- ***********************************************************************
-- Exchange Combined Quote Message Long Form Message: Long-format Exchange Combined Quotation
-- Message (QK).

nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message = {}

-- Calculate size of: Exchange Combined Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_size_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_size_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.cond.size

  index = index + nasdaq_utp_input_utp_v4_0_b.rii.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_long_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_long_form_attachment_count * 10

  -- Calculate field size from count
  local odd_lot_ask_long_form_attachment_count = buffer(offset + 65, 2):uint()
  index = index + odd_lot_ask_long_form_attachment_count * 10

  return index
end

-- Display: Exchange Combined Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Combined Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Bid Long: long
  index, bid_long = nasdaq_utp_input_utp_v4_0_b.bid_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: int
  index, bid_size_long = nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Long: long
  index, ask_long = nasdaq_utp_input_utp_v4_0_b.ask_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: int
  index, ask_size_long = nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Rii: byte
  index, rii = nasdaq_utp_input_utp_v4_0_b.rii.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Long Form Attachment
  for odd_lot_bid_long_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_long_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_long_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Long Form Attachment
  for odd_lot_ask_long_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_long_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_long_form_attachment_index)
  end

  return index
end

-- Dissect: Exchange Combined Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_combined_quote_message_long_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Ask Short Form Attachment: Short-form Odd Lot Quote Attachment for the ask side. Repeats
-- olAskLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment = {}

-- Size: Odd Lot Ask Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_short.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Odd Lot Ask Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Ask Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_ask_short_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Ask Short Form Attachment Index
  if odd_lot_ask_short_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_short_form_attachment_index, odd_lot_ask_short_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Short: short
  index, ol_price_short = nasdaq_utp_input_utp_v4_0_b.ol_price_short.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Ask Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_ask_short_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_ask_short_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_short_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.fields(buffer, offset, packet, parent, odd_lot_ask_short_form_attachment_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Short Form Attachment: Short-form Odd Lot Quote Attachment for the bid side. Repeats
-- olBidLevelCount times.

nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment = {}

-- Size: Odd Lot Bid Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.size =
  nasdaq_utp_input_utp_v4_0_b.ol_price_short.size + 
  nasdaq_utp_input_utp_v4_0_b.ol_size.size

-- Display: Odd Lot Bid Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.fields = function(buffer, offset, packet, parent, odd_lot_bid_short_form_attachment_index)
  local index = offset

  -- Implicit Odd Lot Bid Short Form Attachment Index
  if odd_lot_bid_short_form_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_short_form_attachment_index, odd_lot_bid_short_form_attachment_index)
    tree.set_generated(iteration)
  end

  -- Ol Price Short: short
  index, ol_price_short = nasdaq_utp_input_utp_v4_0_b.ol_price_short.dissect(buffer, index, packet, parent)

  -- Ol Size: short
  index, ol_size = nasdaq_utp_input_utp_v4_0_b.ol_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Short Form Attachment
nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.dissect = function(buffer, offset, packet, parent, odd_lot_bid_short_form_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.odd_lot_bid_short_form_attachment, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_short_form_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.fields(buffer, offset, packet, parent, odd_lot_bid_short_form_attachment_index)
  end
end

-- ***********************************************************************
-- Exchange Combined Quote Message Short Form Message: Short-format Exchange Combined Quotation
-- Message (QP).

nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message = {}

-- Calculate size of: Exchange Combined Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.bid_size_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ask_size_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.cond.size

  index = index + nasdaq_utp_input_utp_v4_0_b.rii.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_short_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_short_form_attachment_count * 4

  -- Calculate field size from count
  local odd_lot_ask_short_form_attachment_count = buffer(offset + 43, 2):uint()
  index = index + odd_lot_ask_short_form_attachment_count * 4

  return index
end

-- Display: Exchange Combined Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Combined Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Short: byte[]
  index, symbol_short = nasdaq_utp_input_utp_v4_0_b.symbol_short.dissect(buffer, index, packet, parent)

  -- Bid Short: short
  index, bid_short = nasdaq_utp_input_utp_v4_0_b.bid_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: short
  index, bid_size_short = nasdaq_utp_input_utp_v4_0_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Ask Short: short
  index, ask_short = nasdaq_utp_input_utp_v4_0_b.ask_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: short
  index, ask_size_short = nasdaq_utp_input_utp_v4_0_b.ask_size_short.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Rii: byte
  index, rii = nasdaq_utp_input_utp_v4_0_b.rii.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Short Form Attachment
  for odd_lot_bid_short_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_short_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_short_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Short Form Attachment
  for odd_lot_ask_short_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_short_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_short_form_attachment_index)
  end

  return index
end

-- Dissect: Exchange Combined Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_combined_quote_message_short_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Odd Lot Quote Message Long Form Message: Long-format Exchange Odd-Lot Message (QJ).

nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message = {}

-- Calculate size of: Exchange Odd Lot Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_long.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_long_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_long_form_attachment_count * 10

  -- Calculate field size from count
  local odd_lot_ask_long_form_attachment_count = buffer(offset + 39, 2):uint()
  index = index + odd_lot_ask_long_form_attachment_count * 10

  return index
end

-- Display: Exchange Odd Lot Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Odd Lot Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Long Form Attachment
  for odd_lot_bid_long_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_long_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_long_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_long_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Long Form Attachment
  for odd_lot_ask_long_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_long_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_long_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_long_form_attachment_index)
  end

  return index
end

-- Dissect: Exchange Odd Lot Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_odd_lot_quote_message_long_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Odd Lot Quote Message Short Form Message: Short-format Exchange Odd-Lot Message (QO).
-- Carries odd-lot price levels via repeating Short-Form Odd Lot Quote Attachments.

nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message = {}

-- Calculate size of: Exchange Odd Lot Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.orig.size

  index = index + nasdaq_utp_input_utp_v4_0_b.timestamp_1.size

  index = index + nasdaq_utp_input_utp_v4_0_b.feed_sequence.size

  index = index + nasdaq_utp_input_utp_v4_0_b.part_token.size

  index = index + nasdaq_utp_input_utp_v4_0_b.symbol_short.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.size

  index = index + nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.size

  -- Calculate field size from count
  local odd_lot_bid_short_form_attachment_count = buffer(offset + index - 4, 2):uint()
  index = index + odd_lot_bid_short_form_attachment_count * 4

  -- Calculate field size from count
  local odd_lot_ask_short_form_attachment_count = buffer(offset + 33, 2):uint()
  index = index + odd_lot_ask_short_form_attachment_count * 4

  return index
end

-- Display: Exchange Odd Lot Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Odd Lot Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Short: byte[]
  index, symbol_short = nasdaq_utp_input_utp_v4_0_b.symbol_short.dissect(buffer, index, packet, parent)

  -- Ol Bid Level Count: short
  index, ol_bid_level_count = nasdaq_utp_input_utp_v4_0_b.ol_bid_level_count.dissect(buffer, index, packet, parent)

  -- Ol Ask Level Count: short
  index, ol_ask_level_count = nasdaq_utp_input_utp_v4_0_b.ol_ask_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Short Form Attachment
  for odd_lot_bid_short_form_attachment_index = 1, ol_bid_level_count do
    index, odd_lot_bid_short_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_bid_short_form_attachment.dissect(buffer, index, packet, parent, odd_lot_bid_short_form_attachment_index)
  end

  -- Repeating: Odd Lot Ask Short Form Attachment
  for odd_lot_ask_short_form_attachment_index = 1, ol_ask_level_count do
    index, odd_lot_ask_short_form_attachment = nasdaq_utp_input_utp_v4_0_b.odd_lot_ask_short_form_attachment.dissect(buffer, index, packet, parent, odd_lot_ask_short_form_attachment_index)
  end

  return index
end

-- Dissect: Exchange Odd Lot Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.exchange_odd_lot_quote_message_short_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Protected Exchange Quote Message Long Form Message: Long-format Exchange Quotation Message (QL).

nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message = {}

-- Size: Protected Exchange Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_long.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_long.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_size_long.size + 
  nasdaq_utp_input_utp_v4_0_b.cond.size + 
  nasdaq_utp_input_utp_v4_0_b.rii.size

-- Display: Protected Exchange Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Protected Exchange Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utp_input_utp_v4_0_b.symbol_long.dissect(buffer, index, packet, parent)

  -- Bid Long: long
  index, bid_long = nasdaq_utp_input_utp_v4_0_b.bid_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: int
  index, bid_size_long = nasdaq_utp_input_utp_v4_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Long: long
  index, ask_long = nasdaq_utp_input_utp_v4_0_b.ask_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: int
  index, ask_size_long = nasdaq_utp_input_utp_v4_0_b.ask_size_long.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Rii: byte
  index, rii = nasdaq_utp_input_utp_v4_0_b.rii.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Protected Exchange Quote Message Long Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.protected_exchange_quote_message_long_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Protected Exchange Quote Message Short Form Message: Short-format Exchange Quotation Message
-- (QQ). Transmits Bid and Ask price and size from an Exchange to the SIP.

nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message = {}

-- Size: Protected Exchange Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.size =
  nasdaq_utp_input_utp_v4_0_b.orig.size + 
  nasdaq_utp_input_utp_v4_0_b.timestamp_1.size + 
  nasdaq_utp_input_utp_v4_0_b.feed_sequence.size + 
  nasdaq_utp_input_utp_v4_0_b.part_token.size + 
  nasdaq_utp_input_utp_v4_0_b.symbol_short.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_short.size + 
  nasdaq_utp_input_utp_v4_0_b.bid_size_short.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_short.size + 
  nasdaq_utp_input_utp_v4_0_b.ask_size_short.size + 
  nasdaq_utp_input_utp_v4_0_b.cond.size + 
  nasdaq_utp_input_utp_v4_0_b.rii.size

-- Display: Protected Exchange Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Protected Exchange Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig: byte[]
  index, orig = nasdaq_utp_input_utp_v4_0_b.orig.dissect(buffer, index, packet, parent)

  -- Timestamp 1: long
  index, timestamp_1 = nasdaq_utp_input_utp_v4_0_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Feed Sequence: long
  index, feed_sequence = nasdaq_utp_input_utp_v4_0_b.feed_sequence.dissect(buffer, index, packet, parent)

  -- Part Token: long
  index, part_token = nasdaq_utp_input_utp_v4_0_b.part_token.dissect(buffer, index, packet, parent)

  -- Symbol Short: byte[]
  index, symbol_short = nasdaq_utp_input_utp_v4_0_b.symbol_short.dissect(buffer, index, packet, parent)

  -- Bid Short: short
  index, bid_short = nasdaq_utp_input_utp_v4_0_b.bid_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: short
  index, bid_size_short = nasdaq_utp_input_utp_v4_0_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Ask Short: short
  index, ask_short = nasdaq_utp_input_utp_v4_0_b.ask_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: short
  index, ask_size_short = nasdaq_utp_input_utp_v4_0_b.ask_size_short.dissect(buffer, index, packet, parent)

  -- Cond: byte
  index, cond = nasdaq_utp_input_utp_v4_0_b.cond.dissect(buffer, index, packet, parent)

  -- Rii: byte
  index, rii = nasdaq_utp_input_utp_v4_0_b.rii.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Protected Exchange Quote Message Short Form Message
nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.protected_exchange_quote_message_short_form_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inbound Quote Messages Message Payload: Branch

nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload = {}

-- Dispatch: Inbound Quote Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload.dispatch = {
  ["Q"] = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_short_form_message.dissect,
  ["L"] = nasdaq_utp_input_utp_v4_0_b.protected_exchange_quote_message_long_form_message.dissect,
  ["O"] = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_short_form_message.dissect,
  ["J"] = nasdaq_utp_input_utp_v4_0_b.exchange_odd_lot_quote_message_long_form_message.dissect,
  ["P"] = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_short_form_message.dissect,
  ["K"] = nasdaq_utp_input_utp_v4_0_b.exchange_combined_quote_message_long_form_message.dissect,
  ["G"] = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_with_bbo_info_message.dissect,
  ["F"] = nasdaq_utp_input_utp_v4_0_b.finra_protected_quote_message_without_bbo_info_message.dissect,
  ["H"] = nasdaq_utp_input_utp_v4_0_b.finra_adf_odd_lot_quotation_message.dissect,
  ["R"] = nasdaq_utp_input_utp_v4_0_b.finra_adf_combined_quote_message_with_bbo.dissect,
}

-- Dissect: Inbound Quote Messages Message Payload
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload.dissect = function(buffer, offset, packet, parent, inbound_quote_messages_message_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload.dispatch[inbound_quote_messages_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Inbound Quote Messages Message: Inbound Quote Messages Participant→ Sip Quote Line Only Message
-- Category Q Uppercase

nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message = {}

-- Calculate size of: Inbound Quote Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.size

  -- Calculate runtime size of Inbound Quote Messages Message Payload field
  local inbound_quote_messages_message_payload_offset = offset + index
  local inbound_quote_messages_message_payload_type = buffer(inbound_quote_messages_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload.size(buffer, inbound_quote_messages_message_payload_offset, inbound_quote_messages_message_payload_type)

  return index
end

-- Display: Inbound Quote Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inbound Quote Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inbound Quote Messages Message Type: 1 Byte Ascii String
  index, inbound_quote_messages_message_type = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_type.dissect(buffer, index, packet, parent)

  -- Inbound Quote Messages Message Payload: Runtime Type with 10 branches
  index = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message_payload.dissect(buffer, index, packet, parent, inbound_quote_messages_message_type)

  return index
end

-- Dissect: Inbound Quote Messages Message
nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.inbound_quote_messages_message, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

nasdaq_utp_input_utp_v4_0_b.category_payload = {}

-- Dispatch: Category Payload
nasdaq_utp_input_utp_v4_0_b.category_payload.dispatch = {
  ["Q"] = nasdaq_utp_input_utp_v4_0_b.inbound_quote_messages_message.dissect,
  ["T"] = nasdaq_utp_input_utp_v4_0_b.inbound_trade_messages_message.dissect,
  ["A"] = nasdaq_utp_input_utp_v4_0_b.inbound_administrative_messages_message.dissect,
  ["C"] = nasdaq_utp_input_utp_v4_0_b.inbound_control_messages_message.dissect,
  ["a"] = nasdaq_utp_input_utp_v4_0_b.return_administrative_messages_message.dissect,
  ["c"] = nasdaq_utp_input_utp_v4_0_b.return_control_messages_message.dissect,
}

-- Dissect: Category Payload
nasdaq_utp_input_utp_v4_0_b.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = nasdaq_utp_input_utp_v4_0_b.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: UTP Participant Input message header — fixed Version + Message Category prefix
-- common to inbound and return messages

nasdaq_utp_input_utp_v4_0_b.message_header = {}

-- Size: Message Header
nasdaq_utp_input_utp_v4_0_b.message_header.size =
  nasdaq_utp_input_utp_v4_0_b.version.size + 
  nasdaq_utp_input_utp_v4_0_b.message_category.size

-- Display: Message Header
nasdaq_utp_input_utp_v4_0_b.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_utp_input_utp_v4_0_b.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: Byte
  index, version = nasdaq_utp_input_utp_v4_0_b.version.dissect(buffer, index, packet, parent)

  -- Message Category: Byte
  index, message_category = nasdaq_utp_input_utp_v4_0_b.message_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_utp_input_utp_v4_0_b.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.message_header, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: SoupBinTCP Sequenced Data Packet wrapping a UTP Participant Input
-- application message

nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.message_header.size

  -- Parse runtime size of: Category Payload
  local packet_length = buffer(offset + index - 5, 2):uint()
  index = index + packet_length - 3

  return index
end

-- Display: Sequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_utp_input_utp_v4_0_b.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Category Payload: Runtime Type with 6 branches
  index = nasdaq_utp_input_utp_v4_0_b.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Tcp Payload: Branch

nasdaq_utp_input_utp_v4_0_b.server_tcp_payload = {}

-- Dispatch: Server Tcp Payload
nasdaq_utp_input_utp_v4_0_b.server_tcp_payload.dispatch = {
  ["S"] = nasdaq_utp_input_utp_v4_0_b.sequenced_data_packet.dissect,
  ["+"] = nasdaq_utp_input_utp_v4_0_b.debug_packet.dissect,
  ["A"] = nasdaq_utp_input_utp_v4_0_b.login_accepted_packet.dissect,
  ["J"] = nasdaq_utp_input_utp_v4_0_b.login_rejected_packet.dissect,
  ["H"] = nasdaq_utp_input_utp_v4_0_b.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_utp_input_utp_v4_0_b.end_of_session_packet.dissect,
}

-- Dissect: Server Tcp Payload
nasdaq_utp_input_utp_v4_0_b.server_tcp_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.server_tcp_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Tcp Packet Header: Packet header of a packet sent by the server

nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header = {}

-- Size: Server Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.size =
  nasdaq_utp_input_utp_v4_0_b.packet_length.size + 
  nasdaq_utp_input_utp_v4_0_b.server_packet_type.size

-- Display: Server Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: Short
  index, packet_length = nasdaq_utp_input_utp_v4_0_b.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: Char
  index, server_packet_type = nasdaq_utp_input_utp_v4_0_b.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.server_tcp_packet_header, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Packet: SoupBinTCP packet carrying UTP Participant Input messages sent by the server

nasdaq_utp_input_utp_v4_0_b.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_utp_input_utp_v4_0_b.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.size
end

-- Dissect Server Packet
nasdaq_utp_input_utp_v4_0_b.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Packet
  local end_of_payload = buffer:len()

  while index < end_of_payload do

    -- Server Tcp Packet Header: Struct of 2 fields
    index, server_tcp_packet_header = nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.dissect(buffer, index, packet, parent)

    -- Dependency element: Server Packet Type
    local server_packet_type = buffer(index - 1, 1):string()

    -- Server Tcp Payload: Runtime Type with 6 branches
    index = nasdaq_utp_input_utp_v4_0_b.server_tcp_payload.dissect(buffer, index, packet, parent, server_packet_type)
  end

  return index
end

-- ***********************************************************************
-- Logout Request Packet: SoupBinTCP Logout Request Packet

nasdaq_utp_input_utp_v4_0_b.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_utp_input_utp_v4_0_b.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_utp_input_utp_v4_0_b.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_utp_input_utp_v4_0_b.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP Client Heartbeat Packet

nasdaq_utp_input_utp_v4_0_b.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_utp_input_utp_v4_0_b.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_utp_input_utp_v4_0_b.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_utp_input_utp_v4_0_b.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Request Packet: SoupBinTCP Login Request Packet sent by the client to begin a session

nasdaq_utp_input_utp_v4_0_b.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_utp_input_utp_v4_0_b.login_request_packet.size =
  nasdaq_utp_input_utp_v4_0_b.username.size + 
  nasdaq_utp_input_utp_v4_0_b.password.size + 
  nasdaq_utp_input_utp_v4_0_b.requested_session.size + 
  nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_utp_input_utp_v4_0_b.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_utp_input_utp_v4_0_b.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_utp_input_utp_v4_0_b.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_utp_input_utp_v4_0_b.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_utp_input_utp_v4_0_b.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_utp_input_utp_v4_0_b.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_utp_input_utp_v4_0_b.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Data Packet: SoupBinTCP Unsequenced Data Packet wrapping a UTP Participant Input
-- inquiry message

nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utp_input_utp_v4_0_b.message_header.size

  -- Parse runtime size of: Category Payload
  local packet_length = buffer(offset + index - 5, 2):uint()
  index = index + packet_length - 3

  return index
end

-- Display: Unsequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_utp_input_utp_v4_0_b.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Category Payload: Runtime Type with 6 branches
  index = nasdaq_utp_input_utp_v4_0_b.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Tcp Payload: Branch

nasdaq_utp_input_utp_v4_0_b.client_tcp_payload = {}

-- Dispatch: Client Tcp Payload
nasdaq_utp_input_utp_v4_0_b.client_tcp_payload.dispatch = {
  ["U"] = nasdaq_utp_input_utp_v4_0_b.unsequenced_data_packet.dissect,
  ["+"] = nasdaq_utp_input_utp_v4_0_b.debug_packet.dissect,
  ["L"] = nasdaq_utp_input_utp_v4_0_b.login_request_packet.dissect,
  ["R"] = nasdaq_utp_input_utp_v4_0_b.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_utp_input_utp_v4_0_b.logout_request_packet.dissect,
}

-- Dissect: Client Tcp Payload
nasdaq_utp_input_utp_v4_0_b.client_tcp_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_utp_input_utp_v4_0_b.client_tcp_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Tcp Packet Header: Packet header of a packet sent by the client

nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header = {}

-- Size: Client Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.size =
  nasdaq_utp_input_utp_v4_0_b.packet_length.size + 
  nasdaq_utp_input_utp_v4_0_b.client_packet_type.size

-- Display: Client Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: Short
  index, packet_length = nasdaq_utp_input_utp_v4_0_b.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: Char
  index, client_packet_type = nasdaq_utp_input_utp_v4_0_b.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Tcp Packet Header
nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b.fields.client_tcp_packet_header, buffer(offset, 0))
    local index = nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Packet: SoupBinTCP packet carrying UTP Participant Input messages sent by the client

nasdaq_utp_input_utp_v4_0_b.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_utp_input_utp_v4_0_b.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.size
end

-- Dissect Client Packet
nasdaq_utp_input_utp_v4_0_b.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Packet
  local end_of_payload = buffer:len()

  while index < end_of_payload do

    -- Client Tcp Packet Header: Struct of 2 fields
    index, client_tcp_packet_header = nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.dissect(buffer, index, packet, parent)

    -- Dependency element: Client Packet Type
    local client_packet_type = buffer(index - 1, 1):string()

    -- Client Tcp Payload: Runtime Type with 5 branches
    index = nasdaq_utp_input_utp_v4_0_b.client_tcp_payload.dissect(buffer, index, packet, parent, client_packet_type)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_utp_input_utp_v4_0_b.init()
end

-- Connection roles for Nasdaq Utp Input Utp 4.0.b: Client is the initiator, Server is the acceptor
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
nasdaq_utp_input_utp_v4_0_b.role = function(packet, buffer)
  if omi_nasdaq_utp_input_utp_v4_0_b.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_utp_input_utp_v4_0_b.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_utp_input_utp_v4_0_b.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_utp_input_utp_v4_0_b.client_packet.fingerprint(buffer) and nasdaq_utp_input_utp_v4_0_b.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_utp_input_utp_v4_0_b.prefs.swap_sides then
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
nasdaq_utp_input_utp_v4_0_b.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq Utp Input Utp 4.0.b
function omi_nasdaq_utp_input_utp_v4_0_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_utp_input_utp_v4_0_b.name

  local role = nasdaq_utp_input_utp_v4_0_b.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < nasdaq_utp_input_utp_v4_0_b.client_tcp_packet_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index, 2):uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 3 then
        parent:add_proto_expert_info(omi_nasdaq_utp_input_utp_v4_0_b.experts.packet_length_too_small, "Client Packet of "..size.." bytes ends inside its Client Tcp Packet Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b, buffer(index, size), omi_nasdaq_utp_input_utp_v4_0_b.description, "("..size.." Bytes)")
      nasdaq_utp_input_utp_v4_0_b.client_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < nasdaq_utp_input_utp_v4_0_b.server_tcp_packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 3 then
      parent:add_proto_expert_info(omi_nasdaq_utp_input_utp_v4_0_b.experts.packet_length_too_small, "Server Packet of "..size.." bytes ends inside its Server Tcp Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_nasdaq_utp_input_utp_v4_0_b, buffer(index, size), omi_nasdaq_utp_input_utp_v4_0_b.description, "("..size.." Bytes)")
    nasdaq_utp_input_utp_v4_0_b.server_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_utp_input_utp_v4_0_b.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Unsequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if client_packet_type == "U" then
    if buffer:len() < 5 then
      return false
    end

    local message_category = buffer(4, 1):string()

    -- Inbound Quote Messages Message
    if message_category == "Q" then
      return true
    end

    -- Inbound Trade Messages Message
    if message_category == "T" then
      return true
    end

    -- Inbound Administrative Messages Message
    if message_category == "A" then
      return true
    end

    -- Inbound Control Messages Message
    if message_category == "C" then
      return true
    end

    -- Return Administrative Messages Message
    if message_category == "a" then
      return true
    end

    -- Return Control Messages Message
    if message_category == "c" then
      return true
    end

    return false
  end

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_utp_input_utp_v4_0_b.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Sequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if server_packet_type == "S" then
    if buffer:len() < 5 then
      return false
    end

    local message_category = buffer(4, 1):string()

    -- Inbound Quote Messages Message
    if message_category == "Q" then
      return true
    end

    -- Inbound Trade Messages Message
    if message_category == "T" then
      return true
    end

    -- Inbound Administrative Messages Message
    if message_category == "A" then
      return true
    end

    -- Inbound Control Messages Message
    if message_category == "C" then
      return true
    end

    -- Return Administrative Messages Message
    if message_category == "a" then
      return true
    end

    -- Return Control Messages Message
    if message_category == "c" then
      return true
    end

    return false
  end

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq Utp Input Utp 4.0.b (Tcp)
local function omi_nasdaq_utp_input_utp_v4_0_b_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_utp_input_utp_v4_0_b.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_utp_input_utp_v4_0_b.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_utp_input_utp_v4_0_b
  omi_nasdaq_utp_input_utp_v4_0_b.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq Utp Input Utp 4.0.b (Tcp)
local function omi_nasdaq_utp_input_utp_v4_0_b_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_utp_input_utp_v4_0_b.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_utp_input_utp_v4_0_b.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_utp_input_utp_v4_0_b
  omi_nasdaq_utp_input_utp_v4_0_b.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq Utp Input Utp 4.0.b (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_utp_input_utp_v4_0_b_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_utp_input_utp_v4_0_b.role(packet)
  local initiator = omi_nasdaq_utp_input_utp_v4_0_b_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_utp_input_utp_v4_0_b_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_utp_input_utp_v4_0_b.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_utp_input_utp_v4_0_b.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq Utp Input Utp 4.0.b
omi_nasdaq_utp_input_utp_v4_0_b:register_heuristic("tcp", omi_nasdaq_utp_input_utp_v4_0_b_tcp_heuristic)

-- Register Nasdaq Utp Input Utp 4.0.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_utp_input_utp_v4_0_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 4.0.b
--   Date: Thursday, October 1, 2026
--   Specification: UtpBinaryInputSpec-4.0b.pdf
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
