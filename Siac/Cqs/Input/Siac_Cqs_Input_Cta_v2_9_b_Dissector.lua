-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cqs Input Cta 2.9.b Protocol
local omi_siac_cqs_input_cta_v2_9_b = Proto("Omi.Siac.Cqs.Input.Cta.v2.9.b", "Siac Cqs Input Cta 2.9.b")

-- Protocol table
local siac_cqs_input_cta_v2_9_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cqs Input Cta 2.9.b Fields
omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cqs.input.cta.v2.9.b.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest lower threshold price of the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cqs.input.cta.v2.9.b.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Price used by the exchange to establish the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cqs.input.cta.v2.9.b.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest upper threshold price of the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.bid_price = ProtoField.new("Bid Price", "siac.cqs.input.cta.v2.9.b.bidprice", ftypes.DOUBLE, nil, nil, nil, "Bid price. Implied 6 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.bid_price_short = ProtoField.new("Bid Price", "siac.cqs.input.cta.v2.9.b.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Bid price (Short form). Implied 2 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.bid_size = ProtoField.new("Bid Size", "siac.cqs.input.cta.v2.9.b.bidsize", ftypes.UINT32, nil, nil, nil, "Bid size in shares")
omi_siac_cqs_input_cta_v2_9_b.fields.bid_size_short = ProtoField.new("Bid Size", "siac.cqs.input.cta.v2.9.b.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Bid size (Short form)")
omi_siac_cqs_input_cta_v2_9_b.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cqs.input.cta.v2.9.b.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 2 bytes of the 4-byte sum of all bytes in the block, excluding this Block Checksum field")
omi_siac_cqs_input_cta_v2_9_b.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cqs.input.cta.v2.9.b.blockpadbyte", ftypes.UINT8, nil, nil, nil, "Binary zero pad byte present when the block would otherwise be an odd number of bytes")
omi_siac_cqs_input_cta_v2_9_b.fields.block_separator = ProtoField.new("Block Separator", "siac.cqs.input.cta.v2.9.b.blockseparator", ftypes.UINT16, nil, nil, nil, "Fixed 2-byte sequence 0xA5 0x5A that precedes every block. Not included in Block Size.")
omi_siac_cqs_input_cta_v2_9_b.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cqs.input.cta.v2.9.b.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Sequential block sequence number; rolls over after 4,294,967,295")
omi_siac_cqs_input_cta_v2_9_b.fields.block_size = ProtoField.new("Block Size", "siac.cqs.input.cta.v2.9.b.blocksize", ftypes.UINT16, nil, nil, nil, "Size in bytes of the entire transmission block")
omi_siac_cqs_input_cta_v2_9_b.fields.buy_volume = ProtoField.new("Buy Volume", "siac.cqs.input.cta.v2.9.b.buyvolume", ftypes.UINT32, nil, nil, nil, "Reported imbalance of buy orders without matching sell orders for the security for a Participant. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.clear_prior_odd_lot_quotes = ProtoField.new("Clear Prior Odd Lot Quotes", "siac.cqs.input.cta.v2.9.b.clearprioroddlotquotes", ftypes.STRING, nil, nil, nil, "Identifies whether to clear all previously reported odd lot bids and/or offers for the Participant")
omi_siac_cqs_input_cta_v2_9_b.fields.count_of_odd_lot_bid_appendages = ProtoField.new("Count Of Odd Lot Bid Appendages", "siac.cqs.input.cta.v2.9.b.countofoddlotbidappendages", ftypes.UINT8, nil, nil, nil, "Number of odd lot bid appendages on a quote message. Optional set to zero. Bid appendages are populated before any offer appendage")
omi_siac_cqs_input_cta_v2_9_b.fields.count_of_odd_lot_offer_appendages = ProtoField.new("Count Of Odd Lot Offer Appendages", "siac.cqs.input.cta.v2.9.b.countofoddlotofferappendages", ftypes.UINT8, nil, nil, nil, "Number of odd lot offer appendages on a quote message. Optional set to zero. Offer appendages are populated after any odd lot bid appendages")
omi_siac_cqs_input_cta_v2_9_b.fields.current_block_sequence_number = ProtoField.new("Current Block Sequence Number", "siac.cqs.input.cta.v2.9.b.currentblocksequencenumber", ftypes.UINT32, nil, nil, nil, "Next expected Participant Block Sequence Number returned by CQS in a Sequence Information and Message Count Response")
omi_siac_cqs_input_cta_v2_9_b.fields.data = ProtoField.new("Data", "siac.cqs.input.cta.v2.9.b.data", ftypes.STRING, nil, nil, nil, "All ASCII characters starting with hex 0 and ending hex FF, in sequential order")
omi_siac_cqs_input_cta_v2_9_b.fields.error_code = ProtoField.new("Error Code", "siac.cqs.input.cta.v2.9.b.errorcode", ftypes.UINT8, nil, nil, nil, "Error code indicating the first error encountered while validating the rejected Participant input message")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_bbo_indicator = ProtoField.new("Finra Bbo Indicator", "siac.cqs.input.cta.v2.9.b.finrabboindicator", ftypes.STRING, nil, nil, nil, "For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_market_maker_id = ProtoField.new("Finra Best Bid Market Maker Id", "siac.cqs.input.cta.v2.9.b.finrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "FINRA ADF provided Market Maker ID that had the FINRA Best Bid (FBBO). Left justified, space-filled")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_price = ProtoField.new("Finra Best Bid Price", "siac.cqs.input.cta.v2.9.b.finrabestbidprice", ftypes.DOUBLE, nil, nil, nil, "FINRA ADF provided Best Bid Price that is the FINRA Best Bid (FBBO). Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_quote_condition = ProtoField.new("Finra Best Bid Quote Condition", "siac.cqs.input.cta.v2.9.b.finrabestbidquotecondition", ftypes.STRING, nil, nil, nil, "FINRA ADF provided Quote Condition associated with the FINRA Best Bid Price. Space-filled when not applicable")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_size = ProtoField.new("Finra Best Bid Size", "siac.cqs.input.cta.v2.9.b.finrabestbidsize", ftypes.UINT32, nil, nil, nil, "FINRA ADF provided Best Bid Size in shares. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_market_maker_id = ProtoField.new("Finra Best Offer Market Maker Id", "siac.cqs.input.cta.v2.9.b.finrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "FINRA ADF provided Market Maker ID that had the FINRA Best Offer (FBBO). Left justified, space-filled")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_price = ProtoField.new("Finra Best Offer Price", "siac.cqs.input.cta.v2.9.b.finrabestofferprice", ftypes.DOUBLE, nil, nil, nil, "FINRA ADF provided Best Offer Price that is the FINRA Best Offer (FBBO). Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_quote_condition = ProtoField.new("Finra Best Offer Quote Condition", "siac.cqs.input.cta.v2.9.b.finrabestofferquotecondition", ftypes.STRING, nil, nil, nil, "FINRA ADF provided Quote Condition associated with the FINRA Best Offer Price. Space-filled when not applicable")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_size = ProtoField.new("Finra Best Offer Size", "siac.cqs.input.cta.v2.9.b.finrabestoffersize", ftypes.UINT32, nil, nil, nil, "FINRA ADF provided Best Offer Size in shares. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_market_maker_id = ProtoField.new("Finra Market Maker Id", "siac.cqs.input.cta.v2.9.b.finramarketmakerid", ftypes.STRING, nil, nil, nil, "FINRA Market Maker ID of the quoting participant on FINRA's Alternative Display Facility, or the FINRA ADF Identifier FNRA. Left justified, space-filled")
omi_siac_cqs_input_cta_v2_9_b.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cqs.input.cta.v2.9.b.haltreason", ftypes.STRING, nil, nil, nil, "Reason for a Trading Halt")
omi_siac_cqs_input_cta_v2_9_b.fields.high_indication_price_upper_limit_price_band = ProtoField.new("High Indication Price Upper Limit Price Band", "siac.cqs.input.cta.v2.9.b.highindicationpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "High Indication Price for trading range or, when paired with LULD Trading Pause, the Upper Limit Price Band. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cqs.input.cta.v2.9.b.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the quote")
omi_siac_cqs_input_cta_v2_9_b.fields.last_participant_reference_number = ProtoField.new("Last Participant Reference Number", "siac.cqs.input.cta.v2.9.b.lastparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Last Participant Reference Number received by CQS on the individual line")
omi_siac_cqs_input_cta_v2_9_b.fields.last_price_opening_reopening_luld_reference_price = ProtoField.new("Last Price Opening Reopening Luld Reference Price", "siac.cqs.input.cta.v2.9.b.lastpriceopeningreopeningluldreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Last price for a security; when Security Status is set to LULD Reference Price, contains the Opening (Reopening) LULD Reference Price reported by the listing exchange. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.low_indication_price_lower_limit_price_band = ProtoField.new("Low Indication Price Lower Limit Price Band", "siac.cqs.input.cta.v2.9.b.lowindicationpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Low Indication Price for trading range or, when paired with LULD Trading Pause, the Lower Limit Price Band. Implied 6 decimal places. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.market_condition = ProtoField.new("Market Condition", "siac.cqs.input.cta.v2.9.b.marketcondition", ftypes.STRING, nil, nil, nil, "Identifies the market condition of a quote for a security (Normal, Crossed, or Locked)")
omi_siac_cqs_input_cta_v2_9_b.fields.message_category = ProtoField.new("Message Category", "siac.cqs.input.cta.v2.9.b.messagecategory", ftypes.STRING, nil, nil, nil, "Message classification (Administrative, Control, Index, Market Status, Prior Day, Trade)")
omi_siac_cqs_input_cta_v2_9_b.fields.message_count = ProtoField.new("Message Count", "siac.cqs.input.cta.v2.9.b.messagecount", ftypes.UINT64, nil, nil, nil, "Count of messages received on the individual line since startup. Excludes Line Integrity and Sequence Information and Message Count Inquiry messages")
omi_siac_cqs_input_cta_v2_9_b.fields.message_id = ProtoField.new("Message ID", "siac.cqs.input.cta.v2.9.b.messageid", ftypes.UINT8, nil, nil, nil, "Identifies the individual message within the block, beginning with one (1) and incremented for subsequent messages within a block")
omi_siac_cqs_input_cta_v2_9_b.fields.message_length = ProtoField.new("Message Length", "siac.cqs.input.cta.v2.9.b.messagelength", ftypes.UINT16, nil, nil, nil, "Total message length inclusive of the Message Header and Message Body")
omi_siac_cqs_input_cta_v2_9_b.fields.message_type = ProtoField.new("Message Type", "siac.cqs.input.cta.v2.9.b.messagetype", ftypes.STRING, nil, nil, nil, "Together with Message Category identifies the message")
omi_siac_cqs_input_cta_v2_9_b.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cqs.input.cta.v2.9.b.messagesinblock", ftypes.UINT8, nil, nil, nil, "Number of messages contained in the block data")
omi_siac_cqs_input_cta_v2_9_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cqs.input.cta.v2.9.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the timestamp")
omi_siac_cqs_input_cta_v2_9_b.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cqs.input.cta.v2.9.b.numberofextensions", ftypes.UINT8, nil, nil, nil, "Number of manual or automatic extensions the applicable auction has received. Optional set to zero")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_extended_quote_appendage = ProtoField.new("Odd Lot Bid Extended Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotbidextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Extended Quote Appendage for the bid side, including FINRA Market Maker ID")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_long_quote_appendage = ProtoField.new("Odd Lot Bid Long Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotbidlongquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Long Quote Appendage for the bid side")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_short_quote_appendage = ProtoField.new("Odd Lot Bid Short Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotbidshortquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Short Quote Appendage for the bid side")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_finra_market_maker_id = ProtoField.new("Odd Lot Finra Market Maker Id", "siac.cqs.input.cta.v2.9.b.oddlotfinramarketmakerid", ftypes.STRING, nil, nil, nil, "Identifier of the FINRA ADF Market Maker associated with the respective FINRA odd lot bid or offer. Left justified, space-filled")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_extended_quote_appendage = ProtoField.new("Odd Lot Offer Extended Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotofferextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Extended Quote Appendage for the offer side, including FINRA Market Maker ID")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_long_quote_appendage = ProtoField.new("Odd Lot Offer Long Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotofferlongquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Long Quote Appendage for the offer side")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_short_quote_appendage = ProtoField.new("Odd Lot Offer Short Quote Appendage", "siac.cqs.input.cta.v2.9.b.oddlotoffershortquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Short Quote Appendage for the offer side")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_appendage_type = ProtoField.new("Odd Lot Quote Appendage Type", "siac.cqs.input.cta.v2.9.b.oddlotquoteappendagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Odd Lot Quote appendage on a Partial Reject Message (Short, Long, or Extended)")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_price = ProtoField.new("Odd Lot Quote Price", "siac.cqs.input.cta.v2.9.b.oddlotquoteprice", ftypes.DOUBLE, nil, nil, nil, "Price associated with an odd lot bid or offer. Implied 6 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_price_2 = ProtoField.new("Odd Lot Quote Price 2", "siac.cqs.input.cta.v2.9.b.oddlotquoteprice2", ftypes.DOUBLE, nil, nil, nil, "Price associated with an odd lot bid or offer (short form). Implied 2 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_size = ProtoField.new("Odd Lot Quote Size", "siac.cqs.input.cta.v2.9.b.oddlotquotesize", ftypes.UINT8, nil, nil, nil, "Size associated with an odd lot bid or offer in shares. Set to zero indicates removal of a previously reported odd lot at this price")
omi_siac_cqs_input_cta_v2_9_b.fields.offer_price = ProtoField.new("Offer Price", "siac.cqs.input.cta.v2.9.b.offerprice", ftypes.DOUBLE, nil, nil, nil, "Offer price. Implied 6 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.offer_price_short = ProtoField.new("Offer Price", "siac.cqs.input.cta.v2.9.b.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Offer price (Short form). Implied 2 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.offer_size = ProtoField.new("Offer Size", "siac.cqs.input.cta.v2.9.b.offersize", ftypes.UINT32, nil, nil, nil, "Offer size in shares")
omi_siac_cqs_input_cta_v2_9_b.fields.offer_size_short = ProtoField.new("Offer Size", "siac.cqs.input.cta.v2.9.b.offersizeshort", ftypes.UINT16, nil, nil, nil, "Offer size (Short form)")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_extended_quote_appendage = ProtoField.new("Partial Reject Odd Lot Bid Extended Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Extended Quote Appendage for the bid side, applicable when Odd Lot Quote Appendage Type = E")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_long_quote_appendage = ProtoField.new("Partial Reject Odd Lot Bid Long Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidlongquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Long Quote Appendage for the bid side, applicable when Odd Lot Quote Appendage Type = L")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_short_quote_appendage = ProtoField.new("Partial Reject Odd Lot Bid Short Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidshortquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Short Quote Appendage for the bid side, applicable when Odd Lot Quote Appendage Type = S")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_extended_quote_appendage = ProtoField.new("Partial Reject Odd Lot Offer Extended Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotofferextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Extended Quote Appendage for the offer side, applicable when Odd Lot Quote Appendage Type = E")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_long_quote_appendage = ProtoField.new("Partial Reject Odd Lot Offer Long Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotofferlongquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Long Quote Appendage for the offer side, applicable when Odd Lot Quote Appendage Type = L")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_short_quote_appendage = ProtoField.new("Partial Reject Odd Lot Offer Short Quote Appendage", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotoffershortquoteappendage", ftypes.STRING, nil, nil, nil, "Partial Reject Odd Lot Short Quote Appendage for the offer side, applicable when Odd Lot Quote Appendage Type = S")
omi_siac_cqs_input_cta_v2_9_b.fields.participant_id = ProtoField.new("Participant ID", "siac.cqs.input.cta.v2.9.b.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that generated the message")
omi_siac_cqs_input_cta_v2_9_b.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cqs.input.cta.v2.9.b.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Unique reference number per Participant ID, Trade Reporting Facility, and Security Symbol; encodes a 6-byte ASCII Regional Reference Number in the low 6 bytes with the upper 2 bytes set to binary zero")
omi_siac_cqs_input_cta_v2_9_b.fields.previous_block_sequence_number = ProtoField.new("Previous Block Sequence Number", "siac.cqs.input.cta.v2.9.b.previousblocksequencenumber", ftypes.UINT32, nil, nil, nil, "Block Sequence Number prior to the gap that triggered the Warning")
omi_siac_cqs_input_cta_v2_9_b.fields.previous_participant_reference_number = ProtoField.new("Previous Participant Reference Number", "siac.cqs.input.cta.v2.9.b.previousparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number prior to the gap that triggered the Warning")
omi_siac_cqs_input_cta_v2_9_b.fields.quote_condition = ProtoField.new("Quote Condition", "siac.cqs.input.cta.v2.9.b.quotecondition", ftypes.STRING, nil, nil, nil, "Denotes a particular condition applicable to the quote. Used to determine whether a quote qualifies for the Best Bid and Best Offer calculation")
omi_siac_cqs_input_cta_v2_9_b.fields.reserved = ProtoField.new("Reserved", "siac.cqs.input.cta.v2.9.b.reserved", ftypes.BYTES, nil, nil, nil, "Reserved for Future Use (TBD), space filled")
omi_siac_cqs_input_cta_v2_9_b.fields.reserved_2 = ProtoField.new("Reserved 2", "siac.cqs.input.cta.v2.9.b.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use (TBD)")
omi_siac_cqs_input_cta_v2_9_b.fields.reserved_62 = ProtoField.new("Reserved 62", "siac.cqs.input.cta.v2.9.b.reserved62", ftypes.BYTES, nil, nil, nil, "Reserved for future use (TBD)")
omi_siac_cqs_input_cta_v2_9_b.fields.reserved_8 = ProtoField.new("Reserved 8", "siac.cqs.input.cta.v2.9.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use (TBD)")
omi_siac_cqs_input_cta_v2_9_b.fields.retail_interest_indicator = ProtoField.new("Retail Interest Indicator", "siac.cqs.input.cta.v2.9.b.retailinterestindicator", ftypes.STRING, nil, nil, nil, "Identifies Retail Price Improvement (RPI) interest priced better than the Protected BBO")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_price = ProtoField.new("Round Lot Bid Price", "siac.cqs.input.cta.v2.9.b.roundlotbidprice", ftypes.DOUBLE, nil, nil, nil, "Round Lot bid price. Implied 6 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_price_short = ProtoField.new("Round Lot Bid Price", "siac.cqs.input.cta.v2.9.b.roundlotbidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Round Lot bid price (Short form). Implied 2 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_size = ProtoField.new("Round Lot Bid Size", "siac.cqs.input.cta.v2.9.b.roundlotbidsize", ftypes.UINT32, nil, nil, nil, "Round Lot bid size in shares")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_size_short = ProtoField.new("Round Lot Bid Size", "siac.cqs.input.cta.v2.9.b.roundlotbidsizeshort", ftypes.UINT16, nil, nil, nil, "Round Lot bid size (Short form)")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_price = ProtoField.new("Round Lot Offer Price", "siac.cqs.input.cta.v2.9.b.roundlotofferprice", ftypes.DOUBLE, nil, nil, nil, "Round Lot offer price. Implied 6 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_price_short = ProtoField.new("Round Lot Offer Price", "siac.cqs.input.cta.v2.9.b.roundlotofferpriceshort", ftypes.DOUBLE, nil, nil, nil, "Round Lot offer price (Short form). Implied 2 decimal places")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_size = ProtoField.new("Round Lot Offer Size", "siac.cqs.input.cta.v2.9.b.roundlotoffersize", ftypes.UINT32, nil, nil, nil, "Round Lot offer size in shares")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_size_short = ProtoField.new("Round Lot Offer Size", "siac.cqs.input.cta.v2.9.b.roundlotoffersizeshort", ftypes.UINT16, nil, nil, nil, "Round Lot offer size (Short form)")
omi_siac_cqs_input_cta_v2_9_b.fields.seconds_utc = ProtoField.new("Seconds", "siac.cqs.input.cta.v2.9.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC")
omi_siac_cqs_input_cta_v2_9_b.fields.seconds = ProtoField.new("Seconds", "siac.cqs.input.cta.v2.9.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC")
omi_siac_cqs_input_cta_v2_9_b.fields.security_status = ProtoField.new("Security Status", "siac.cqs.input.cta.v2.9.b.securitystatus", ftypes.STRING, nil, nil, nil, "Trading action on the Trading Status (Category T Type S) message")
omi_siac_cqs_input_cta_v2_9_b.fields.security_status_indicator = ProtoField.new("Security Status Indicator", "siac.cqs.input.cta.v2.9.b.securitystatusindicator", ftypes.STRING, nil, nil, nil, "Security Status Indicator codes in input Quote messages are not supported by CQS. Must be Space")
omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cqs.input.cta.v2.9.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Root symbol may be 1 to 6 characters with remaining characters available for possible suffixes")
omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_begin_range = ProtoField.new("Security Symbol Begin Range", "siac.cqs.input.cta.v2.9.b.securitysymbolbeginrange", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Contains the alphabetic range for the first symbol")
omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_end_range = ProtoField.new("Security Symbol End Range", "siac.cqs.input.cta.v2.9.b.securitysymbolendrange", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Contains the alphabetic range for the last symbol")
omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_short = ProtoField.new("Security Symbol", "siac.cqs.input.cta.v2.9.b.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Short form security symbol used in Short Quote messages")
omi_siac_cqs_input_cta_v2_9_b.fields.sell_volume = ProtoField.new("Sell Volume", "siac.cqs.input.cta.v2.9.b.sellvolume", ftypes.UINT32, nil, nil, nil, "Reported imbalance of sell orders without matching buy orders for the security for a Participant")
omi_siac_cqs_input_cta_v2_9_b.fields.settlement_condition = ProtoField.new("Settlement Condition", "siac.cqs.input.cta.v2.9.b.settlementcondition", ftypes.STRING, nil, nil, nil, "Identifies the settlement condition for a security")
omi_siac_cqs_input_cta_v2_9_b.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cqs.input.cta.v2.9.b.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect")
omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "siac.cqs.input.cta.v2.9.b.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Participant-provided timestamp")
omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_1 = ProtoField.new("Timestamp 1", "siac.cqs.input.cta.v2.9.b.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Participant-provided timestamp")
omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "siac.cqs.input.cta.v2.9.b.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_2 = ProtoField.new("Timestamp 2", "siac.cqs.input.cta.v2.9.b.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_input_cta_v2_9_b.fields.trading_status_id = ProtoField.new("Trading Status Id", "siac.cqs.input.cta.v2.9.b.tradingstatusid", ftypes.UINT32, nil, nil, nil, "Unique identifier for each Trading Status Message; used to eliminate duplicate Trading Status messages received over CQS and CTS input lines")
omi_siac_cqs_input_cta_v2_9_b.fields.version = ProtoField.new("Version", "siac.cqs.input.cta.v2.9.b.version", ftypes.UINT8, nil, nil, nil, "Designates the Cta binary protocol version")

-- Siac Cqs Input Cta 2.9.b Framing
omi_siac_cqs_input_cta_v2_9_b.fields.block_header = ProtoField.new("Block Header", "siac.cqs.input.cta.v2.9.b.blockheader", ftypes.STRING, nil, nil, nil, "Cta participant input block header")
omi_siac_cqs_input_cta_v2_9_b.fields.message = ProtoField.new("Message", "siac.cqs.input.cta.v2.9.b.message", ftypes.STRING, nil, nil, nil, "Cta participant input message")
omi_siac_cqs_input_cta_v2_9_b.fields.message_header = ProtoField.new("Message Header", "siac.cqs.input.cta.v2.9.b.messageheader", ftypes.STRING, nil, nil, nil, "Cta participant input message header (26 bytes)")
omi_siac_cqs_input_cta_v2_9_b.fields.packet = ProtoField.new("Packet", "siac.cqs.input.cta.v2.9.b.packet", ftypes.STRING, nil, nil, nil, "Cta Tcp Participant Input Block")

-- Siac Cqs Input 2.9.b Application Messages
omi_siac_cqs_input_cta_v2_9_b.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cqs.input.cta.v2.9.b.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "Transmitted when a Participant in a CTA eligible security requires Auction Information. Initial Auction Collar is published after the LULD Trading Pause.")
omi_siac_cqs_input_cta_v2_9_b.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cqs.input.cta.v2.9.b.endofdaymessage", ftypes.BYTES, nil, nil, nil, "Sent by CQS to a Participant to indicate that the Participant should not transmit any further messages to CQS. Consists of the Message Header only.")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_close_message = ProtoField.new("Finra Close Message", "siac.cqs.input.cta.v2.9.b.finraclosemessage", ftypes.BYTES, nil, nil, nil, "Transmitted by FINRA to CQS to indicate the Close state of FINRA Market Maker(s). Consists of the Message Header only.")
omi_siac_cqs_input_cta_v2_9_b.fields.finra_open_message = ProtoField.new("Finra Open Message", "siac.cqs.input.cta.v2.9.b.finraopenmessage", ftypes.BYTES, nil, nil, nil, "Transmitted by FINRA to CQS to indicate the Open state of FINRA Market Maker(s). Consists of the Message Header only.")
omi_siac_cqs_input_cta_v2_9_b.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cqs.input.cta.v2.9.b.lineintegritymessage", ftypes.BYTES, nil, nil, nil, "Consists of the Message Header only. Bidirectional. Used for line keepalive; Block Sequence Number is not incremented for Participant-to-CQS Line Integrity messages.")
omi_siac_cqs_input_cta_v2_9_b.fields.long_quote_message = ProtoField.new("Long Quote Message", "siac.cqs.input.cta.v2.9.b.longquotemessage", ftypes.STRING, nil, nil, nil, "Reports quote information for a CTA eligible Equity, Local Issue or Bond. Used to report trading suspensions, price indications and trading range indications on the CQS input lines. Will be discontinued in favor of Round Lot Long Quote.")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_finra_adf_quote_message = ProtoField.new("Odd Lot Finra Adf Quote Message", "siac.cqs.input.cta.v2.9.b.oddlotfinraadfquotemessage", ftypes.STRING, nil, nil, nil, "Used only by FINRA ADF to report odd lot bids and offers via optional repeatable Odd Lot Extended Quote Appendages.")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_long_quote_message = ProtoField.new("Odd Lot Long Quote Message", "siac.cqs.input.cta.v2.9.b.oddlotlongquotemessage", ftypes.STRING, nil, nil, nil, "Reports odd lot bids and offers via optional repeatable Odd Lot Long Quote Appendages. Used when there is no round lot update.")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_refresh_request_message = ProtoField.new("Odd Lot Refresh Request Message", "siac.cqs.input.cta.v2.9.b.oddlotrefreshrequestmessage", ftypes.STRING, nil, nil, nil, "Generated by CQS to a Participant in case of a CQS failure where CQS may inadvertently lose quotes previously reported by the Participant. Provides start and end symbol ranges for affected symbols.")
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_short_quote_message = ProtoField.new("Odd Lot Short Quote Message", "siac.cqs.input.cta.v2.9.b.oddlotshortquotemessage", ftypes.STRING, nil, nil, nil, "Reports odd lot bids and offers via optional repeatable Odd Lot Short Quote Appendages. Used when there is no round lot update.")
omi_siac_cqs_input_cta_v2_9_b.fields.partial_rejection_message = ProtoField.new("Partial Rejection Message", "siac.cqs.input.cta.v2.9.b.partialrejectionmessage", ftypes.STRING, nil, nil, nil, "Used for input quote messages containing multiple odd lot quotes when some quotes were successfully processed before an error caused the remaining quotes to be rejected. Identifies non-processed odd lot quotes via Odd Lot Quote Appendages.")
omi_siac_cqs_input_cta_v2_9_b.fields.rejection_message = ProtoField.new("Rejection Message", "siac.cqs.input.cta.v2.9.b.rejectionmessage", ftypes.STRING, nil, nil, nil, "Used for all errors to notify a Participant that CQS has found an error in the Block Header, Message Header or Message body of a Participant Input message.")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_finra_adf_quote_message = ProtoField.new("Round Lot Finra Adf Quote Message", "siac.cqs.input.cta.v2.9.b.roundlotfinraadfquotemessage", ftypes.STRING, nil, nil, nil, "Used only by FINRA ADF to identify the FINRA Best Bid and Best Offer for Market Makers inclusive of changes to any existing FINRA BBO. Odd lot quotes can be included via optional Odd Lot Extended Quote Appendages.")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_long_quote_message = ProtoField.new("Round Lot Long Quote Message", "siac.cqs.input.cta.v2.9.b.roundlotlongquotemessage", ftypes.STRING, nil, nil, nil, "Reports round lot quotes for a symbol using Long Quote format. May be used by FINRA ADF for round lot quotes when no FINRA BBO exists or no FINRA BBO change. Odd lot bids and/or offers can be included via optional Odd Lot Long Quote Appendages.")
omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_short_quote_message = ProtoField.new("Round Lot Short Quote Message", "siac.cqs.input.cta.v2.9.b.roundlotshortquotemessage", ftypes.STRING, nil, nil, nil, "Reports round lot quotes for a symbol when the quote meets Short Quote criteria. Odd lot bids and/or offers can be included via optional Odd Lot Short Quote Appendages.")
omi_siac_cqs_input_cta_v2_9_b.fields.sequence_information_and_message_count_inquiry_message = ProtoField.new("Sequence Information And Message Count Inquiry Message", "siac.cqs.input.cta.v2.9.b.sequenceinformationandmessagecountinquirymessage", ftypes.BYTES, nil, nil, nil, "Sent by Participants and the CQS processor to synchronize message sequence numbers. Consists of the Message Header only. Block Sequence Number must be set to Zero.")
omi_siac_cqs_input_cta_v2_9_b.fields.sequence_information_and_message_count_response_message = ProtoField.new("Sequence Information And Message Count Response Message", "siac.cqs.input.cta.v2.9.b.sequenceinformationandmessagecountresponsemessage", ftypes.STRING, nil, nil, nil, "Generated by CQS to a Participant in response to a Sequence Information and Message Count Inquiry message. Transmitted in a separate block.")
omi_siac_cqs_input_cta_v2_9_b.fields.short_quote_message = ProtoField.new("Short Quote Message", "siac.cqs.input.cta.v2.9.b.shortquotemessage", ftypes.STRING, nil, nil, nil, "Reports Bid and Offer quote information for a CTA eligible Equity, Local Issue or Bond meeting the Short Quote criteria. Will be discontinued in favor of Round Lot Short Quote.")
omi_siac_cqs_input_cta_v2_9_b.fields.special_long_quote_message = ProtoField.new("Special Long Quote Message", "siac.cqs.input.cta.v2.9.b.speciallongquotemessage", ftypes.STRING, nil, nil, nil, "Used only by FINRA ADF for CTA eligible Equity, Local Issue or Bond to identify the FINRA Best Bid and Best Offer at the Bid and/or Offer side. Will be discontinued in favor of Round Lot FINRA ADF Quote.")
omi_siac_cqs_input_cta_v2_9_b.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cqs.input.cta.v2.9.b.startofdaymessage", ftypes.BYTES, nil, nil, nil, "Sent by CQS to a Participant to indicate CQS' readiness to accept data transmission. Consists of the Message Header only.")
omi_siac_cqs_input_cta_v2_9_b.fields.test_message = ProtoField.new("Test Message", "siac.cqs.input.cta.v2.9.b.testmessage", ftypes.STRING, nil, nil, nil, "Generated by CQS or a Participant to exercise the line and verify transmission integrity. Transmitted as the only message in a block.")
omi_siac_cqs_input_cta_v2_9_b.fields.trading_status_message = ProtoField.new("Trading Status Message", "siac.cqs.input.cta.v2.9.b.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Allows a Participant that is the listing exchange to notify CQS of Trading Halts, Resumes, Indications, Imbalances, Short Sale Restriction Indicators and LULD Reference Prices. Bidirectional. Supported on both CQS and CTS input lines for redundancy.")
omi_siac_cqs_input_cta_v2_9_b.fields.warning_message = ProtoField.new("Warning Message", "siac.cqs.input.cta.v2.9.b.warningmessage", ftypes.STRING, nil, nil, nil, "Sent from CQS to a Participant in response to a Block Sequence Number Gap. The block will still be processed by CQS.")

-- Siac Cqs Input Cta 2.9.b Generated Fields
omi_siac_cqs_input_cta_v2_9_b.fields.message_index = ProtoField.new("Message Index", "siac.cqs.input.cta.v2.9.b.messageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_extended_quote_appendage_index = ProtoField.new("Odd Lot Bid Extended Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotbidextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_long_quote_appendage_index = ProtoField.new("Odd Lot Bid Long Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotbidlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_short_quote_appendage_index = ProtoField.new("Odd Lot Bid Short Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotbidshortquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_extended_quote_appendage_index = ProtoField.new("Odd Lot Offer Extended Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotofferextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_long_quote_appendage_index = ProtoField.new("Odd Lot Offer Long Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotofferlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_short_quote_appendage_index = ProtoField.new("Odd Lot Offer Short Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.oddlotoffershortquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_extended_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Bid Extended Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_long_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Bid Long Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_short_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Bid Short Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotbidshortquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_extended_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Offer Extended Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotofferextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_long_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Offer Long Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotofferlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_short_quote_appendage_index = ProtoField.new("Partial Reject Odd Lot Offer Short Quote Appendage Index", "siac.cqs.input.cta.v2.9.b.partialrejectoddlotoffershortquoteappendageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cqs_input_cta_v2_9_b.experts.block_size_too_small = ProtoExpert.new("siac.cqs.input.cta.v2.9.b.blocksizetoosmall", "Block Size too small to reach the end of its Block Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cqs_input_cta_v2_9_b.experts.block_checksum_incorrect = ProtoExpert.new("siac.cqs.input.cta.v2.9.b.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cqs Input Cta 2.9.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cqs_input_cta_v2_9_b.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cqs_input_cta_v2_9_b.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cqs Input Cta 2.9.b Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.repeating_groups = true
show.padding = false
show.indexes = true

-- Register Siac Cqs Input Cta 2.9.b Show Options
omi_siac_cqs_input_cta_v2_9_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cqs_input_cta_v2_9_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cqs_input_cta_v2_9_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cqs_input_cta_v2_9_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_siac_cqs_input_cta_v2_9_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cqs_input_cta_v2_9_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cqs_input_cta_v2_9_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cqs_input_cta_v2_9_b.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cqs_input_cta_v2_9_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_application_messages then
    show.application_messages = omi_siac_cqs_input_cta_v2_9_b.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_headers then
    show.headers = omi_siac_cqs_input_cta_v2_9_b.prefs.show_headers
  end
  if show.padding ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_padding then
    show.padding = omi_siac_cqs_input_cta_v2_9_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_siac_cqs_input_cta_v2_9_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_structs then
    show.structs = omi_siac_cqs_input_cta_v2_9_b.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cqs_input_cta_v2_9_b.prefs.show_indexes then
    show.indexes = omi_siac_cqs_input_cta_v2_9_b.prefs.show_indexes
  end
  if siac_cqs_input_cta_v2_9_b.timestamp_format ~= omi_siac_cqs_input_cta_v2_9_b.prefs.timestamp_format then
    siac_cqs_input_cta_v2_9_b.timestamp_format = omi_siac_cqs_input_cta_v2_9_b.prefs.timestamp_format
  end
  if siac_cqs_input_cta_v2_9_b.verify_checksums ~= omi_siac_cqs_input_cta_v2_9_b.prefs.verify_checksums then
    siac_cqs_input_cta_v2_9_b.verify_checksums = omi_siac_cqs_input_cta_v2_9_b.prefs.verify_checksums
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


-- Sum checksum: every byte of the range added, those of the checksum itself left out, reduced by the modulus
local function checksum_sum(range, skip, length, modulus)
  local bytes = range:bytes()
  local sum = 0

  for index = 0, bytes:len() - 1 do
    if index < skip or index >= skip + length then
      sum = sum + bytes:get_index(index)
    end
  end

  return sum % modulus
end
-----------------------------------------------------------------------
-- Siac Cqs Input Cta 2.9.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Latest lower threshold price of the Auction Collar. Implied
-- 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Price used by the exchange to establish the Auction Collar.
-- Implied 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Latest upper threshold price of the Auction Collar. Implied
-- 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Bid price. Implied 6 decimal places

siac_cqs_input_cta_v2_9_b.bid_price = {}

-- Size: Bid Price
siac_cqs_input_cta_v2_9_b.bid_price.size = 8

-- Parse: Bid Price
siac_cqs_input_cta_v2_9_b.bid_price.parse = TvbRange.uint64

-- Display: Bid Price
siac_cqs_input_cta_v2_9_b.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
siac_cqs_input_cta_v2_9_b.bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price
siac_cqs_input_cta_v2_9_b.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.bid_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.bid_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Bid price (Short form). Implied 2 decimal places

siac_cqs_input_cta_v2_9_b.bid_price_short = {}

-- Size: Bid Price Short
siac_cqs_input_cta_v2_9_b.bid_price_short.size = 2

-- Parse: Bid Price Short
siac_cqs_input_cta_v2_9_b.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
siac_cqs_input_cta_v2_9_b.bid_price_short.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price Short
siac_cqs_input_cta_v2_9_b.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
siac_cqs_input_cta_v2_9_b.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.bid_price_short.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.bid_price_short.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Bid size in shares

siac_cqs_input_cta_v2_9_b.bid_size = {}

-- Size: Bid Size
siac_cqs_input_cta_v2_9_b.bid_size.size = 4

-- Parse: Bid Size
siac_cqs_input_cta_v2_9_b.bid_size.parse = TvbRange.uint

-- Display: Bid Size
siac_cqs_input_cta_v2_9_b.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
siac_cqs_input_cta_v2_9_b.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.bid_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Bid size (Short form)

siac_cqs_input_cta_v2_9_b.bid_size_short = {}

-- Size: Bid Size Short
siac_cqs_input_cta_v2_9_b.bid_size_short.size = 2

-- Parse: Bid Size Short
siac_cqs_input_cta_v2_9_b.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
siac_cqs_input_cta_v2_9_b.bid_size_short.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size Short
siac_cqs_input_cta_v2_9_b.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.bid_size_short.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 2 bytes of the 4-byte sum of all bytes in the block, excluding this Block
-- Checksum field

siac_cqs_input_cta_v2_9_b.block_checksum = {}

-- Size: Block Checksum
siac_cqs_input_cta_v2_9_b.block_checksum.size = 2

-- Parse: Block Checksum
siac_cqs_input_cta_v2_9_b.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cqs_input_cta_v2_9_b.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cqs_input_cta_v2_9_b.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.block_checksum.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cqs_input_cta_v2_9_b.verify_checksums then
    local start = offset - 8
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cqs_input_cta_v2_9_b.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte: Binary zero pad byte present when the block would otherwise be an odd number of
-- bytes

siac_cqs_input_cta_v2_9_b.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cqs_input_cta_v2_9_b.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cqs_input_cta_v2_9_b.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cqs_input_cta_v2_9_b.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cqs_input_cta_v2_9_b.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.block_pad_byte.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Separator: Fixed 2-byte sequence 0xA5 0x5A that precedes every block. Not included in Block
-- Size.

siac_cqs_input_cta_v2_9_b.block_separator = {}

-- Size: Block Separator
siac_cqs_input_cta_v2_9_b.block_separator.size = 2

-- Parse: Block Separator
siac_cqs_input_cta_v2_9_b.block_separator.parse = TvbRange.uint

-- Display: Block Separator
siac_cqs_input_cta_v2_9_b.block_separator.display = function(value)
  return "Block Separator: "..value
end

-- Dissect: Block Separator
siac_cqs_input_cta_v2_9_b.block_separator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.block_separator.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.block_separator.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.block_separator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_separator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Sequential block sequence number; rolls over after 4,294,967,295

siac_cqs_input_cta_v2_9_b.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cqs_input_cta_v2_9_b.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cqs_input_cta_v2_9_b.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cqs_input_cta_v2_9_b.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cqs_input_cta_v2_9_b.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.block_sequence_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size in bytes of the entire transmission block

siac_cqs_input_cta_v2_9_b.block_size = {}

-- Size: Block Size
siac_cqs_input_cta_v2_9_b.block_size.size = 2

-- Parse: Block Size
siac_cqs_input_cta_v2_9_b.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cqs_input_cta_v2_9_b.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cqs_input_cta_v2_9_b.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.block_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.block_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Volume: Reported imbalance of buy orders without matching sell orders for the security for a
-- Participant. Optional set to zero

siac_cqs_input_cta_v2_9_b.buy_volume = {}

-- Size: Buy Volume
siac_cqs_input_cta_v2_9_b.buy_volume.size = 4

-- Parse: Buy Volume
siac_cqs_input_cta_v2_9_b.buy_volume.parse = TvbRange.uint

-- Display: Buy Volume
siac_cqs_input_cta_v2_9_b.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
siac_cqs_input_cta_v2_9_b.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.buy_volume.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.buy_volume.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clear Prior Odd Lot Quotes: Identifies whether to clear all previously reported odd lot bids
-- and/or offers for the Participant

siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes = {}

-- Size: Clear Prior Odd Lot Quotes
siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size = 1

-- Parse: Clear Prior Odd Lot Quotes
siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.parse = TvbRange.string

-- Display: Clear Prior Odd Lot Quotes
siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.display = function(value)
  if value == " " then
    return "Clear Prior Odd Lot Quotes: Not Applicable (<whitespace>)"
  end
  if value == "B" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Bids (B)"
  end
  if value == "S" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Offers (S)"
  end
  if value == "X" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Bids And Offers (X)"
  end

  return "Clear Prior Odd Lot Quotes: Unknown("..value..")"
end

-- Dissect: Clear Prior Odd Lot Quotes
siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.clear_prior_odd_lot_quotes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Bid Appendages: Number of odd lot bid appendages on a quote message. Optional
-- set to zero. Bid appendages are populated before any offer appendage

siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages = {}

-- Size: Count Of Odd Lot Bid Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size = 1

-- Parse: Count Of Odd Lot Bid Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Bid Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.display = function(value)
  return "Count Of Odd Lot Bid Appendages: "..value
end

-- Dissect: Count Of Odd Lot Bid Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.count_of_odd_lot_bid_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Offer Appendages: Number of odd lot offer appendages on a quote message.
-- Optional set to zero. Offer appendages are populated after any odd lot bid appendages

siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages = {}

-- Size: Count Of Odd Lot Offer Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size = 1

-- Parse: Count Of Odd Lot Offer Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Offer Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.display = function(value)
  return "Count Of Odd Lot Offer Appendages: "..value
end

-- Dissect: Count Of Odd Lot Offer Appendages
siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.count_of_odd_lot_offer_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Block Sequence Number: Next expected Participant Block Sequence Number returned by CQS in
-- a Sequence Information and Message Count Response

siac_cqs_input_cta_v2_9_b.current_block_sequence_number = {}

-- Size: Current Block Sequence Number
siac_cqs_input_cta_v2_9_b.current_block_sequence_number.size = 4

-- Parse: Current Block Sequence Number
siac_cqs_input_cta_v2_9_b.current_block_sequence_number.parse = TvbRange.uint

-- Display: Current Block Sequence Number
siac_cqs_input_cta_v2_9_b.current_block_sequence_number.display = function(value)
  return "Current Block Sequence Number: "..value
end

-- Dissect: Current Block Sequence Number
siac_cqs_input_cta_v2_9_b.current_block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.current_block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.current_block_sequence_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.current_block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.current_block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data: All ASCII characters starting with hex 0 and ending hex FF, in sequential order

siac_cqs_input_cta_v2_9_b.data = {}

-- Size: Data
siac_cqs_input_cta_v2_9_b.data.size = 256

-- Display: Data
siac_cqs_input_cta_v2_9_b.data.display = function(value)
  return "Data: "..value
end

-- Dissect: Data
siac_cqs_input_cta_v2_9_b.data.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.data.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Error code indicating the first error encountered while validating the rejected
-- Participant input message

siac_cqs_input_cta_v2_9_b.error_code = {}

-- Size: Error Code
siac_cqs_input_cta_v2_9_b.error_code.size = 1

-- Parse: Error Code
siac_cqs_input_cta_v2_9_b.error_code.parse = TvbRange.uint

-- Display: Error Code
siac_cqs_input_cta_v2_9_b.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
siac_cqs_input_cta_v2_9_b.error_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.error_code.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.error_code.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Indicator: For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote

siac_cqs_input_cta_v2_9_b.finra_bbo_indicator = {}

-- Size: Finra Bbo Indicator
siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.size = 1

-- Parse: Finra Bbo Indicator
siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.parse = TvbRange.string

-- Display: Finra Bbo Indicator
siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Indicator: Finra Bbo Indicator Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Bbo Indicator: No Finra Bbo Change (A)"
  end
  if value == "B" then
    return "Finra Bbo Indicator: No Finra Bbo Exists (B)"
  end

  return "Finra Bbo Indicator: Unknown("..value..")"
end

-- Dissect: Finra Bbo Indicator
siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Market Maker Id: FINRA ADF provided Market Maker ID that had the FINRA Best Bid
-- (FBBO). Left justified, space-filled

siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id = {}

-- Size: Finra Best Bid Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.size = 4

-- Display: Finra Best Bid Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.display = function(value)
  return "Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Finra Best Bid Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Price: FINRA ADF provided Best Bid Price that is the FINRA Best Bid (FBBO).
-- Implied 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.finra_best_bid_price = {}

-- Size: Finra Best Bid Price
siac_cqs_input_cta_v2_9_b.finra_best_bid_price.size = 8

-- Parse: Finra Best Bid Price
siac_cqs_input_cta_v2_9_b.finra_best_bid_price.parse = TvbRange.uint64

-- Display: Finra Best Bid Price
siac_cqs_input_cta_v2_9_b.finra_best_bid_price.display = function(value)
  return "Finra Best Bid Price: "..value
end

-- Translate: Finra Best Bid Price
siac_cqs_input_cta_v2_9_b.finra_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Bid Price
siac_cqs_input_cta_v2_9_b.finra_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Quote Condition: FINRA ADF provided Quote Condition associated with the FINRA Best
-- Bid Price. Space-filled when not applicable

siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition = {}

-- Size: Finra Best Bid Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.size = 1

-- Parse: Finra Best Bid Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.parse = TvbRange.string

-- Display: Finra Best Bid Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.display = function(value)
  return "Finra Best Bid Quote Condition: "..value
end

-- Dissect: Finra Best Bid Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Size: FINRA ADF provided Best Bid Size in shares. Optional set to zero

siac_cqs_input_cta_v2_9_b.finra_best_bid_size = {}

-- Size: Finra Best Bid Size
siac_cqs_input_cta_v2_9_b.finra_best_bid_size.size = 4

-- Parse: Finra Best Bid Size
siac_cqs_input_cta_v2_9_b.finra_best_bid_size.parse = TvbRange.uint

-- Display: Finra Best Bid Size
siac_cqs_input_cta_v2_9_b.finra_best_bid_size.display = function(value)
  return "Finra Best Bid Size: "..value
end

-- Dissect: Finra Best Bid Size
siac_cqs_input_cta_v2_9_b.finra_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_bid_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Market Maker Id: FINRA ADF provided Market Maker ID that had the FINRA Best
-- Offer (FBBO). Left justified, space-filled

siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id = {}

-- Size: Finra Best Offer Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.size = 4

-- Display: Finra Best Offer Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.display = function(value)
  return "Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Finra Best Offer Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Price: FINRA ADF provided Best Offer Price that is the FINRA Best Offer (FBBO).
-- Implied 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.finra_best_offer_price = {}

-- Size: Finra Best Offer Price
siac_cqs_input_cta_v2_9_b.finra_best_offer_price.size = 8

-- Parse: Finra Best Offer Price
siac_cqs_input_cta_v2_9_b.finra_best_offer_price.parse = TvbRange.uint64

-- Display: Finra Best Offer Price
siac_cqs_input_cta_v2_9_b.finra_best_offer_price.display = function(value)
  return "Finra Best Offer Price: "..value
end

-- Translate: Finra Best Offer Price
siac_cqs_input_cta_v2_9_b.finra_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Offer Price
siac_cqs_input_cta_v2_9_b.finra_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Quote Condition: FINRA ADF provided Quote Condition associated with the FINRA
-- Best Offer Price. Space-filled when not applicable

siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition = {}

-- Size: Finra Best Offer Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.size = 1

-- Parse: Finra Best Offer Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.parse = TvbRange.string

-- Display: Finra Best Offer Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.display = function(value)
  return "Finra Best Offer Quote Condition: "..value
end

-- Dissect: Finra Best Offer Quote Condition
siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Size: FINRA ADF provided Best Offer Size in shares. Optional set to zero

siac_cqs_input_cta_v2_9_b.finra_best_offer_size = {}

-- Size: Finra Best Offer Size
siac_cqs_input_cta_v2_9_b.finra_best_offer_size.size = 4

-- Parse: Finra Best Offer Size
siac_cqs_input_cta_v2_9_b.finra_best_offer_size.parse = TvbRange.uint

-- Display: Finra Best Offer Size
siac_cqs_input_cta_v2_9_b.finra_best_offer_size.display = function(value)
  return "Finra Best Offer Size: "..value
end

-- Dissect: Finra Best Offer Size
siac_cqs_input_cta_v2_9_b.finra_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.finra_best_offer_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.finra_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Market Maker Id: FINRA Market Maker ID of the quoting participant on FINRA's Alternative
-- Display Facility, or the FINRA ADF Identifier FNRA. Left justified, space-filled

siac_cqs_input_cta_v2_9_b.finra_market_maker_id = {}

-- Size: Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size = 4

-- Display: Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_market_maker_id.display = function(value)
  return "Finra Market Maker Id: "..value
end

-- Dissect: Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.finra_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.finra_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Reason for a Trading Halt

siac_cqs_input_cta_v2_9_b.halt_reason = {}

-- Size: Halt Reason
siac_cqs_input_cta_v2_9_b.halt_reason.size = 1

-- Parse: Halt Reason
siac_cqs_input_cta_v2_9_b.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cqs_input_cta_v2_9_b.halt_reason.display = function(value)
  if value == " " then
    return "Halt Reason: Halt Reason Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Halt Reason: Additional Information Requested (A)"
  end
  if value == "C" then
    return "Halt Reason: Regulatory Concern (C)"
  end
  if value == "D" then
    return "Halt Reason: News Released (D)"
  end
  if value == "E" then
    return "Halt Reason: Merger Effective (E)"
  end
  if value == "F" then
    return "Halt Reason: Etf Component Prices Not Available (F)"
  end
  if value == "I" then
    return "Halt Reason: Order Imbalance (I)"
  end
  if value == "M" then
    return "Halt Reason: Limit Up Limit Down Luld Trading Pause (M)"
  end
  if value == "N" then
    return "Halt Reason: Corporate Action (N)"
  end
  if value == "O" then
    return "Halt Reason: New Security Offering (O)"
  end
  if value == "P" then
    return "Halt Reason: News Pending (P)"
  end
  if value == "V" then
    return "Halt Reason: Intraday Indicative Value Not Available (V)"
  end
  if value == "X" then
    return "Halt Reason: Operational (X)"
  end
  if value == "Y" then
    return "Halt Reason: Sub Penny Trading (Y)"
  end
  if value == "1" then
    return "Halt Reason: Market Wide Circuit Breaker Level 1 Breached (1)"
  end
  if value == "2" then
    return "Halt Reason: Market Wide Circuit Breaker Level 2 Breached (2)"
  end
  if value == "3" then
    return "Halt Reason: Market Wide Circuit Breaker Level 3 Breached (3)"
  end

  return "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
siac_cqs_input_cta_v2_9_b.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.halt_reason.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price Upper Limit Price Band: High Indication Price for trading range or, when
-- paired with LULD Trading Pause, the Upper Limit Price Band. Implied 6 decimal places. Optional
-- set to zero

siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band = {}

-- Size: High Indication Price Upper Limit Price Band
siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.size = 8

-- Parse: High Indication Price Upper Limit Price Band
siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: High Indication Price Upper Limit Price Band
siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.display = function(value)
  return "High Indication Price Upper Limit Price Band: "..value
end

-- Translate: High Indication Price Upper Limit Price Band
siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price Upper Limit Price Band
siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.high_indication_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the quote

siac_cqs_input_cta_v2_9_b.instrument_type = {}

-- Size: Instrument Type
siac_cqs_input_cta_v2_9_b.instrument_type.size = 1

-- Parse: Instrument Type
siac_cqs_input_cta_v2_9_b.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cqs_input_cta_v2_9_b.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cqs_input_cta_v2_9_b.instrument_type.display = function(value)
  return siac_cqs_input_cta_v2_9_b.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cqs_input_cta_v2_9_b.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.instrument_type.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Participant Reference Number: Last Participant Reference Number received by CQS on the
-- individual line

siac_cqs_input_cta_v2_9_b.last_participant_reference_number = {}

-- Size: Last Participant Reference Number
siac_cqs_input_cta_v2_9_b.last_participant_reference_number.size = 8

-- Parse: Last Participant Reference Number
siac_cqs_input_cta_v2_9_b.last_participant_reference_number.parse = TvbRange.int64

-- Display: Last Participant Reference Number
siac_cqs_input_cta_v2_9_b.last_participant_reference_number.display = function(value)
  return "Last Participant Reference Number: "..value
end

-- Dissect: Last Participant Reference Number
siac_cqs_input_cta_v2_9_b.last_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.last_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.last_participant_reference_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.last_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.last_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price Opening Reopening Luld Reference Price: Last price for a security; when Security
-- Status is set to LULD Reference Price, contains the Opening (Reopening) LULD Reference Price
-- reported by the listing exchange. Implied 6 decimal places. Optional set to zero

siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price = {}

-- Size: Last Price Opening Reopening Luld Reference Price
siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.size = 8

-- Parse: Last Price Opening Reopening Luld Reference Price
siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.parse = TvbRange.uint64

-- Display: Last Price Opening Reopening Luld Reference Price
siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.display = function(value)
  return "Last Price Opening Reopening Luld Reference Price: "..value
end

-- Translate: Last Price Opening Reopening Luld Reference Price
siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Price Opening Reopening Luld Reference Price
siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.last_price_opening_reopening_luld_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price Lower Limit Price Band: Low Indication Price for trading range or, when
-- paired with LULD Trading Pause, the Lower Limit Price Band. Implied 6 decimal places. Optional
-- set to zero

siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band = {}

-- Size: Low Indication Price Lower Limit Price Band
siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.size = 8

-- Parse: Low Indication Price Lower Limit Price Band
siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Low Indication Price Lower Limit Price Band
siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.display = function(value)
  return "Low Indication Price Lower Limit Price Band: "..value
end

-- Translate: Low Indication Price Lower Limit Price Band
siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price Lower Limit Price Band
siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.low_indication_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition: Identifies the market condition of a quote for a security (Normal, Crossed, or
-- Locked)

siac_cqs_input_cta_v2_9_b.market_condition = {}

-- Size: Market Condition
siac_cqs_input_cta_v2_9_b.market_condition.size = 1

-- Parse: Market Condition
siac_cqs_input_cta_v2_9_b.market_condition.parse = TvbRange.string

-- Display: Market Condition
siac_cqs_input_cta_v2_9_b.market_condition.display = function(value)
  if value == " " then
    return "Market Condition: Normal Auction Market (<whitespace>)"
  end
  if value == "A" then
    return "Market Condition: Crossed Market (A)"
  end
  if value == "B" then
    return "Market Condition: Locked Market (B)"
  end

  return "Market Condition: Unknown("..value..")"
end

-- Dissect: Market Condition
siac_cqs_input_cta_v2_9_b.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.market_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.market_condition.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Message classification (Administrative, Control, Index, Market Status, Prior
-- Day, Trade)

siac_cqs_input_cta_v2_9_b.message_category = {}

-- Size: Message Category
siac_cqs_input_cta_v2_9_b.message_category.size = 1

-- Parse: Message Category
siac_cqs_input_cta_v2_9_b.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cqs_input_cta_v2_9_b.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["Q"] = "Message Category: Quote (Q)",
  ["T"] = "Message Category: Trade (T)",
}

siac_cqs_input_cta_v2_9_b.message_category.display = function(value)
  return siac_cqs_input_cta_v2_9_b.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cqs_input_cta_v2_9_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.message_category.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.message_category.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Count of messages received on the individual line since startup. Excludes Line
-- Integrity and Sequence Information and Message Count Inquiry messages

siac_cqs_input_cta_v2_9_b.message_count = {}

-- Size: Message Count
siac_cqs_input_cta_v2_9_b.message_count.size = 8

-- Parse: Message Count
siac_cqs_input_cta_v2_9_b.message_count.parse = TvbRange.uint64

-- Display: Message Count
siac_cqs_input_cta_v2_9_b.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
siac_cqs_input_cta_v2_9_b.message_count.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.message_count.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.message_count.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message ID: Identifies the individual message within the block, beginning with one (1) and
-- incremented for subsequent messages within a block

siac_cqs_input_cta_v2_9_b.message_id = {}

-- Size: Message ID
siac_cqs_input_cta_v2_9_b.message_id.size = 1

-- Parse: Message ID
siac_cqs_input_cta_v2_9_b.message_id.parse = TvbRange.uint

-- Display: Message ID
siac_cqs_input_cta_v2_9_b.message_id.display = function(value)
  return "Message ID: "..value
end

-- Dissect: Message ID
siac_cqs_input_cta_v2_9_b.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.message_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.message_id.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Total message length inclusive of the Message Header and Message Body

siac_cqs_input_cta_v2_9_b.message_length = {}

-- Size: Message Length
siac_cqs_input_cta_v2_9_b.message_length.size = 2

-- Parse: Message Length
siac_cqs_input_cta_v2_9_b.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cqs_input_cta_v2_9_b.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cqs_input_cta_v2_9_b.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.message_length.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.message_length.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Together with Message Category identifies the message

siac_cqs_input_cta_v2_9_b.message_type = {}

-- Size: Message Type
siac_cqs_input_cta_v2_9_b.message_type.size = 1

-- Parse: Message Type
siac_cqs_input_cta_v2_9_b.message_type.parse = TvbRange.string

-- Display: Message Type
siac_cqs_input_cta_v2_9_b.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
siac_cqs_input_cta_v2_9_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.message_type.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: Number of messages contained in the block data

siac_cqs_input_cta_v2_9_b.messages_in_block = {}

-- Size: Messages In Block
siac_cqs_input_cta_v2_9_b.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cqs_input_cta_v2_9_b.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cqs_input_cta_v2_9_b.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cqs_input_cta_v2_9_b.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.messages_in_block.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond portion of the timestamp

siac_cqs_input_cta_v2_9_b.nanoseconds = {}

-- Size: Nanoseconds
siac_cqs_input_cta_v2_9_b.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cqs_input_cta_v2_9_b.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cqs_input_cta_v2_9_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cqs_input_cta_v2_9_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.nanoseconds.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Number of manual or automatic extensions the applicable auction has
-- received. Optional set to zero

siac_cqs_input_cta_v2_9_b.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cqs_input_cta_v2_9_b.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cqs_input_cta_v2_9_b.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cqs_input_cta_v2_9_b.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cqs_input_cta_v2_9_b.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.number_of_extensions.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Market Maker Id: Identifier of the FINRA ADF Market Maker associated with the
-- respective FINRA odd lot bid or offer. Left justified, space-filled

siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id = {}

-- Size: Odd Lot Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size = 4

-- Display: Odd Lot Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.display = function(value)
  return "Odd Lot Finra Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Market Maker Id
siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_finra_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Appendage Type: Identifies the type of Odd Lot Quote appendage on a Partial Reject
-- Message (Short, Long, or Extended)

siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type = {}

-- Size: Odd Lot Quote Appendage Type
siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.size = 1

-- Parse: Odd Lot Quote Appendage Type
siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.parse = TvbRange.string

-- Display: Odd Lot Quote Appendage Type
siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.labels = {
  ["S"] = "Odd Lot Quote Appendage Type: Odd Lot Quote Short Appendage (S)",
  ["L"] = "Odd Lot Quote Appendage Type: Odd Lot Quote Long Appendage (L)",
  ["E"] = "Odd Lot Quote Appendage Type: Odd Lot Quote Extended Appendage (E)",
}

siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.display = function(value)
  return siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.labels[value] or "Odd Lot Quote Appendage Type: Unknown("..value..")"
end

-- Dissect: Odd Lot Quote Appendage Type
siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_appendage_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Price: Price associated with an odd lot bid or offer. Implied 6 decimal places

siac_cqs_input_cta_v2_9_b.odd_lot_quote_price = {}

-- Size: Odd Lot Quote Price
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size = 8

-- Parse: Odd Lot Quote Price
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.parse = TvbRange.uint64

-- Display: Odd Lot Quote Price
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.display = function(value)
  return "Odd Lot Quote Price: "..value
end

-- Translate: Odd Lot Quote Price
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Quote Price
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Price 2: Price associated with an odd lot bid or offer (short form). Implied 2
-- decimal places

siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2 = {}

-- Size: Odd Lot Quote Price 2
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size = 2

-- Parse: Odd Lot Quote Price 2
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.parse = TvbRange.uint

-- Display: Odd Lot Quote Price 2
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.display = function(value)
  return "Odd Lot Quote Price 2: "..value
end

-- Translate: Odd Lot Quote Price 2
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Odd Lot Quote Price 2
siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Size: Size associated with an odd lot bid or offer in shares. Set to zero indicates
-- removal of a previously reported odd lot at this price

siac_cqs_input_cta_v2_9_b.odd_lot_quote_size = {}

-- Size: Odd Lot Quote Size
siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size = 1

-- Parse: Odd Lot Quote Size
siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Quote Size
siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.display = function(value)
  return "Odd Lot Quote Size: "..value
end

-- Dissect: Odd Lot Quote Size
siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: Offer price. Implied 6 decimal places

siac_cqs_input_cta_v2_9_b.offer_price = {}

-- Size: Offer Price
siac_cqs_input_cta_v2_9_b.offer_price.size = 8

-- Parse: Offer Price
siac_cqs_input_cta_v2_9_b.offer_price.parse = TvbRange.uint64

-- Display: Offer Price
siac_cqs_input_cta_v2_9_b.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
siac_cqs_input_cta_v2_9_b.offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price
siac_cqs_input_cta_v2_9_b.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.offer_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.offer_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Offer price (Short form). Implied 2 decimal places

siac_cqs_input_cta_v2_9_b.offer_price_short = {}

-- Size: Offer Price Short
siac_cqs_input_cta_v2_9_b.offer_price_short.size = 2

-- Parse: Offer Price Short
siac_cqs_input_cta_v2_9_b.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
siac_cqs_input_cta_v2_9_b.offer_price_short.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price Short
siac_cqs_input_cta_v2_9_b.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
siac_cqs_input_cta_v2_9_b.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.offer_price_short.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.offer_price_short.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: Offer size in shares

siac_cqs_input_cta_v2_9_b.offer_size = {}

-- Size: Offer Size
siac_cqs_input_cta_v2_9_b.offer_size.size = 4

-- Parse: Offer Size
siac_cqs_input_cta_v2_9_b.offer_size.parse = TvbRange.uint

-- Display: Offer Size
siac_cqs_input_cta_v2_9_b.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
siac_cqs_input_cta_v2_9_b.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.offer_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: Offer size (Short form)

siac_cqs_input_cta_v2_9_b.offer_size_short = {}

-- Size: Offer Size Short
siac_cqs_input_cta_v2_9_b.offer_size_short.size = 2

-- Parse: Offer Size Short
siac_cqs_input_cta_v2_9_b.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
siac_cqs_input_cta_v2_9_b.offer_size_short.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size Short
siac_cqs_input_cta_v2_9_b.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.offer_size_short.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant ID: Identifies the Participant or Processor that generated the message

siac_cqs_input_cta_v2_9_b.participant_id = {}

-- Size: Participant ID
siac_cqs_input_cta_v2_9_b.participant_id.size = 1

-- Parse: Participant ID
siac_cqs_input_cta_v2_9_b.participant_id.parse = TvbRange.string

-- Display: Participant ID
siac_cqs_input_cta_v2_9_b.participant_id.display = function(value)
  return "Participant ID: "..value
end

-- Dissect: Participant ID
siac_cqs_input_cta_v2_9_b.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.participant_id.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Unique reference number per Participant ID, Trade Reporting
-- Facility, and Security Symbol; encodes a 6-byte ASCII Regional Reference Number in the low 6
-- bytes with the upper 2 bytes set to binary zero

siac_cqs_input_cta_v2_9_b.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cqs_input_cta_v2_9_b.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cqs_input_cta_v2_9_b.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cqs_input_cta_v2_9_b.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cqs_input_cta_v2_9_b.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.participant_reference_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Block Sequence Number: Block Sequence Number prior to the gap that triggered the Warning

siac_cqs_input_cta_v2_9_b.previous_block_sequence_number = {}

-- Size: Previous Block Sequence Number
siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.size = 4

-- Parse: Previous Block Sequence Number
siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.parse = TvbRange.uint

-- Display: Previous Block Sequence Number
siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.display = function(value)
  return "Previous Block Sequence Number: "..value
end

-- Dissect: Previous Block Sequence Number
siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.previous_block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Participant Reference Number: Participant Reference Number prior to the gap that
-- triggered the Warning

siac_cqs_input_cta_v2_9_b.previous_participant_reference_number = {}

-- Size: Previous Participant Reference Number
siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.size = 8

-- Parse: Previous Participant Reference Number
siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.parse = TvbRange.int64

-- Display: Previous Participant Reference Number
siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.display = function(value)
  return "Previous Participant Reference Number: "..value
end

-- Dissect: Previous Participant Reference Number
siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.previous_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Denotes a particular condition applicable to the quote. Used to determine
-- whether a quote qualifies for the Best Bid and Best Offer calculation

siac_cqs_input_cta_v2_9_b.quote_condition = {}

-- Size: Quote Condition
siac_cqs_input_cta_v2_9_b.quote_condition.size = 1

-- Parse: Quote Condition
siac_cqs_input_cta_v2_9_b.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
siac_cqs_input_cta_v2_9_b.quote_condition.labels = {
  ["A"] = "Quote Condition: Slow Quote On Offer Side (A)",
  ["B"] = "Quote Condition: Slow Quote On Bid Side (B)",
  ["C"] = "Quote Condition: Closing (C)",
  ["E"] = "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)",
  ["F"] = "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)",
  ["H"] = "Quote Condition: Slow Quote On The Bid And Offer Sides (H)",
  ["L"] = "Quote Condition: Closed Market Maker Finra (L)",
  ["N"] = "Quote Condition: Non Firm Quote (N)",
  ["O"] = "Quote Condition: Opening Quote (O)",
  ["R"] = "Quote Condition: Regular (R)",
  ["U"] = "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On Both Sides (U)",
  ["W"] = "Quote Condition: Slow Quote Due To Set Slow List On Both Sides (W)",
  ["4"] = "Quote Condition: On Demand Intra Day Auction (4)",
}

siac_cqs_input_cta_v2_9_b.quote_condition.display = function(value)
  return siac_cqs_input_cta_v2_9_b.quote_condition.labels[value] or "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
siac_cqs_input_cta_v2_9_b.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.quote_condition.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved for Future Use (TBD), space filled

siac_cqs_input_cta_v2_9_b.reserved = {}

-- Size: Reserved
siac_cqs_input_cta_v2_9_b.reserved.size = 4

-- Parse: Reserved
siac_cqs_input_cta_v2_9_b.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cqs_input_cta_v2_9_b.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cqs_input_cta_v2_9_b.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_input_cta_v2_9_b.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use (TBD)

siac_cqs_input_cta_v2_9_b.reserved_2 = {}

-- Size: Reserved 2
siac_cqs_input_cta_v2_9_b.reserved_2.size = 2

-- Parse: Reserved 2
siac_cqs_input_cta_v2_9_b.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
siac_cqs_input_cta_v2_9_b.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
siac_cqs_input_cta_v2_9_b.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.reserved_2.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.reserved_2.parse(range):tohex(false, " ")
  local display = siac_cqs_input_cta_v2_9_b.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 62: Reserved for future use (TBD)

siac_cqs_input_cta_v2_9_b.reserved_62 = {}

-- Size: Reserved 62
siac_cqs_input_cta_v2_9_b.reserved_62.size = 62

-- Parse: Reserved 62
siac_cqs_input_cta_v2_9_b.reserved_62.parse = TvbRange.bytes

-- Display: Reserved 62
siac_cqs_input_cta_v2_9_b.reserved_62.display = function(value)
  return "Reserved 62: "..value
end

-- Dissect: Reserved 62
siac_cqs_input_cta_v2_9_b.reserved_62.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.reserved_62.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.reserved_62.parse(range):tohex(false, " ")
  local display = siac_cqs_input_cta_v2_9_b.reserved_62.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.reserved_62, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use (TBD)

siac_cqs_input_cta_v2_9_b.reserved_8 = {}

-- Size: Reserved 8
siac_cqs_input_cta_v2_9_b.reserved_8.size = 8

-- Parse: Reserved 8
siac_cqs_input_cta_v2_9_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
siac_cqs_input_cta_v2_9_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
siac_cqs_input_cta_v2_9_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.reserved_8.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.reserved_8.parse(range):tohex(false, " ")
  local display = siac_cqs_input_cta_v2_9_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Interest Indicator: Identifies Retail Price Improvement (RPI) interest priced better than
-- the Protected BBO

siac_cqs_input_cta_v2_9_b.retail_interest_indicator = {}

-- Size: Retail Interest Indicator
siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size = 1

-- Parse: Retail Interest Indicator
siac_cqs_input_cta_v2_9_b.retail_interest_indicator.parse = TvbRange.string

-- Display: Retail Interest Indicator
siac_cqs_input_cta_v2_9_b.retail_interest_indicator.display = function(value)
  if value == " " then
    return "Retail Interest Indicator: Retail Interest Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Retail Interest Indicator: Retail Interest On Bid Quote (A)"
  end
  if value == "B" then
    return "Retail Interest Indicator: Retail Interest On Offer Quote (B)"
  end
  if value == "C" then
    return "Retail Interest Indicator: Retail Interest On Both The Bid And Offer Quotes (C)"
  end

  return "Retail Interest Indicator: Unknown("..value..")"
end

-- Dissect: Retail Interest Indicator
siac_cqs_input_cta_v2_9_b.retail_interest_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.retail_interest_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price: Round Lot bid price. Implied 6 decimal places

siac_cqs_input_cta_v2_9_b.round_lot_bid_price = {}

-- Size: Round Lot Bid Price
siac_cqs_input_cta_v2_9_b.round_lot_bid_price.size = 8

-- Parse: Round Lot Bid Price
siac_cqs_input_cta_v2_9_b.round_lot_bid_price.parse = TvbRange.uint64

-- Display: Round Lot Bid Price
siac_cqs_input_cta_v2_9_b.round_lot_bid_price.display = function(value)
  return "Round Lot Bid Price: "..value
end

-- Translate: Round Lot Bid Price
siac_cqs_input_cta_v2_9_b.round_lot_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Bid Price
siac_cqs_input_cta_v2_9_b.round_lot_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price Short: Round Lot bid price (Short form). Implied 2 decimal places

siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short = {}

-- Size: Round Lot Bid Price Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.size = 2

-- Parse: Round Lot Bid Price Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.parse = TvbRange.uint

-- Display: Round Lot Bid Price Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.display = function(value)
  return "Round Lot Bid Price: "..value
end

-- Translate: Round Lot Bid Price Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Round Lot Bid Price Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Size: Round Lot bid size in shares

siac_cqs_input_cta_v2_9_b.round_lot_bid_size = {}

-- Size: Round Lot Bid Size
siac_cqs_input_cta_v2_9_b.round_lot_bid_size.size = 4

-- Parse: Round Lot Bid Size
siac_cqs_input_cta_v2_9_b.round_lot_bid_size.parse = TvbRange.uint

-- Display: Round Lot Bid Size
siac_cqs_input_cta_v2_9_b.round_lot_bid_size.display = function(value)
  return "Round Lot Bid Size: "..value
end

-- Dissect: Round Lot Bid Size
siac_cqs_input_cta_v2_9_b.round_lot_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_bid_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Size Short: Round Lot bid size (Short form)

siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short = {}

-- Size: Round Lot Bid Size Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.size = 2

-- Parse: Round Lot Bid Size Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.parse = TvbRange.uint

-- Display: Round Lot Bid Size Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.display = function(value)
  return "Round Lot Bid Size: "..value
end

-- Dissect: Round Lot Bid Size Short
siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price: Round Lot offer price. Implied 6 decimal places

siac_cqs_input_cta_v2_9_b.round_lot_offer_price = {}

-- Size: Round Lot Offer Price
siac_cqs_input_cta_v2_9_b.round_lot_offer_price.size = 8

-- Parse: Round Lot Offer Price
siac_cqs_input_cta_v2_9_b.round_lot_offer_price.parse = TvbRange.uint64

-- Display: Round Lot Offer Price
siac_cqs_input_cta_v2_9_b.round_lot_offer_price.display = function(value)
  return "Round Lot Offer Price: "..value
end

-- Translate: Round Lot Offer Price
siac_cqs_input_cta_v2_9_b.round_lot_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Offer Price
siac_cqs_input_cta_v2_9_b.round_lot_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price Short: Round Lot offer price (Short form). Implied 2 decimal places

siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short = {}

-- Size: Round Lot Offer Price Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.size = 2

-- Parse: Round Lot Offer Price Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.parse = TvbRange.uint

-- Display: Round Lot Offer Price Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.display = function(value)
  return "Round Lot Offer Price: "..value
end

-- Translate: Round Lot Offer Price Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Round Lot Offer Price Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.parse(range)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.translate(raw)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Size: Round Lot offer size in shares

siac_cqs_input_cta_v2_9_b.round_lot_offer_size = {}

-- Size: Round Lot Offer Size
siac_cqs_input_cta_v2_9_b.round_lot_offer_size.size = 4

-- Parse: Round Lot Offer Size
siac_cqs_input_cta_v2_9_b.round_lot_offer_size.parse = TvbRange.uint

-- Display: Round Lot Offer Size
siac_cqs_input_cta_v2_9_b.round_lot_offer_size.display = function(value)
  return "Round Lot Offer Size: "..value
end

-- Dissect: Round Lot Offer Size
siac_cqs_input_cta_v2_9_b.round_lot_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_offer_size.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Size Short: Round Lot offer size (Short form)

siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short = {}

-- Size: Round Lot Offer Size Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.size = 2

-- Parse: Round Lot Offer Size Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.parse = TvbRange.uint

-- Display: Round Lot Offer Size Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.display = function(value)
  return "Round Lot Offer Size: "..value
end

-- Dissect: Round Lot Offer Size Short
siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC

siac_cqs_input_cta_v2_9_b.seconds = {}

-- Size: Seconds
siac_cqs_input_cta_v2_9_b.seconds.size = 4

-- Parse: Seconds
siac_cqs_input_cta_v2_9_b.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cqs_input_cta_v2_9_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.seconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cqs_input_cta_v2_9_b.fields.seconds
  if siac_cqs_input_cta_v2_9_b.timestamp_format == 3 then field = omi_siac_cqs_input_cta_v2_9_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Trading action on the Trading Status (Category T Type S) message

siac_cqs_input_cta_v2_9_b.security_status = {}

-- Size: Security Status
siac_cqs_input_cta_v2_9_b.security_status.size = 1

-- Parse: Security Status
siac_cqs_input_cta_v2_9_b.security_status.parse = TvbRange.string

-- Display: Security Status
siac_cqs_input_cta_v2_9_b.security_status.display = function(value)
  if value == " " then
    return "Security Status: Security Status Not Applicable (<whitespace>)"
  end
  if value == "2" then
    return "Security Status: Trading Halt (2)"
  end
  if value == "3" then
    return "Security Status: Resume (3)"
  end
  if value == "5" then
    return "Security Status: Price Indication (5)"
  end
  if value == "6" then
    return "Security Status: Trading Range Indication (6)"
  end
  if value == "7" then
    return "Security Status: Market Imbalance Buy (7)"
  end
  if value == "8" then
    return "Security Status: Market Imbalance Sell (8)"
  end
  if value == "9" then
    return "Security Status: Closing Imbalance Buy (9)"
  end
  if value == "A" then
    return "Security Status: Closing Imbalance Sell (A)"
  end
  if value == "C" then
    return "Security Status: No Market Imbalance (C)"
  end
  if value == "D" then
    return "Security Status: No Closing Imbalance (D)"
  end
  if value == "E" then
    return "Security Status: Short Sale Restriction (E)"
  end
  if value == "F" then
    return "Security Status: Limit Up Limit Down Luld Reference Price (F)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
siac_cqs_input_cta_v2_9_b.security_status.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_status.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.security_status.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status Indicator: Security Status Indicator codes in input Quote messages are not
-- supported by CQS. Must be Space

siac_cqs_input_cta_v2_9_b.security_status_indicator = {}

-- Size: Security Status Indicator
siac_cqs_input_cta_v2_9_b.security_status_indicator.size = 1

-- Parse: Security Status Indicator
siac_cqs_input_cta_v2_9_b.security_status_indicator.parse = TvbRange.string

-- Display: Security Status Indicator
siac_cqs_input_cta_v2_9_b.security_status_indicator.display = function(value)
  return "Security Status Indicator: "..value
end

-- Dissect: Security Status Indicator
siac_cqs_input_cta_v2_9_b.security_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.security_status_indicator.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.security_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Left justified, space-filled. Root symbol may be 1 to 6 characters with
-- remaining characters available for possible suffixes

siac_cqs_input_cta_v2_9_b.security_symbol = {}

-- Size: Security Symbol
siac_cqs_input_cta_v2_9_b.security_symbol.size = 11

-- Display: Security Symbol
siac_cqs_input_cta_v2_9_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cqs_input_cta_v2_9_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Begin Range: Left justified, space-filled. Contains the alphabetic range for the
-- first symbol

siac_cqs_input_cta_v2_9_b.security_symbol_begin_range = {}

-- Size: Security Symbol Begin Range
siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.size = 11

-- Display: Security Symbol Begin Range
siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.display = function(value)
  return "Security Symbol Begin Range: "..value
end

-- Dissect: Security Symbol Begin Range
siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_begin_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol End Range: Left justified, space-filled. Contains the alphabetic range for the
-- last symbol

siac_cqs_input_cta_v2_9_b.security_symbol_end_range = {}

-- Size: Security Symbol End Range
siac_cqs_input_cta_v2_9_b.security_symbol_end_range.size = 11

-- Display: Security Symbol End Range
siac_cqs_input_cta_v2_9_b.security_symbol_end_range.display = function(value)
  return "Security Symbol End Range: "..value
end

-- Dissect: Security Symbol End Range
siac_cqs_input_cta_v2_9_b.security_symbol_end_range.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_symbol_end_range.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.security_symbol_end_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_end_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Left justified, space-filled. Short form security symbol used in Short
-- Quote messages

siac_cqs_input_cta_v2_9_b.security_symbol_short = {}

-- Size: Security Symbol Short
siac_cqs_input_cta_v2_9_b.security_symbol_short.size = 5

-- Display: Security Symbol Short
siac_cqs_input_cta_v2_9_b.security_symbol_short.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol Short
siac_cqs_input_cta_v2_9_b.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_input_cta_v2_9_b.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Volume: Reported imbalance of sell orders without matching buy orders for the security for a
-- Participant

siac_cqs_input_cta_v2_9_b.sell_volume = {}

-- Size: Sell Volume
siac_cqs_input_cta_v2_9_b.sell_volume.size = 4

-- Parse: Sell Volume
siac_cqs_input_cta_v2_9_b.sell_volume.parse = TvbRange.uint

-- Display: Sell Volume
siac_cqs_input_cta_v2_9_b.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
siac_cqs_input_cta_v2_9_b.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.sell_volume.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.sell_volume.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.sell_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Condition: Identifies the settlement condition for a security

siac_cqs_input_cta_v2_9_b.settlement_condition = {}

-- Size: Settlement Condition
siac_cqs_input_cta_v2_9_b.settlement_condition.size = 1

-- Parse: Settlement Condition
siac_cqs_input_cta_v2_9_b.settlement_condition.parse = TvbRange.string

-- Display: Settlement Condition
siac_cqs_input_cta_v2_9_b.settlement_condition.display = function(value)
  if value == " " then
    return "Settlement Condition: Regular Way Settlement (<whitespace>)"
  end
  if value == "A" then
    return "Settlement Condition: Cash Only Settlement (A)"
  end
  if value == "B" then
    return "Settlement Condition: Next Day Only Settlement (B)"
  end

  return "Settlement Condition: Unknown("..value..")"
end

-- Dissect: Settlement Condition
siac_cqs_input_cta_v2_9_b.settlement_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.settlement_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.settlement_condition.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.settlement_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.settlement_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect

siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Short Sale Restriction Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Activated (A)"
  end
  if value == "C" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Continued (C)"
  end
  if value == "D" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Deactivated (D)"
  end

  return "Short Sale Restriction Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction Indicator
siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status Id: Unique identifier for each Trading Status Message; used to eliminate duplicate
-- Trading Status messages received over CQS and CTS input lines

siac_cqs_input_cta_v2_9_b.trading_status_id = {}

-- Size: Trading Status Id
siac_cqs_input_cta_v2_9_b.trading_status_id.size = 4

-- Parse: Trading Status Id
siac_cqs_input_cta_v2_9_b.trading_status_id.parse = TvbRange.uint

-- Display: Trading Status Id
siac_cqs_input_cta_v2_9_b.trading_status_id.display = function(value)
  return "Trading Status Id: "..value
end

-- Dissect: Trading Status Id
siac_cqs_input_cta_v2_9_b.trading_status_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.trading_status_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.trading_status_id.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.trading_status_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.trading_status_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates the Cta binary protocol version

siac_cqs_input_cta_v2_9_b.version = {}

-- Size: Version
siac_cqs_input_cta_v2_9_b.version.size = 1

-- Parse: Version
siac_cqs_input_cta_v2_9_b.version.parse = TvbRange.uint

-- Display: Version
siac_cqs_input_cta_v2_9_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cqs_input_cta_v2_9_b.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_input_cta_v2_9_b.version.size
  local range = buffer(offset, length)
  local value = siac_cqs_input_cta_v2_9_b.version.parse(range)
  local display = siac_cqs_input_cta_v2_9_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cqs Input Cta 2.9.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trading Status Message: Allows a Participant that is the listing exchange to notify CQS of
-- Trading Halts, Resumes, Indications, Imbalances, Short Sale Restriction Indicators and LULD
-- Reference Prices. Bidirectional. Supported on both CQS and CTS input lines for redundancy.

siac_cqs_input_cta_v2_9_b.trading_status_message = {}

-- Size: Trading Status Message
siac_cqs_input_cta_v2_9_b.trading_status_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol.size + 
  siac_cqs_input_cta_v2_9_b.instrument_type.size + 
  siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.size + 
  siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.size + 
  siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.size + 
  siac_cqs_input_cta_v2_9_b.buy_volume.size + 
  siac_cqs_input_cta_v2_9_b.sell_volume.size + 
  siac_cqs_input_cta_v2_9_b.security_status.size + 
  siac_cqs_input_cta_v2_9_b.halt_reason.size + 
  siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.size + 
  siac_cqs_input_cta_v2_9_b.trading_status_id.size

-- Display: Trading Status Message
siac_cqs_input_cta_v2_9_b.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
siac_cqs_input_cta_v2_9_b.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_input_cta_v2_9_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Price Opening Reopening Luld Reference Price: Long
  index, last_price_opening_reopening_luld_reference_price = siac_cqs_input_cta_v2_9_b.last_price_opening_reopening_luld_reference_price.dissect(buffer, index, packet, parent)

  -- High Indication Price Upper Limit Price Band: Long
  index, high_indication_price_upper_limit_price_band = siac_cqs_input_cta_v2_9_b.high_indication_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Low Indication Price Lower Limit Price Band: Long
  index, low_indication_price_lower_limit_price_band = siac_cqs_input_cta_v2_9_b.low_indication_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Buy Volume: Integer
  index, buy_volume = siac_cqs_input_cta_v2_9_b.buy_volume.dissect(buffer, index, packet, parent)

  -- Sell Volume: Integer
  index, sell_volume = siac_cqs_input_cta_v2_9_b.sell_volume.dissect(buffer, index, packet, parent)

  -- Security Status: Char
  index, security_status = siac_cqs_input_cta_v2_9_b.security_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_input_cta_v2_9_b.halt_reason.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trading Status Id: Integer
  index, trading_status_id = siac_cqs_input_cta_v2_9_b.trading_status_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
siac_cqs_input_cta_v2_9_b.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.trading_status_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Extended Quote Appendage: Repeating Odd Lot Extended Quote Appendage for the offer
-- side, including FINRA Market Maker ID

siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage = {}

-- Size: Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size

-- Display: Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Extended Quote Appendage Index
  if odd_lot_offer_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_extended_quote_appendage_index, odd_lot_offer_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Extended Quote Appendage: Repeating Odd Lot Extended Quote Appendage for the bid
-- side, including FINRA Market Maker ID

siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage = {}

-- Size: Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size

-- Display: Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Extended Quote Appendage Index
  if odd_lot_bid_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_extended_quote_appendage_index, odd_lot_bid_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Finra Adf Quote Message: Used only by FINRA ADF to report odd lot bids and offers via
-- optional repeatable Odd Lot Extended Quote Appendages.

siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message = {}

-- Calculate size of: Odd Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 13

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 13, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 13

  return index
end

-- Display: Odd Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  return index
end

-- Dissect: Odd Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_finra_adf_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Long Quote Appendage: Repeating Odd Lot Long Quote Appendage for the offer side

siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage = {}

-- Size: Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Long Quote Appendage Index
  if odd_lot_offer_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_long_quote_appendage_index, odd_lot_offer_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Long Quote Appendage: Repeating Odd Lot Long Quote Appendage for the bid side

siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage = {}

-- Size: Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Long Quote Appendage Index
  if odd_lot_bid_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_long_quote_appendage_index, odd_lot_bid_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Long Quote Message: Reports odd lot bids and offers via optional repeatable Odd Lot Long
-- Quote Appendages. Used when there is no round lot update.

siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message = {}

-- Calculate size of: Odd Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_long_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_long_quote_appendage_count * 9

  -- Calculate field size from count
  local odd_lot_offer_long_quote_appendage_count = buffer(offset + 13, 1):uint()
  index = index + odd_lot_offer_long_quote_appendage_count * 9

  return index
end

-- Display: Odd Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Long Quote Appendage
  for odd_lot_bid_long_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_long_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_long_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Long Quote Appendage
  for odd_lot_offer_long_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_long_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_long_quote_appendage_index)
  end

  return index
end

-- Dissect: Odd Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Short Quote Appendage: Repeating Odd Lot Short Quote Appendage for the offer side

siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage = {}

-- Size: Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Short Quote Appendage Index
  if odd_lot_offer_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_short_quote_appendage_index, odd_lot_offer_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price 2: Short
  index, odd_lot_quote_price_2 = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_offer_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Short Quote Appendage: Repeating Odd Lot Short Quote Appendage for the bid side

siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage = {}

-- Size: Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Short Quote Appendage Index
  if odd_lot_bid_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_short_quote_appendage_index, odd_lot_bid_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price 2: Short
  index, odd_lot_quote_price_2 = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_bid_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Short Quote Message: Reports odd lot bids and offers via optional repeatable Odd Lot
-- Short Quote Appendages. Used when there is no round lot update.

siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message = {}

-- Calculate size of: Odd Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol_short.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_short_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_short_quote_appendage_count * 3

  -- Calculate field size from count
  local odd_lot_offer_short_quote_appendage_count = buffer(offset + 7, 1):uint()
  index = index + odd_lot_offer_short_quote_appendage_count * 3

  return index
end

-- Display: Odd Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cqs_input_cta_v2_9_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Short Quote Appendage
  for odd_lot_bid_short_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_short_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_short_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Short Quote Appendage
  for odd_lot_offer_short_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_short_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_short_quote_appendage_index)
  end

  return index
end

-- Dissect: Odd Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_short_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Timestamp 2

siac_cqs_input_cta_v2_9_b.timestamp_2 = {}

-- Size: Timestamp 2
siac_cqs_input_cta_v2_9_b.timestamp_2.size =
  siac_cqs_input_cta_v2_9_b.seconds.size + 
  siac_cqs_input_cta_v2_9_b.nanoseconds.size

-- Display: Timestamp 2
siac_cqs_input_cta_v2_9_b.timestamp_2.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_input_cta_v2_9_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 2
siac_cqs_input_cta_v2_9_b.timestamp_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_input_cta_v2_9_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_input_cta_v2_9_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_2 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_2
end

-- Dissect: Timestamp 2
siac_cqs_input_cta_v2_9_b.timestamp_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_input_cta_v2_9_b.timestamp_2.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_2_utc
    if siac_cqs_input_cta_v2_9_b.timestamp_format == 2 then field = omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_2 end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Timestamp 2: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cqs_input_cta_v2_9_b.timestamp_2.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.timestamp_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Finra Adf Quote Message: Used only by FINRA ADF to identify the FINRA Best Bid and Best
-- Offer for Market Makers inclusive of changes to any existing FINRA BBO. Odd lot quotes can be
-- included via optional Odd Lot Extended Quote Appendages.

siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message = {}

-- Calculate size of: Round Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol.size

  index = index + siac_cqs_input_cta_v2_9_b.quote_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_price.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_size.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_price.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_size.size

  index = index + siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size

  index = index + siac_cqs_input_cta_v2_9_b.settlement_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.market_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_bid_price.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_bid_size.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_offer_price.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_offer_size.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.size

  index = index + siac_cqs_input_cta_v2_9_b.timestamp_2.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 13

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 87, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 13

  return index
end

-- Display: Round Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_input_cta_v2_9_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price: Long
  index, round_lot_bid_price = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size: Integer
  index, round_lot_bid_size = siac_cqs_input_cta_v2_9_b.round_lot_bid_size.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price: Long
  index, round_lot_offer_price = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size: Integer
  index, round_lot_offer_size = siac_cqs_input_cta_v2_9_b.round_lot_offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_input_cta_v2_9_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_input_cta_v2_9_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_input_cta_v2_9_b.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_input_cta_v2_9_b.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_input_cta_v2_9_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  return index
end

-- Dissect: Round Lot Finra Adf Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_finra_adf_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Long Quote Message: Reports round lot quotes for a symbol using Long Quote format. May
-- be used by FINRA ADF for round lot quotes when no FINRA BBO exists or no FINRA BBO change. Odd
-- lot bids and/or offers can be included via optional Odd Lot Long Quote Appendages.

siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message = {}

-- Calculate size of: Round Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol.size

  index = index + siac_cqs_input_cta_v2_9_b.quote_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_price.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_size.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_price.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_size.size

  index = index + siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size

  index = index + siac_cqs_input_cta_v2_9_b.settlement_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.market_condition.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size

  index = index + siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.size

  index = index + siac_cqs_input_cta_v2_9_b.timestamp_2.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_long_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_long_quote_appendage_count * 9

  -- Calculate field size from count
  local odd_lot_offer_long_quote_appendage_count = buffer(offset + 54, 1):uint()
  index = index + odd_lot_offer_long_quote_appendage_count * 9

  return index
end

-- Display: Round Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_input_cta_v2_9_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price: Long
  index, round_lot_bid_price = siac_cqs_input_cta_v2_9_b.round_lot_bid_price.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size: Integer
  index, round_lot_bid_size = siac_cqs_input_cta_v2_9_b.round_lot_bid_size.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price: Long
  index, round_lot_offer_price = siac_cqs_input_cta_v2_9_b.round_lot_offer_price.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size: Integer
  index, round_lot_offer_size = siac_cqs_input_cta_v2_9_b.round_lot_offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_input_cta_v2_9_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_input_cta_v2_9_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Indicator: Char
  index, finra_bbo_indicator = siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_input_cta_v2_9_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Long Quote Appendage
  for odd_lot_bid_long_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_long_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_long_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Long Quote Appendage
  for odd_lot_offer_long_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_long_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_long_quote_appendage_index)
  end

  return index
end

-- Dissect: Round Lot Long Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Short Quote Message: Reports round lot quotes for a symbol when the quote meets Short
-- Quote criteria. Odd lot bids and/or offers can be included via optional Odd Lot Short Quote
-- Appendages.

siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message = {}

-- Calculate size of: Round Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.security_symbol_short.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.size

  index = index + siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.size

  index = index + siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_short_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_short_quote_appendage_count * 3

  -- Calculate field size from count
  local odd_lot_offer_short_quote_appendage_count = buffer(offset + 15, 1):uint()
  index = index + odd_lot_offer_short_quote_appendage_count * 3

  return index
end

-- Display: Round Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cqs_input_cta_v2_9_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price Short: Short
  index, round_lot_bid_price_short = siac_cqs_input_cta_v2_9_b.round_lot_bid_price_short.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size Short: Short
  index, round_lot_bid_size_short = siac_cqs_input_cta_v2_9_b.round_lot_bid_size_short.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price Short: Short
  index, round_lot_offer_price_short = siac_cqs_input_cta_v2_9_b.round_lot_offer_price_short.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size Short: Short
  index, round_lot_offer_size_short = siac_cqs_input_cta_v2_9_b.round_lot_offer_size_short.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_input_cta_v2_9_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Short Quote Appendage
  for odd_lot_bid_short_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_short_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_bid_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_short_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Short Quote Appendage
  for odd_lot_offer_short_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_short_quote_appendage = siac_cqs_input_cta_v2_9_b.odd_lot_offer_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_short_quote_appendage_index)
  end

  return index
end

-- Dissect: Round Lot Short Quote Message
siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.round_lot_short_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Special Long Quote Message: Used only by FINRA ADF for CTA eligible Equity, Local Issue or Bond
-- to identify the FINRA Best Bid and Best Offer at the Bid and/or Offer side. Will be discontinued
-- in favor of Round Lot FINRA ADF Quote.

siac_cqs_input_cta_v2_9_b.special_long_quote_message = {}

-- Size: Special Long Quote Message
siac_cqs_input_cta_v2_9_b.special_long_quote_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol.size + 
  siac_cqs_input_cta_v2_9_b.instrument_type.size + 
  siac_cqs_input_cta_v2_9_b.quote_condition.size + 
  siac_cqs_input_cta_v2_9_b.security_status_indicator.size + 
  siac_cqs_input_cta_v2_9_b.bid_price.size + 
  siac_cqs_input_cta_v2_9_b.bid_size.size + 
  siac_cqs_input_cta_v2_9_b.offer_price.size + 
  siac_cqs_input_cta_v2_9_b.offer_size.size + 
  siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size + 
  siac_cqs_input_cta_v2_9_b.settlement_condition.size + 
  siac_cqs_input_cta_v2_9_b.market_condition.size + 
  siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_bid_price.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_bid_size.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_offer_price.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_offer_size.size + 
  siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.size + 
  siac_cqs_input_cta_v2_9_b.timestamp_2.size + 
  siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.size

-- Display: Special Long Quote Message
siac_cqs_input_cta_v2_9_b.special_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Special Long Quote Message
siac_cqs_input_cta_v2_9_b.special_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_input_cta_v2_9_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_input_cta_v2_9_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_input_cta_v2_9_b.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price: Long
  index, bid_price = siac_cqs_input_cta_v2_9_b.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = siac_cqs_input_cta_v2_9_b.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Price: Long
  index, offer_price = siac_cqs_input_cta_v2_9_b.offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: Integer
  index, offer_size = siac_cqs_input_cta_v2_9_b.offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_input_cta_v2_9_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_input_cta_v2_9_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_input_cta_v2_9_b.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_input_cta_v2_9_b.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_input_cta_v2_9_b.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_input_cta_v2_9_b.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_input_cta_v2_9_b.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_input_cta_v2_9_b.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_input_cta_v2_9_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Special Long Quote Message
siac_cqs_input_cta_v2_9_b.special_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.special_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.special_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.special_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.special_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Quote Message: Reports quote information for a CTA eligible Equity, Local Issue or Bond.
-- Used to report trading suspensions, price indications and trading range indications on the CQS
-- input lines. Will be discontinued in favor of Round Lot Long Quote.

siac_cqs_input_cta_v2_9_b.long_quote_message = {}

-- Size: Long Quote Message
siac_cqs_input_cta_v2_9_b.long_quote_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol.size + 
  siac_cqs_input_cta_v2_9_b.instrument_type.size + 
  siac_cqs_input_cta_v2_9_b.quote_condition.size + 
  siac_cqs_input_cta_v2_9_b.security_status_indicator.size + 
  siac_cqs_input_cta_v2_9_b.bid_price.size + 
  siac_cqs_input_cta_v2_9_b.bid_size.size + 
  siac_cqs_input_cta_v2_9_b.offer_price.size + 
  siac_cqs_input_cta_v2_9_b.offer_size.size + 
  siac_cqs_input_cta_v2_9_b.retail_interest_indicator.size + 
  siac_cqs_input_cta_v2_9_b.settlement_condition.size + 
  siac_cqs_input_cta_v2_9_b.market_condition.size + 
  siac_cqs_input_cta_v2_9_b.finra_market_maker_id.size + 
  siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.size + 
  siac_cqs_input_cta_v2_9_b.timestamp_2.size + 
  siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.size

-- Display: Long Quote Message
siac_cqs_input_cta_v2_9_b.long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Quote Message
siac_cqs_input_cta_v2_9_b.long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_input_cta_v2_9_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_input_cta_v2_9_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_input_cta_v2_9_b.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price: Long
  index, bid_price = siac_cqs_input_cta_v2_9_b.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = siac_cqs_input_cta_v2_9_b.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Price: Long
  index, offer_price = siac_cqs_input_cta_v2_9_b.offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: Integer
  index, offer_size = siac_cqs_input_cta_v2_9_b.offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_input_cta_v2_9_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_input_cta_v2_9_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_input_cta_v2_9_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_input_cta_v2_9_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Indicator: Char
  index, finra_bbo_indicator = siac_cqs_input_cta_v2_9_b.finra_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_input_cta_v2_9_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_input_cta_v2_9_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Quote Message
siac_cqs_input_cta_v2_9_b.long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.long_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Quote Message: Reports Bid and Offer quote information for a CTA eligible Equity, Local
-- Issue or Bond meeting the Short Quote criteria. Will be discontinued in favor of Round Lot Short
-- Quote.

siac_cqs_input_cta_v2_9_b.short_quote_message = {}

-- Size: Short Quote Message
siac_cqs_input_cta_v2_9_b.short_quote_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol_short.size + 
  siac_cqs_input_cta_v2_9_b.bid_price_short.size + 
  siac_cqs_input_cta_v2_9_b.bid_size_short.size + 
  siac_cqs_input_cta_v2_9_b.offer_price_short.size + 
  siac_cqs_input_cta_v2_9_b.offer_size_short.size + 
  siac_cqs_input_cta_v2_9_b.reserved_2.size

-- Display: Short Quote Message
siac_cqs_input_cta_v2_9_b.short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Quote Message
siac_cqs_input_cta_v2_9_b.short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cqs_input_cta_v2_9_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Short
  index, bid_price_short = siac_cqs_input_cta_v2_9_b.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Short
  index, bid_size_short = siac_cqs_input_cta_v2_9_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: Short
  index, offer_price_short = siac_cqs_input_cta_v2_9_b.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: Short
  index, offer_size_short = siac_cqs_input_cta_v2_9_b.offer_size_short.dissect(buffer, index, packet, parent)

  -- Reserved 2: Char[]
  if show.padding then
    index, reserved_2 = siac_cqs_input_cta_v2_9_b.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_input_cta_v2_9_b.reserved_2.size
  end

  return index
end

-- Dissect: Short Quote Message
siac_cqs_input_cta_v2_9_b.short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.short_quote_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: Transmitted when a Participant in a CTA eligible security requires
-- Auction Information. Initial Auction Collar is published after the LULD Trading Pause.

siac_cqs_input_cta_v2_9_b.auction_status_message = {}

-- Size: Auction Status Message
siac_cqs_input_cta_v2_9_b.auction_status_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol.size + 
  siac_cqs_input_cta_v2_9_b.instrument_type.size + 
  siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.size + 
  siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.size + 
  siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.size + 
  siac_cqs_input_cta_v2_9_b.number_of_extensions.size + 
  siac_cqs_input_cta_v2_9_b.reserved_62.size

-- Display: Auction Status Message
siac_cqs_input_cta_v2_9_b.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cqs_input_cta_v2_9_b.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_input_cta_v2_9_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_input_cta_v2_9_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_input_cta_v2_9_b.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_input_cta_v2_9_b.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_input_cta_v2_9_b.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_input_cta_v2_9_b.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Reserved 62: Char[]
  if show.padding then
    index, reserved_62 = siac_cqs_input_cta_v2_9_b.reserved_62.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_input_cta_v2_9_b.reserved_62.size
  end

  return index
end

-- Dissect: Auction Status Message
siac_cqs_input_cta_v2_9_b.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Message: Generated by CQS or a Participant to exercise the line and verify transmission
-- integrity. Transmitted as the only message in a block.

siac_cqs_input_cta_v2_9_b.test_message = {}

-- Size: Test Message
siac_cqs_input_cta_v2_9_b.test_message.size =
  siac_cqs_input_cta_v2_9_b.data.size

-- Display: Test Message
siac_cqs_input_cta_v2_9_b.test_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Message
siac_cqs_input_cta_v2_9_b.test_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Data: Char[]
  index, data = siac_cqs_input_cta_v2_9_b.data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Message
siac_cqs_input_cta_v2_9_b.test_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.test_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.test_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.test_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.test_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: Sent by CQS to a Participant to indicate that the Participant should not
-- transmit any further messages to CQS. Consists of the Message Header only.

siac_cqs_input_cta_v2_9_b.end_of_day_message = {}

-- Display: End Of Day Message
siac_cqs_input_cta_v2_9_b.end_of_day_message.display = function(packet, parent, length)
  return "End Of Day Message"
end


-- Dissect: End Of Day Message
siac_cqs_input_cta_v2_9_b.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.end_of_day_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Line Integrity Message: Consists of the Message Header only. Bidirectional. Used for line
-- keepalive; Block Sequence Number is not incremented for Participant-to-CQS Line Integrity
-- messages.

siac_cqs_input_cta_v2_9_b.line_integrity_message = {}

-- Display: Line Integrity Message
siac_cqs_input_cta_v2_9_b.line_integrity_message.display = function(packet, parent, length)
  return "Line Integrity Message"
end


-- Dissect: Line Integrity Message
siac_cqs_input_cta_v2_9_b.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.line_integrity_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Odd Lot Refresh Request Message: Generated by CQS to a Participant in case of a CQS failure where
-- CQS may inadvertently lose quotes previously reported by the Participant. Provides start and end
-- symbol ranges for affected symbols.

siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message = {}

-- Size: Odd Lot Refresh Request Message
siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.size =
  siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.size + 
  siac_cqs_input_cta_v2_9_b.security_symbol_end_range.size + 
  siac_cqs_input_cta_v2_9_b.reserved_8.size

-- Display: Odd Lot Refresh Request Message
siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Refresh Request Message
siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Begin Range: Char[]
  index, security_symbol_begin_range = siac_cqs_input_cta_v2_9_b.security_symbol_begin_range.dissect(buffer, index, packet, parent)

  -- Security Symbol End Range: Char[]
  index, security_symbol_end_range = siac_cqs_input_cta_v2_9_b.security_symbol_end_range.dissect(buffer, index, packet, parent)

  -- Reserved 8: Char[]
  if show.padding then
    index, reserved_8 = siac_cqs_input_cta_v2_9_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_input_cta_v2_9_b.reserved_8.size
  end

  return index
end

-- Dissect: Odd Lot Refresh Request Message
siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.odd_lot_refresh_request_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Open Message: Transmitted by FINRA to CQS to indicate the Open state of FINRA Market
-- Maker(s). Consists of the Message Header only.

siac_cqs_input_cta_v2_9_b.finra_open_message = {}

-- Display: Finra Open Message
siac_cqs_input_cta_v2_9_b.finra_open_message.display = function(packet, parent, length)
  return "Finra Open Message"
end


-- Dissect: Finra Open Message
siac_cqs_input_cta_v2_9_b.finra_open_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.finra_open_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequence Information And Message Count Response Message: Generated by CQS to a Participant in
-- response to a Sequence Information and Message Count Inquiry message. Transmitted in a separate
-- block.

siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message = {}

-- Size: Sequence Information And Message Count Response Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.size =
  siac_cqs_input_cta_v2_9_b.current_block_sequence_number.size + 
  siac_cqs_input_cta_v2_9_b.last_participant_reference_number.size + 
  siac_cqs_input_cta_v2_9_b.message_count.size

-- Display: Sequence Information And Message Count Response Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Information And Message Count Response Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Block Sequence Number: Integer
  index, current_block_sequence_number = siac_cqs_input_cta_v2_9_b.current_block_sequence_number.dissect(buffer, index, packet, parent)

  -- Last Participant Reference Number: Signed Long
  index, last_participant_reference_number = siac_cqs_input_cta_v2_9_b.last_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message Count: Long
  index, message_count = siac_cqs_input_cta_v2_9_b.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Information And Message Count Response Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.sequence_information_and_message_count_response_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Information And Message Count Inquiry Message: Sent by Participants and the CQS
-- processor to synchronize message sequence numbers. Consists of the Message Header only. Block
-- Sequence Number must be set to Zero.

siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_inquiry_message = {}

-- Display: Sequence Information And Message Count Inquiry Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_inquiry_message.display = function(packet, parent, length)
  return "Sequence Information And Message Count Inquiry Message"
end


-- Dissect: Sequence Information And Message Count Inquiry Message
siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_inquiry_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_inquiry_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Finra Close Message: Transmitted by FINRA to CQS to indicate the Close state of FINRA Market
-- Maker(s). Consists of the Message Header only.

siac_cqs_input_cta_v2_9_b.finra_close_message = {}

-- Display: Finra Close Message
siac_cqs_input_cta_v2_9_b.finra_close_message.display = function(packet, parent, length)
  return "Finra Close Message"
end


-- Dissect: Finra Close Message
siac_cqs_input_cta_v2_9_b.finra_close_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.finra_close_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Day Message: Sent by CQS to a Participant to indicate CQS' readiness to accept data
-- transmission. Consists of the Message Header only.

siac_cqs_input_cta_v2_9_b.start_of_day_message = {}

-- Display: Start Of Day Message
siac_cqs_input_cta_v2_9_b.start_of_day_message.display = function(packet, parent, length)
  return "Start Of Day Message"
end


-- Dissect: Start Of Day Message
siac_cqs_input_cta_v2_9_b.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cqs_input_cta_v2_9_b.start_of_day_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Warning Message: Sent from CQS to a Participant in response to a Block Sequence Number Gap. The
-- block will still be processed by CQS.

siac_cqs_input_cta_v2_9_b.warning_message = {}

-- Size: Warning Message
siac_cqs_input_cta_v2_9_b.warning_message.size =
  siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.size + 
  siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.size

-- Display: Warning Message
siac_cqs_input_cta_v2_9_b.warning_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Warning Message
siac_cqs_input_cta_v2_9_b.warning_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Block Sequence Number: Integer
  index, previous_block_sequence_number = siac_cqs_input_cta_v2_9_b.previous_block_sequence_number.dissect(buffer, index, packet, parent)

  -- Previous Participant Reference Number: Signed Long
  index, previous_participant_reference_number = siac_cqs_input_cta_v2_9_b.previous_participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Warning Message
siac_cqs_input_cta_v2_9_b.warning_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.warning_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.warning_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.warning_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.warning_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Offer Extended Quote Appendage: Partial Reject Odd Lot Extended Quote
-- Appendage for the offer side, applicable when Odd Lot Quote Appendage Type = E

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage = {}

-- Size: Partial Reject Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size

-- Display: Partial Reject Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_extended_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Offer Extended Quote Appendage Index
  if partial_reject_odd_lot_offer_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_extended_quote_appendage_index, partial_reject_odd_lot_offer_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Offer Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Bid Extended Quote Appendage: Partial Reject Odd Lot Extended Quote
-- Appendage for the bid side, applicable when Odd Lot Quote Appendage Type = E

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage = {}

-- Size: Partial Reject Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.size

-- Display: Partial Reject Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_extended_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Bid Extended Quote Appendage Index
  if partial_reject_odd_lot_bid_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_extended_quote_appendage_index, partial_reject_odd_lot_bid_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_input_cta_v2_9_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Bid Extended Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Offer Long Quote Appendage: Partial Reject Odd Lot Long Quote Appendage
-- for the offer side, applicable when Odd Lot Quote Appendage Type = L

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage = {}

-- Size: Partial Reject Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Partial Reject Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_long_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Offer Long Quote Appendage Index
  if partial_reject_odd_lot_offer_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_long_quote_appendage_index, partial_reject_odd_lot_offer_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Offer Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Bid Long Quote Appendage: Partial Reject Odd Lot Long Quote Appendage for
-- the bid side, applicable when Odd Lot Quote Appendage Type = L

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage = {}

-- Size: Partial Reject Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Partial Reject Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_long_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Bid Long Quote Appendage Index
  if partial_reject_odd_lot_bid_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_long_quote_appendage_index, partial_reject_odd_lot_bid_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price: Long
  index, odd_lot_quote_price = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Bid Long Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Offer Short Quote Appendage: Partial Reject Odd Lot Short Quote Appendage
-- for the offer side, applicable when Odd Lot Quote Appendage Type = S

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage = {}

-- Size: Partial Reject Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Partial Reject Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_short_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Offer Short Quote Appendage Index
  if partial_reject_odd_lot_offer_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_short_quote_appendage_index, partial_reject_odd_lot_offer_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price 2: Short
  index, odd_lot_quote_price_2 = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Offer Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_offer_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_offer_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_offer_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Reject Odd Lot Bid Short Quote Appendage: Partial Reject Odd Lot Short Quote Appendage
-- for the bid side, applicable when Odd Lot Quote Appendage Type = S

siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage = {}

-- Size: Partial Reject Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.size =
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.size + 
  siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.size

-- Display: Partial Reject Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Reject Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.fields = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_short_quote_appendage_index)
  local index = offset

  -- Implicit Partial Reject Odd Lot Bid Short Quote Appendage Index
  if partial_reject_odd_lot_bid_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_short_quote_appendage_index, partial_reject_odd_lot_bid_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Price 2: Short
  index, odd_lot_quote_price_2 = siac_cqs_input_cta_v2_9_b.odd_lot_quote_price_2.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_input_cta_v2_9_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Reject Odd Lot Bid Short Quote Appendage
siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.dissect = function(buffer, offset, packet, parent, partial_reject_odd_lot_bid_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_reject_odd_lot_bid_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, partial_reject_odd_lot_bid_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Partial Rejection Message: Used for input quote messages containing multiple odd lot quotes when
-- some quotes were successfully processed before an error caused the remaining quotes to be
-- rejected. Identifies non-processed odd lot quotes via Odd Lot Quote Appendages.

siac_cqs_input_cta_v2_9_b.partial_rejection_message = {}

-- Calculate size of: Partial Rejection Message
siac_cqs_input_cta_v2_9_b.partial_rejection_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.error_code.size

  index = index + siac_cqs_input_cta_v2_9_b.block_sequence_number.size

  index = index + siac_cqs_input_cta_v2_9_b.participant_reference_number.size

  index = index + siac_cqs_input_cta_v2_9_b.message_id.size

  index = index + siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.size

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "S" then
    -- Calculate field size from count
    local partial_reject_odd_lot_bid_short_quote_appendage_count = buffer(offset + index - 2, 1):uint()
    index = index + partial_reject_odd_lot_bid_short_quote_appendage_count * 3

  end

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "S" then
    -- Calculate field size from count
    local partial_reject_odd_lot_offer_short_quote_appendage_count = buffer(offset + 16, 1):uint()
    index = index + partial_reject_odd_lot_offer_short_quote_appendage_count * 3

  end

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "L" then
    -- Calculate field size from count
    local partial_reject_odd_lot_bid_long_quote_appendage_count = buffer(offset + 15, 1):uint()
    index = index + partial_reject_odd_lot_bid_long_quote_appendage_count * 9

  end

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "L" then
    -- Calculate field size from count
    local partial_reject_odd_lot_offer_long_quote_appendage_count = buffer(offset + 16, 1):uint()
    index = index + partial_reject_odd_lot_offer_long_quote_appendage_count * 9

  end

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "E" then
    -- Calculate field size from count
    local partial_reject_odd_lot_bid_extended_quote_appendage_count = buffer(offset + 15, 1):uint()
    index = index + partial_reject_odd_lot_bid_extended_quote_appendage_count * 13

  end

  local odd_lot_quote_appendage_type = buffer(offset + 14, 1):string()

  if odd_lot_quote_appendage_type == "E" then
    -- Calculate field size from count
    local partial_reject_odd_lot_offer_extended_quote_appendage_count = buffer(offset + 16, 1):uint()
    index = index + partial_reject_odd_lot_offer_extended_quote_appendage_count * 13

  end

  return index
end

-- Display: Partial Rejection Message
siac_cqs_input_cta_v2_9_b.partial_rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Rejection Message
siac_cqs_input_cta_v2_9_b.partial_rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Error Code: Byte
  index, error_code = siac_cqs_input_cta_v2_9_b.error_code.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cqs_input_cta_v2_9_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_input_cta_v2_9_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message ID: Byte
  index, message_id = siac_cqs_input_cta_v2_9_b.message_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Appendage Type: Char
  index, odd_lot_quote_appendage_type = siac_cqs_input_cta_v2_9_b.odd_lot_quote_appendage_type.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_input_cta_v2_9_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Partial Reject Odd Lot Bid Short Quote Appendage
  local partial_reject_odd_lot_bid_short_quote_appendage = nil

  local partial_reject_odd_lot_bid_short_quote_appendage_exists = odd_lot_quote_appendage_type == "S"

  if partial_reject_odd_lot_bid_short_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Bid Short Quote Appendage
    for partial_reject_odd_lot_bid_short_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
      index, partial_reject_odd_lot_bid_short_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_short_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_bid_short_quote_appendage_index)
    end
  end

  -- Runtime optional field: Partial Reject Odd Lot Offer Short Quote Appendage
  local partial_reject_odd_lot_offer_short_quote_appendage = nil

  local partial_reject_odd_lot_offer_short_quote_appendage_exists = odd_lot_quote_appendage_type == "S"

  if partial_reject_odd_lot_offer_short_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Offer Short Quote Appendage
    for partial_reject_odd_lot_offer_short_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
      index, partial_reject_odd_lot_offer_short_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_short_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_offer_short_quote_appendage_index)
    end
  end

  -- Runtime optional field: Partial Reject Odd Lot Bid Long Quote Appendage
  local partial_reject_odd_lot_bid_long_quote_appendage = nil

  local partial_reject_odd_lot_bid_long_quote_appendage_exists = odd_lot_quote_appendage_type == "L"

  if partial_reject_odd_lot_bid_long_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Bid Long Quote Appendage
    for partial_reject_odd_lot_bid_long_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
      index, partial_reject_odd_lot_bid_long_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_long_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_bid_long_quote_appendage_index)
    end
  end

  -- Runtime optional field: Partial Reject Odd Lot Offer Long Quote Appendage
  local partial_reject_odd_lot_offer_long_quote_appendage = nil

  local partial_reject_odd_lot_offer_long_quote_appendage_exists = odd_lot_quote_appendage_type == "L"

  if partial_reject_odd_lot_offer_long_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Offer Long Quote Appendage
    for partial_reject_odd_lot_offer_long_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
      index, partial_reject_odd_lot_offer_long_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_long_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_offer_long_quote_appendage_index)
    end
  end

  -- Runtime optional field: Partial Reject Odd Lot Bid Extended Quote Appendage
  local partial_reject_odd_lot_bid_extended_quote_appendage = nil

  local partial_reject_odd_lot_bid_extended_quote_appendage_exists = odd_lot_quote_appendage_type == "E"

  if partial_reject_odd_lot_bid_extended_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Bid Extended Quote Appendage
    for partial_reject_odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
      index, partial_reject_odd_lot_bid_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_bid_extended_quote_appendage_index)
    end
  end

  -- Runtime optional field: Partial Reject Odd Lot Offer Extended Quote Appendage
  local partial_reject_odd_lot_offer_extended_quote_appendage = nil

  local partial_reject_odd_lot_offer_extended_quote_appendage_exists = odd_lot_quote_appendage_type == "E"

  if partial_reject_odd_lot_offer_extended_quote_appendage_exists then

    -- Repeating: Partial Reject Odd Lot Offer Extended Quote Appendage
    for partial_reject_odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
      index, partial_reject_odd_lot_offer_extended_quote_appendage = siac_cqs_input_cta_v2_9_b.partial_reject_odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, partial_reject_odd_lot_offer_extended_quote_appendage_index)
    end
  end

  return index
end

-- Dissect: Partial Rejection Message
siac_cqs_input_cta_v2_9_b.partial_rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.partial_rejection_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.partial_rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.partial_rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.partial_rejection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rejection Message: Used for all errors to notify a Participant that CQS has found an error in the
-- Block Header, Message Header or Message body of a Participant Input message.

siac_cqs_input_cta_v2_9_b.rejection_message = {}

-- Size: Rejection Message
siac_cqs_input_cta_v2_9_b.rejection_message.size =
  siac_cqs_input_cta_v2_9_b.error_code.size + 
  siac_cqs_input_cta_v2_9_b.block_sequence_number.size + 
  siac_cqs_input_cta_v2_9_b.participant_reference_number.size + 
  siac_cqs_input_cta_v2_9_b.message_id.size

-- Display: Rejection Message
siac_cqs_input_cta_v2_9_b.rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejection Message
siac_cqs_input_cta_v2_9_b.rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Error Code: Byte
  index, error_code = siac_cqs_input_cta_v2_9_b.error_code.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cqs_input_cta_v2_9_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_input_cta_v2_9_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message ID: Byte
  index, message_id = siac_cqs_input_cta_v2_9_b.message_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejection Message
siac_cqs_input_cta_v2_9_b.rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.rejection_message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.rejection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Payload: Branch

siac_cqs_input_cta_v2_9_b.message_payload = {}

-- Dissect: Message Payload
siac_cqs_input_cta_v2_9_b.message_payload.dissect = function(buffer, offset, packet, parent, message_header_key)
  -- Dissect Rejection Message
  if message_header_key == 0x4152 then
    return siac_cqs_input_cta_v2_9_b.rejection_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Partial Rejection Message
  if message_header_key == 0x4150 then
    return siac_cqs_input_cta_v2_9_b.partial_rejection_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Warning Message
  if message_header_key == 0x4157 then
    return siac_cqs_input_cta_v2_9_b.warning_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Start Of Day Message
  if message_header_key == 0x4341 then
    return siac_cqs_input_cta_v2_9_b.start_of_day_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Finra Close Message
  if message_header_key == 0x4343 then
    return siac_cqs_input_cta_v2_9_b.finra_close_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Sequence Information And Message Count Inquiry Message
  if message_header_key == 0x4349 then
    return siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_inquiry_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Sequence Information And Message Count Response Message
  if message_header_key == 0x434E then
    return siac_cqs_input_cta_v2_9_b.sequence_information_and_message_count_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Finra Open Message
  if message_header_key == 0x434F then
    return siac_cqs_input_cta_v2_9_b.finra_open_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Odd Lot Refresh Request Message
  if message_header_key == 0x4352 then
    return siac_cqs_input_cta_v2_9_b.odd_lot_refresh_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Line Integrity Message
  if message_header_key == 0x4354 then
    return siac_cqs_input_cta_v2_9_b.line_integrity_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Day Message
  if message_header_key == 0x435A then
    return siac_cqs_input_cta_v2_9_b.end_of_day_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Test Message
  if message_header_key == 0x4335 then
    return siac_cqs_input_cta_v2_9_b.test_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Status Message
  if message_header_key == 0x5141 then
    return siac_cqs_input_cta_v2_9_b.auction_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Short Quote Message
  if message_header_key == 0x5151 then
    return siac_cqs_input_cta_v2_9_b.short_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Long Quote Message
  if message_header_key == 0x514C then
    return siac_cqs_input_cta_v2_9_b.long_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Special Long Quote Message
  if message_header_key == 0x5153 then
    return siac_cqs_input_cta_v2_9_b.special_long_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Round Lot Short Quote Message
  if message_header_key == 0x5150 then
    return siac_cqs_input_cta_v2_9_b.round_lot_short_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Round Lot Long Quote Message
  if message_header_key == 0x514B then
    return siac_cqs_input_cta_v2_9_b.round_lot_long_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Round Lot Finra Adf Quote Message
  if message_header_key == 0x5155 then
    return siac_cqs_input_cta_v2_9_b.round_lot_finra_adf_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Odd Lot Short Quote Message
  if message_header_key == 0x5152 then
    return siac_cqs_input_cta_v2_9_b.odd_lot_short_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Odd Lot Long Quote Message
  if message_header_key == 0x514D then
    return siac_cqs_input_cta_v2_9_b.odd_lot_long_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Odd Lot Finra Adf Quote Message
  if message_header_key == 0x5154 then
    return siac_cqs_input_cta_v2_9_b.odd_lot_finra_adf_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_header_key == 0x5453 then
    return siac_cqs_input_cta_v2_9_b.trading_status_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Timestamp 1: Participant-provided timestamp

siac_cqs_input_cta_v2_9_b.timestamp_1 = {}

-- Size: Timestamp 1
siac_cqs_input_cta_v2_9_b.timestamp_1.size =
  siac_cqs_input_cta_v2_9_b.seconds.size + 
  siac_cqs_input_cta_v2_9_b.nanoseconds.size

-- Display: Timestamp 1
siac_cqs_input_cta_v2_9_b.timestamp_1.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_input_cta_v2_9_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 1
siac_cqs_input_cta_v2_9_b.timestamp_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_input_cta_v2_9_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_input_cta_v2_9_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_1 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_1
end

-- Dissect: Timestamp 1
siac_cqs_input_cta_v2_9_b.timestamp_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_input_cta_v2_9_b.timestamp_1.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_1_utc
    if siac_cqs_input_cta_v2_9_b.timestamp_format == 2 then field = omi_siac_cqs_input_cta_v2_9_b.fields.timestamp_1 end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_input_cta_v2_9_b.timestamp_1.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.timestamp_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Cta participant input message header (26 bytes)

siac_cqs_input_cta_v2_9_b.message_header = {}

-- Size: Message Header
siac_cqs_input_cta_v2_9_b.message_header.size =
  siac_cqs_input_cta_v2_9_b.message_length.size + 
  siac_cqs_input_cta_v2_9_b.message_category.size + 
  siac_cqs_input_cta_v2_9_b.message_type.size + 
  siac_cqs_input_cta_v2_9_b.participant_id.size + 
  siac_cqs_input_cta_v2_9_b.timestamp_1.size + 
  siac_cqs_input_cta_v2_9_b.message_id.size + 
  siac_cqs_input_cta_v2_9_b.reserved.size + 
  siac_cqs_input_cta_v2_9_b.participant_reference_number.size

-- Display: Message Header
siac_cqs_input_cta_v2_9_b.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
siac_cqs_input_cta_v2_9_b.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Short
  index, message_length = siac_cqs_input_cta_v2_9_b.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cqs_input_cta_v2_9_b.message_category.dissect(buffer, index, packet, parent)

  -- Message Type: Char
  index, message_type = siac_cqs_input_cta_v2_9_b.message_type.dissect(buffer, index, packet, parent)

  -- Participant ID: Char
  index, participant_id = siac_cqs_input_cta_v2_9_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_input_cta_v2_9_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message ID: Byte
  index, message_id = siac_cqs_input_cta_v2_9_b.message_id.dissect(buffer, index, packet, parent)

  -- Reserved: Char [4]
  if show.padding then
    index, reserved = siac_cqs_input_cta_v2_9_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_input_cta_v2_9_b.reserved.size
  end

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_input_cta_v2_9_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
siac_cqs_input_cta_v2_9_b.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_header, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Cta participant input message

siac_cqs_input_cta_v2_9_b.message = {}

-- Calculate size of: Message
siac_cqs_input_cta_v2_9_b.message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_input_cta_v2_9_b.message_header.size

  -- Parse runtime size of: Message Payload
  local message_length = buffer(offset + index - 26, 2):uint()
  index = index + message_length - 26

  return index
end

-- Display: Message
siac_cqs_input_cta_v2_9_b.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cqs_input_cta_v2_9_b.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 8 fields
  index, message_header = siac_cqs_input_cta_v2_9_b.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Header Key
  local message_header_key = buffer(index - 24, 2):uint()

  -- Message Payload: Runtime Type with 23 branches
  index = siac_cqs_input_cta_v2_9_b.message_payload.dissect(buffer, index, packet, parent, message_header_key)

  return index
end

-- Dissect: Message
siac_cqs_input_cta_v2_9_b.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.message, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-- ***********************************************************************
-- Block Header: Cta participant input block header

siac_cqs_input_cta_v2_9_b.block_header = {}

-- Size: Block Header
siac_cqs_input_cta_v2_9_b.block_header.size =
  siac_cqs_input_cta_v2_9_b.version.size + 
  siac_cqs_input_cta_v2_9_b.block_size.size + 
  siac_cqs_input_cta_v2_9_b.block_sequence_number.size + 
  siac_cqs_input_cta_v2_9_b.messages_in_block.size + 
  siac_cqs_input_cta_v2_9_b.block_checksum.size

-- Display: Block Header
siac_cqs_input_cta_v2_9_b.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cqs_input_cta_v2_9_b.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: Byte
  index, version = siac_cqs_input_cta_v2_9_b.version.dissect(buffer, index, packet, parent)

  -- Block Size: Short
  index, block_size = siac_cqs_input_cta_v2_9_b.block_size.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cqs_input_cta_v2_9_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: Byte
  index, messages_in_block = siac_cqs_input_cta_v2_9_b.messages_in_block.dissect(buffer, index, packet, parent)

  -- Block Checksum: Short
  index, block_checksum = siac_cqs_input_cta_v2_9_b.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cqs_input_cta_v2_9_b.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b.fields.block_header, buffer(offset, 0))
    local index = siac_cqs_input_cta_v2_9_b.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_input_cta_v2_9_b.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_input_cta_v2_9_b.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Tcp Participant Input Block

siac_cqs_input_cta_v2_9_b.packet = {}

-- Verify required size of Tcp packet
siac_cqs_input_cta_v2_9_b.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cqs_input_cta_v2_9_b.block_separator.size + siac_cqs_input_cta_v2_9_b.block_header.size
end

-- Dissect Packet
siac_cqs_input_cta_v2_9_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Separator: Byte [2]
  index, block_separator = siac_cqs_input_cta_v2_9_b.block_separator.dissect(buffer, index, packet, parent)

  -- Block Header: Struct of 5 fields
  index, block_header = siac_cqs_input_cta_v2_9_b.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 3, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do
    index, message = siac_cqs_input_cta_v2_9_b.message.dissect(buffer, index, packet, parent, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cqs_input_cta_v2_9_b.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cqs_input_cta_v2_9_b.init()
end

-- Dissector for Siac Cqs Input Cta 2.9.b
function omi_siac_cqs_input_cta_v2_9_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cqs_input_cta_v2_9_b.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < 2 + siac_cqs_input_cta_v2_9_b.block_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 3, 2):uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_siac_cqs_input_cta_v2_9_b.experts.block_size_too_small, "Packet of "..size.." bytes ends inside its Block Header")
      return length
    end

    -- The frame is padded to a 2 byte boundary: round up so reassembly spans the pad
    size = size + ((2 - size % 2) % 2)
    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_siac_cqs_input_cta_v2_9_b, buffer(index, size), omi_siac_cqs_input_cta_v2_9_b.description, "("..size.." Bytes)")
    siac_cqs_input_cta_v2_9_b.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
siac_cqs_input_cta_v2_9_b.packet.fingerprint = function(buffer)
  if buffer:len() < 38 then
    return false
  end

  local message_header = buffer(12, 26):bytes():tohex(false, " ")

  -- Rejection Message
  if message_header_key == 0x4152 then
    return true
  end

  -- Partial Rejection Message
  if message_header_key == 0x4150 then
    return true
  end

  -- Warning Message
  if message_header_key == 0x4157 then
    return true
  end

  -- Start Of Day Message
  if message_header_key == 0x4341 then
    return true
  end

  -- Finra Close Message
  if message_header_key == 0x4343 then
    return true
  end

  -- Sequence Information And Message Count Inquiry Message
  if message_header_key == 0x4349 then
    return true
  end

  -- Sequence Information And Message Count Response Message
  if message_header_key == 0x434E then
    return true
  end

  -- Finra Open Message
  if message_header_key == 0x434F then
    return true
  end

  -- Odd Lot Refresh Request Message
  if message_header_key == 0x4352 then
    return true
  end

  -- Line Integrity Message
  if message_header_key == 0x4354 then
    return true
  end

  -- End Of Day Message
  if message_header_key == 0x435A then
    return true
  end

  -- Test Message
  if message_header_key == 0x4335 then
    return true
  end

  -- Auction Status Message
  if message_header_key == 0x5141 then
    return true
  end

  -- Short Quote Message
  if message_header_key == 0x5151 then
    return true
  end

  -- Long Quote Message
  if message_header_key == 0x514C then
    return true
  end

  -- Special Long Quote Message
  if message_header_key == 0x5153 then
    return true
  end

  -- Round Lot Short Quote Message
  if message_header_key == 0x5150 then
    return true
  end

  -- Round Lot Long Quote Message
  if message_header_key == 0x514B then
    return true
  end

  -- Round Lot Finra Adf Quote Message
  if message_header_key == 0x5155 then
    return true
  end

  -- Odd Lot Short Quote Message
  if message_header_key == 0x5152 then
    return true
  end

  -- Odd Lot Long Quote Message
  if message_header_key == 0x514D then
    return true
  end

  -- Odd Lot Finra Adf Quote Message
  if message_header_key == 0x5154 then
    return true
  end

  -- Trading Status Message
  if message_header_key == 0x5453 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cqs Input Cta 2.9.b (Tcp)
local function omi_siac_cqs_input_cta_v2_9_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cqs_input_cta_v2_9_b.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not siac_cqs_input_cta_v2_9_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cqs_input_cta_v2_9_b
  omi_siac_cqs_input_cta_v2_9_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cqs Input Cta 2.9.b
omi_siac_cqs_input_cta_v2_9_b:register_heuristic("tcp", omi_siac_cqs_input_cta_v2_9_b_tcp_heuristic)

-- Register Siac Cqs Input Cta 2.9.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_siac_cqs_input_cta_v2_9_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 2.9.b
--   Date: Thursday, January 29, 2026
--   Specification: CQS_Pillar_Input_Specification.pdf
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
