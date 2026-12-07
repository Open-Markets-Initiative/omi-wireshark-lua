-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Opra Input Obi 5.1.b Protocol
local omi_siac_opra_input_obi_v5_1_b = Proto("Omi.Siac.Opra.Input.Obi.v5.1.b", "Siac Opra Input Obi 5.1.b")

-- Protocol table
local siac_opra_input_obi_v5_1_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Opra Input Obi 5.1.b Fields
omi_siac_opra_input_obi_v5_1_b.fields.administrative_category = ProtoField.new("Administrative Category", "siac.opra.input.obi.v5.1.b.administrativecategory", ftypes.STRING, nil, nil, nil, "Administrative Unformatted Message Carrying Free Form Printable Ascii Text Up To 200 Characters")
omi_siac_opra_input_obi_v5_1_b.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.opra.input.obi.v5.1.b.administrativemessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.bid_index_value = ProtoField.new("Bid Index Value", "siac.opra.input.obi.v5.1.b.bidindexvalue", ftypes.INT32, nil, nil, nil, "Index value using current bid values of component securities.")
omi_siac_opra_input_obi_v5_1_b.fields.bid_price = ProtoField.new("Bid Price", "siac.opra.input.obi.v5.1.b.bidprice", ftypes.INT32, nil, nil, nil, "Represents the price at which a buyer is willing to buy an option.")
omi_siac_opra_input_obi_v5_1_b.fields.bid_price_short = ProtoField.new("Bid Price Short", "siac.opra.input.obi.v5.1.b.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Bid Price with implied Premium Denominator Code B. Short quote variant.")
omi_siac_opra_input_obi_v5_1_b.fields.bid_size = ProtoField.new("Bid Size", "siac.opra.input.obi.v5.1.b.bidsize", ftypes.UINT32, nil, nil, nil, "Number of contracts at the Bid Price.")
omi_siac_opra_input_obi_v5_1_b.fields.bid_size_short = ProtoField.new("Bid Size Short", "siac.opra.input.obi.v5.1.b.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Number of contracts at the Bid Price. Short quote variant.")
omi_siac_opra_input_obi_v5_1_b.fields.block_checksum = ProtoField.new("Block Checksum", "siac.opra.input.obi.v5.1.b.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field")
omi_siac_opra_input_obi_v5_1_b.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.opra.input.obi.v5.1.b.blockpadbyte", ftypes.UINT8)
omi_siac_opra_input_obi_v5_1_b.fields.block_separator = ProtoField.new("Block Separator", "siac.opra.input.obi.v5.1.b.blockseparator", ftypes.UINT16, nil, nil, nil, "Two byte sequence (Hex 0xA5 0x5A) preceding every block")
omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.opra.input.obi.v5.1.b.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Last Block Sequence Number received on the input line.")
omi_siac_opra_input_obi_v5_1_b.fields.block_size = ProtoField.new("Block Size", "siac.opra.input.obi.v5.1.b.blocksize", ftypes.UINT16, nil, nil, nil, "Size In Bytes Of Entire Transmission Block")
omi_siac_opra_input_obi_v5_1_b.fields.block_timestamp_utc = ProtoField.new("Block Timestamp", "siac.opra.input.obi.v5.1.b.blocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Opra block timestamp")
omi_siac_opra_input_obi_v5_1_b.fields.block_timestamp = ProtoField.new("Block Timestamp", "siac.opra.input.obi.v5.1.b.blocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Opra block timestamp")
omi_siac_opra_input_obi_v5_1_b.fields.control_category = ProtoField.new("Control Category", "siac.opra.input.obi.v5.1.b.controlcategory", ftypes.STRING, nil, nil, nil, "Control Message Performs Specified Control Functions Consists Of Standard Message Header Only")
omi_siac_opra_input_obi_v5_1_b.fields.control_message_type = ProtoField.new("Control Message Type", "siac.opra.input.obi.v5.1.b.controlmessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_category = ProtoField.new("Equity And Index End Of Day Summary Category", "siac.opra.input.obi.v5.1.b.equityandindexendofdaysummarycategory", ftypes.STRING, nil, nil, nil, "Equity And Index End Of Day Summary Message Providing Per Symbol Open High Low Last Net Change And Underlying Information")
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_message_type = ProtoField.new("Equity And Index End Of Day Summary Message Type", "siac.opra.input.obi.v5.1.b.equityandindexendofdaysummarymessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_category = ProtoField.new("Equity And Index Last Sale Category", "siac.opra.input.obi.v5.1.b.equityandindexlastsalecategory", ftypes.STRING, nil, nil, nil, "Equity And Index Last Sale Message Used To Report Equity And Index Options Last Sale Information")
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_message_type = ProtoField.new("Equity And Index Last Sale Message Type", "siac.opra.input.obi.v5.1.b.equityandindexlastsalemessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.expiration_block = ProtoField.new("Expiration Block", "siac.opra.input.obi.v5.1.b.expirationblock", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.expiration_day = ProtoField.new("Expiration Day", "siac.opra.input.obi.v5.1.b.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the month the series expires. Hex 0x01 to 0x1F.")
omi_siac_opra_input_obi_v5_1_b.fields.expiration_month = ProtoField.new("Expiration Month", "siac.opra.input.obi.v5.1.b.expirationmonth", ftypes.STRING, nil, nil, nil, "Expiration Month identifying Call or Put.")
omi_siac_opra_input_obi_v5_1_b.fields.expiration_year = ProtoField.new("Expiration Year", "siac.opra.input.obi.v5.1.b.expirationyear", ftypes.UINT8, nil, nil, nil, "Year starting with year 2000. Hex 0x00 to 0x63.")
omi_siac_opra_input_obi_v5_1_b.fields.high_price = ProtoField.new("High Price", "siac.opra.input.obi.v5.1.b.highprice", ftypes.INT32, nil, nil, nil, "Highest price paid during the day.")
omi_siac_opra_input_obi_v5_1_b.fields.index_value = ProtoField.new("Index Value", "siac.opra.input.obi.v5.1.b.indexvalue", ftypes.INT32, nil, nil, nil, "Last Sale Index Value.")
omi_siac_opra_input_obi_v5_1_b.fields.index_value_denominator_code = ProtoField.new("Index Value Denominator Code", "siac.opra.input.obi.v5.1.b.indexvaluedenominatorcode", ftypes.STRING, nil, nil, nil, "Indicates the position of the floating decimal point within the Index Value field.")
omi_siac_opra_input_obi_v5_1_b.fields.last_price = ProtoField.new("Last Price", "siac.opra.input.obi.v5.1.b.lastprice", ftypes.INT32, nil, nil, nil, "Last price paid during the day.")
omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_category = ProtoField.new("Long Equity And Index Quote Category", "siac.opra.input.obi.v5.1.b.longequityandindexquotecategory", ftypes.STRING, nil, nil, nil, "Long Equity And Index Quote Message Containing A Full Quote Using Four Byte Integers For Prices And Sizes")
omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_message_type = ProtoField.new("Long Equity And Index Quote Message Type", "siac.opra.input.obi.v5.1.b.longequityandindexquotemessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.low_price = ProtoField.new("Low Price", "siac.opra.input.obi.v5.1.b.lowprice", ftypes.INT32, nil, nil, nil, "Lowest price paid during the day.")
omi_siac_opra_input_obi_v5_1_b.fields.message_category = ProtoField.new("Message Category", "siac.opra.input.obi.v5.1.b.messagecategory", ftypes.STRING, nil, nil, nil, "Identifies the message category, drives first level dispatch")
omi_siac_opra_input_obi_v5_1_b.fields.message_count = ProtoField.new("Message Count", "siac.opra.input.obi.v5.1.b.messagecount", ftypes.UINT64, nil, nil, nil, "Count of messages received on the line since startup.")
omi_siac_opra_input_obi_v5_1_b.fields.message_data = ProtoField.new("Message Data", "siac.opra.input.obi.v5.1.b.messagedata", ftypes.STRING, nil, nil, nil, "Variable length printable Ascii text up to 200 characters.")
omi_siac_opra_input_obi_v5_1_b.fields.message_data_length = ProtoField.new("Message Data Length", "siac.opra.input.obi.v5.1.b.messagedatalength", ftypes.UINT16, nil, nil, nil, "Length of the Message Data field, can be zero.")
omi_siac_opra_input_obi_v5_1_b.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.opra.input.obi.v5.1.b.messagesinblock", ftypes.UINT8, nil, nil, nil, "The Number Of Messages Contained In The Block Data")
omi_siac_opra_input_obi_v5_1_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.opra.input.obi.v5.1.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "The Nanosecond Portion Of The Time")
omi_siac_opra_input_obi_v5_1_b.fields.net_change = ProtoField.new("Net Change", "siac.opra.input.obi.v5.1.b.netchange", ftypes.INT32, nil, nil, nil, "Change from previous day close.")
omi_siac_opra_input_obi_v5_1_b.fields.offer_index_value = ProtoField.new("Offer Index Value", "siac.opra.input.obi.v5.1.b.offerindexvalue", ftypes.INT32, nil, nil, nil, "Index value using current offer values of component securities.")
omi_siac_opra_input_obi_v5_1_b.fields.offer_price = ProtoField.new("Offer Price", "siac.opra.input.obi.v5.1.b.offerprice", ftypes.INT32, nil, nil, nil, "Represents the price at which a seller is offering to sell an option.")
omi_siac_opra_input_obi_v5_1_b.fields.offer_price_short = ProtoField.new("Offer Price Short", "siac.opra.input.obi.v5.1.b.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Offer Price with implied Premium Denominator Code B. Short quote variant.")
omi_siac_opra_input_obi_v5_1_b.fields.offer_size = ProtoField.new("Offer Size", "siac.opra.input.obi.v5.1.b.offersize", ftypes.UINT32, nil, nil, nil, "Number of contracts at the Offer Price.")
omi_siac_opra_input_obi_v5_1_b.fields.offer_size_short = ProtoField.new("Offer Size Short", "siac.opra.input.obi.v5.1.b.offersizeshort", ftypes.UINT16, nil, nil, nil, "Number of contracts at the Offer Price. Short quote variant.")
omi_siac_opra_input_obi_v5_1_b.fields.open_interest_volume = ProtoField.new("Open Interest Volume", "siac.opra.input.obi.v5.1.b.openinterestvolume", ftypes.UINT32, nil, nil, nil, "Total open option contracts.")
omi_siac_opra_input_obi_v5_1_b.fields.open_price = ProtoField.new("Open Price", "siac.opra.input.obi.v5.1.b.openprice", ftypes.INT32, nil, nil, nil, "Opening price for the day.")
omi_siac_opra_input_obi_v5_1_b.fields.participant_id = ProtoField.new("Participant Id", "siac.opra.input.obi.v5.1.b.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that initiated the message")
omi_siac_opra_input_obi_v5_1_b.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.opra.input.obi.v5.1.b.participantreferencenumber", ftypes.UINT32, nil, nil, nil, "Optional reference number for use by the Participant. Does not need to be unique on a per security basis.")
omi_siac_opra_input_obi_v5_1_b.fields.premium_price = ProtoField.new("Premium Price", "siac.opra.input.obi.v5.1.b.premiumprice", ftypes.INT32, nil, nil, nil, "Premium Price of the option.")
omi_siac_opra_input_obi_v5_1_b.fields.premium_price_denominator_code = ProtoField.new("Premium Price Denominator Code", "siac.opra.input.obi.v5.1.b.premiumpricedenominatorcode", ftypes.STRING, nil, nil, nil, "Indicates the position of the floating decimal point within the Premium Price field.")
omi_siac_opra_input_obi_v5_1_b.fields.reserved = ProtoField.new("Reserved", "siac.opra.input.obi.v5.1.b.reserved", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_siac_opra_input_obi_v5_1_b.fields.reserved_1 = ProtoField.new("Reserved 1", "siac.opra.input.obi.v5.1.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.reserved_3 = ProtoField.new("Reserved 3", "siac.opra.input.obi.v5.1.b.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.reserved_4 = ProtoField.new("Reserved 4", "siac.opra.input.obi.v5.1.b.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.reserved_8 = ProtoField.new("Reserved 8", "siac.opra.input.obi.v5.1.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.second_reserved = ProtoField.new("Second Reserved", "siac.opra.input.obi.v5.1.b.secondreserved", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_siac_opra_input_obi_v5_1_b.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "siac.opra.input.obi.v5.1.b.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.seconds_utc = ProtoField.new("Seconds", "siac.opra.input.obi.v5.1.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number Of Seconds From Epoch 1/1/1970 00:00:00 UTC")
omi_siac_opra_input_obi_v5_1_b.fields.seconds = ProtoField.new("Seconds", "siac.opra.input.obi.v5.1.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number Of Seconds From Epoch 1/1/1970 00:00:00 UTC")
omi_siac_opra_input_obi_v5_1_b.fields.security_symbol = ProtoField.new("Security Symbol", "siac.opra.input.obi.v5.1.b.securitysymbol", ftypes.STRING, nil, nil, nil, "The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled.")
omi_siac_opra_input_obi_v5_1_b.fields.security_symbol_short = ProtoField.new("Security Symbol Short", "siac.opra.input.obi.v5.1.b.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Security Symbol restricted to four characters for short quote messages (category 'q'). Left justified, space filled.")
omi_siac_opra_input_obi_v5_1_b.fields.sequence_number_status_category = ProtoField.new("Sequence Number Status Category", "siac.opra.input.obi.v5.1.b.sequencenumberstatuscategory", ftypes.STRING, nil, nil, nil, "Sequence Number Status Messages Synchronize Block Sequence Numbers And Retrieve Message Counts")
omi_siac_opra_input_obi_v5_1_b.fields.sequence_number_status_message_type = ProtoField.new("Sequence Number Status Message Type", "siac.opra.input.obi.v5.1.b.sequencenumberstatusmessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.session_indicator = ProtoField.new("Session Indicator", "siac.opra.input.obi.v5.1.b.sessionindicator", ftypes.UINT8, nil, nil, nil, "Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours).")
omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_category = ProtoField.new("Short Equity And Index Quote Category", "siac.opra.input.obi.v5.1.b.shortequityandindexquotecategory", ftypes.STRING, nil, nil, nil, "Short Equity And Index Quote Message Containing A Short Quote Using Two Byte Unsigned Integers For Prices And Sizes")
omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_message_type = ProtoField.new("Short Equity And Index Quote Message Type", "siac.opra.input.obi.v5.1.b.shortequityandindexquotemessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.strike_price = ProtoField.new("Strike Price", "siac.opra.input.obi.v5.1.b.strikeprice", ftypes.INT32, nil, nil, nil, "The Strike Price of the option series.")
omi_siac_opra_input_obi_v5_1_b.fields.strike_price_denominator_code = ProtoField.new("Strike Price Denominator Code", "siac.opra.input.obi.v5.1.b.strikepricedenominatorcode", ftypes.STRING, nil, nil, nil, "Indicates the position of the floating decimal point within the Strike Price field.")
omi_siac_opra_input_obi_v5_1_b.fields.strike_price_short = ProtoField.new("Strike Price Short", "siac.opra.input.obi.v5.1.b.strikepriceshort", ftypes.DOUBLE, nil, nil, nil, "The Strike Price of the option series with implied Denominator Code A. Short quote variant.")
omi_siac_opra_input_obi_v5_1_b.fields.third_reserved = ProtoField.new("Third Reserved", "siac.opra.input.obi.v5.1.b.thirdreserved", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_siac_opra_input_obi_v5_1_b.fields.trade_identifier = ProtoField.new("Trade Identifier", "siac.opra.input.obi.v5.1.b.tradeidentifier", ftypes.UINT32, nil, nil, nil, "Reserved for future use. Filled with Hex 0x00.")
omi_siac_opra_input_obi_v5_1_b.fields.trading_session_identifier = ProtoField.new("Trading Session Identifier", "siac.opra.input.obi.v5.1.b.tradingsessionidentifier", ftypes.UINT8, nil, nil, nil, "Field is used to indicate the applicable trading session for a trade.")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_price = ProtoField.new("Underlying Price", "siac.opra.input.obi.v5.1.b.underlyingprice", ftypes.INT64, nil, nil, nil, "Price of the underlying security.")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_price_denominator_code = ProtoField.new("Underlying Price Denominator Code", "siac.opra.input.obi.v5.1.b.underlyingpricedenominatorcode", ftypes.STRING, nil, nil, nil, "Indicates the position of the floating decimal point within the Underlying Price field.")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_message_category = ProtoField.new("Underlying Value Message Category", "siac.opra.input.obi.v5.1.b.underlyingvaluemessagecategory", ftypes.STRING, nil, nil, nil, "Underlying Value Message Containing Index Values For The Underlying Security")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_message_message_type = ProtoField.new("Underlying Value Message Message Type", "siac.opra.input.obi.v5.1.b.underlyingvaluemessagemessagetype", ftypes.STRING)
omi_siac_opra_input_obi_v5_1_b.fields.version = ProtoField.new("Version", "siac.opra.input.obi.v5.1.b.version", ftypes.UINT8, nil, nil, nil, "Indicates The Opra Binary Protocol Version")
omi_siac_opra_input_obi_v5_1_b.fields.volume = ProtoField.new("Volume", "siac.opra.input.obi.v5.1.b.volume", ftypes.UINT32, nil, nil, nil, "Number of contracts traded.")

-- Siac Opra Input Obi 5.1.b Framing
omi_siac_opra_input_obi_v5_1_b.fields.block_header = ProtoField.new("Block Header", "siac.opra.input.obi.v5.1.b.blockheader", ftypes.STRING, nil, nil, nil, "Opra Tcp block header")
omi_siac_opra_input_obi_v5_1_b.fields.message = ProtoField.new("Message", "siac.opra.input.obi.v5.1.b.message", ftypes.STRING, nil, nil, nil, "Opra Obi Block Data containing messages")
omi_siac_opra_input_obi_v5_1_b.fields.message_header = ProtoField.new("Message Header", "siac.opra.input.obi.v5.1.b.messageheader", ftypes.STRING, nil, nil, nil, "Opra Message Header first level dispatch")
omi_siac_opra_input_obi_v5_1_b.fields.packet = ProtoField.new("Packet", "siac.opra.input.obi.v5.1.b.packet", ftypes.STRING, nil, nil, nil, "Opra Tcp Block")

-- Siac Opra Input 5.1.b Application Messages
omi_siac_opra_input_obi_v5_1_b.fields.administrative_message = ProtoField.new("Administrative Message", "siac.opra.input.obi.v5.1.b.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative unformatted message carrying free form printable Ascii text up to 200 characters")
omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number_status_inquiry_request_message = ProtoField.new("Block Sequence Number Status Inquiry Request Message", "siac.opra.input.obi.v5.1.b.blocksequencenumberstatusinquiryrequestmessage", ftypes.STRING, nil, nil, nil, "Block Sequence Number Status Inquiry Request sent by the Participant to request the last Block Sequence Number received on that line")
omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number_status_response_message = ProtoField.new("Block Sequence Number Status Response Message", "siac.opra.input.obi.v5.1.b.blocksequencenumberstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Block Sequence Number Status Response sent to the Participant by Opra in response to a Type L message contains the last Block Sequence Number received on that input line")
omi_siac_opra_input_obi_v5_1_b.fields.control_message = ProtoField.new("Control Message", "siac.opra.input.obi.v5.1.b.controlmessage", ftypes.STRING, nil, nil, nil, "Control message performs specified control functions consists of standard Message Header only")
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_message = ProtoField.new("Equity And Index End Of Day Summary Message", "siac.opra.input.obi.v5.1.b.equityandindexendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Equity and Index End of Day Summary message providing per symbol open high low last net change and underlying information")
omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_message = ProtoField.new("Equity And Index Last Sale Message", "siac.opra.input.obi.v5.1.b.equityandindexlastsalemessage", ftypes.STRING, nil, nil, nil, "Equity and Index Last Sale message used to report equity and index options last sale information")
omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_message = ProtoField.new("Long Equity And Index Quote Message", "siac.opra.input.obi.v5.1.b.longequityandindexquotemessage", ftypes.STRING, nil, nil, nil, "Long Equity and Index Quote message containing a full quote using four byte integers for prices and sizes")
omi_siac_opra_input_obi_v5_1_b.fields.message_count_status_inquiry_request_message = ProtoField.new("Message Count Status Inquiry Request Message", "siac.opra.input.obi.v5.1.b.messagecountstatusinquiryrequestmessage", ftypes.STRING, nil, nil, nil, "Message Count Status Inquiry Request sent by the Participant to request the message count on that line")
omi_siac_opra_input_obi_v5_1_b.fields.message_count_status_response_message = ProtoField.new("Message Count Status Response Message", "siac.opra.input.obi.v5.1.b.messagecountstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Message Count Status Response sent from Opra to the Participant containing the count of messages received on an individual line since startup")
omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_message = ProtoField.new("Short Equity And Index Quote Message", "siac.opra.input.obi.v5.1.b.shortequityandindexquotemessage", ftypes.STRING, nil, nil, nil, "Short Equity and Index Quote message containing a short quote using two byte unsigned integers for prices and sizes")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_bid_and_offer_message = ProtoField.new("Underlying Value Bid And Offer Message", "siac.opra.input.obi.v5.1.b.underlyingvaluebidandoffermessage", ftypes.STRING, nil, nil, nil, "Underlying Value Bid and Offer message containing the Last Sale Bid Offer Index Value")
omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_last_sale_message = ProtoField.new("Underlying Value Last Sale Message", "siac.opra.input.obi.v5.1.b.underlyingvaluelastsalemessage", ftypes.STRING, nil, nil, nil, "Underlying Value Last Sale message containing the Last Sale Index Value")

-- Siac Opra Input Obi 5.1.b Generated Fields
omi_siac_opra_input_obi_v5_1_b.fields.message_index = ProtoField.new("Message Index", "siac.opra.input.obi.v5.1.b.messageindex", ftypes.UINT16)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_bid_index_value = ProtoField.new("Scaled Bid Index Value", "siac.opra.input.obi.v5.1.b.scaledbidindexvalue", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_bid_price = ProtoField.new("Scaled Bid Price", "siac.opra.input.obi.v5.1.b.scaledbidprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_high_price = ProtoField.new("Scaled High Price", "siac.opra.input.obi.v5.1.b.scaledhighprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_index_value = ProtoField.new("Scaled Index Value", "siac.opra.input.obi.v5.1.b.scaledindexvalue", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_last_price = ProtoField.new("Scaled Last Price", "siac.opra.input.obi.v5.1.b.scaledlastprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_low_price = ProtoField.new("Scaled Low Price", "siac.opra.input.obi.v5.1.b.scaledlowprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_net_change = ProtoField.new("Scaled Net Change", "siac.opra.input.obi.v5.1.b.scalednetchange", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_offer_index_value = ProtoField.new("Scaled Offer Index Value", "siac.opra.input.obi.v5.1.b.scaledofferindexvalue", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_offer_price = ProtoField.new("Scaled Offer Price", "siac.opra.input.obi.v5.1.b.scaledofferprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_open_price = ProtoField.new("Scaled Open Price", "siac.opra.input.obi.v5.1.b.scaledopenprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_premium_price = ProtoField.new("Scaled Premium Price", "siac.opra.input.obi.v5.1.b.scaledpremiumprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "siac.opra.input.obi.v5.1.b.scaledstrikeprice", ftypes.DOUBLE)
omi_siac_opra_input_obi_v5_1_b.fields.scaled_underlying_price = ProtoField.new("Scaled Underlying Price", "siac.opra.input.obi.v5.1.b.scaledunderlyingprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_opra_input_obi_v5_1_b.experts.block_size_too_small = ProtoExpert.new("siac.opra.input.obi.v5.1.b.blocksizetoosmall", "Block Size too small to reach the end of its Block Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_opra_input_obi_v5_1_b.experts.block_checksum_incorrect = ProtoExpert.new("siac.opra.input.obi.v5.1.b.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Opra Input Obi 5.1.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_opra_input_obi_v5_1_b.timestamp_format = 3

-- Scaled Strike Price format (true = decimal-scaled, false = raw mantissa)
siac_opra_input_obi_v5_1_b.format_decimals = true

-- Checksums are verified only where the reader asks
siac_opra_input_obi_v5_1_b.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Opra Input Obi 5.1.b Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Siac Opra Input Obi 5.1.b Show Options
omi_siac_opra_input_obi_v5_1_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_opra_input_obi_v5_1_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_opra_input_obi_v5_1_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_opra_input_obi_v5_1_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_opra_input_obi_v5_1_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_siac_opra_input_obi_v5_1_b.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_siac_opra_input_obi_v5_1_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_opra_input_obi_v5_1_b.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_opra_input_obi_v5_1_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_opra_input_obi_v5_1_b.prefs.show_application_messages then
    show.application_messages = omi_siac_opra_input_obi_v5_1_b.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_opra_input_obi_v5_1_b.prefs.show_headers then
    show.headers = omi_siac_opra_input_obi_v5_1_b.prefs.show_headers
  end
  if show.padding ~= omi_siac_opra_input_obi_v5_1_b.prefs.show_padding then
    show.padding = omi_siac_opra_input_obi_v5_1_b.prefs.show_padding
  end
  if show.structs ~= omi_siac_opra_input_obi_v5_1_b.prefs.show_structs then
    show.structs = omi_siac_opra_input_obi_v5_1_b.prefs.show_structs
  end
  if show.indexes ~= omi_siac_opra_input_obi_v5_1_b.prefs.show_indexes then
    show.indexes = omi_siac_opra_input_obi_v5_1_b.prefs.show_indexes
  end
  if siac_opra_input_obi_v5_1_b.format_decimals ~= omi_siac_opra_input_obi_v5_1_b.prefs.format_decimals then
    siac_opra_input_obi_v5_1_b.format_decimals = omi_siac_opra_input_obi_v5_1_b.prefs.format_decimals
  end
  if siac_opra_input_obi_v5_1_b.timestamp_format ~= omi_siac_opra_input_obi_v5_1_b.prefs.timestamp_format then
    siac_opra_input_obi_v5_1_b.timestamp_format = omi_siac_opra_input_obi_v5_1_b.prefs.timestamp_format
  end
  if siac_opra_input_obi_v5_1_b.verify_checksums ~= omi_siac_opra_input_obi_v5_1_b.prefs.verify_checksums then
    siac_opra_input_obi_v5_1_b.verify_checksums = omi_siac_opra_input_obi_v5_1_b.prefs.verify_checksums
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
-- Siac Opra Input Obi 5.1.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type

siac_opra_input_obi_v5_1_b.administrative_message_type = {}

-- Size: Administrative Message Type
siac_opra_input_obi_v5_1_b.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_opra_input_obi_v5_1_b.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_opra_input_obi_v5_1_b.administrative_message_type.display = function(value)
  if value == " " then
    return "Administrative Message Type: Administrative (<whitespace>)"
  end

  return "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_opra_input_obi_v5_1_b.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.administrative_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Index Value: Index value using current bid values of component securities.

siac_opra_input_obi_v5_1_b.bid_index_value = {}

-- Size: Bid Index Value
siac_opra_input_obi_v5_1_b.bid_index_value.size = 4

-- Parse: Bid Index Value
siac_opra_input_obi_v5_1_b.bid_index_value.parse = TvbRange.int

-- Display: Bid Index Value
siac_opra_input_obi_v5_1_b.bid_index_value.display = function(value)
  return "Bid Index Value: "..value
end

-- Dissect: Bid Index Value
siac_opra_input_obi_v5_1_b.bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.bid_index_value.parse(range)
  local display = siac_opra_input_obi_v5_1_b.bid_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.bid_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Represents the price at which a buyer is willing to buy an option.

siac_opra_input_obi_v5_1_b.bid_price = {}

-- Size: Bid Price
siac_opra_input_obi_v5_1_b.bid_price.size = 4

-- Parse: Bid Price
siac_opra_input_obi_v5_1_b.bid_price.parse = TvbRange.int

-- Display: Bid Price
siac_opra_input_obi_v5_1_b.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
siac_opra_input_obi_v5_1_b.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.bid_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Bid Price with implied Premium Denominator Code B. Short quote variant.

siac_opra_input_obi_v5_1_b.bid_price_short = {}

-- Size: Bid Price Short
siac_opra_input_obi_v5_1_b.bid_price_short.size = 2

-- Parse: Bid Price Short
siac_opra_input_obi_v5_1_b.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
siac_opra_input_obi_v5_1_b.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
siac_opra_input_obi_v5_1_b.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
siac_opra_input_obi_v5_1_b.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_input_obi_v5_1_b.bid_price_short.parse(range)
  local value = siac_opra_input_obi_v5_1_b.bid_price_short.translate(raw)
  local display = siac_opra_input_obi_v5_1_b.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Number of contracts at the Bid Price.

siac_opra_input_obi_v5_1_b.bid_size = {}

-- Size: Bid Size
siac_opra_input_obi_v5_1_b.bid_size.size = 4

-- Parse: Bid Size
siac_opra_input_obi_v5_1_b.bid_size.parse = TvbRange.uint

-- Display: Bid Size
siac_opra_input_obi_v5_1_b.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
siac_opra_input_obi_v5_1_b.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_size.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.bid_size.parse(range)
  local display = siac_opra_input_obi_v5_1_b.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Number of contracts at the Bid Price. Short quote variant.

siac_opra_input_obi_v5_1_b.bid_size_short = {}

-- Size: Bid Size Short
siac_opra_input_obi_v5_1_b.bid_size_short.size = 2

-- Parse: Bid Size Short
siac_opra_input_obi_v5_1_b.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
siac_opra_input_obi_v5_1_b.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
siac_opra_input_obi_v5_1_b.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.bid_size_short.parse(range)
  local display = siac_opra_input_obi_v5_1_b.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block
-- Checksum Field

siac_opra_input_obi_v5_1_b.block_checksum = {}

-- Size: Block Checksum
siac_opra_input_obi_v5_1_b.block_checksum.size = 2

-- Parse: Block Checksum
siac_opra_input_obi_v5_1_b.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_opra_input_obi_v5_1_b.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_opra_input_obi_v5_1_b.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.block_checksum.parse(range)
  local display = siac_opra_input_obi_v5_1_b.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_opra_input_obi_v5_1_b.verify_checksums then
    local start = offset - 19
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_opra_input_obi_v5_1_b.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_opra_input_obi_v5_1_b.block_pad_byte = {}

-- Size: Block Pad Byte
siac_opra_input_obi_v5_1_b.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_opra_input_obi_v5_1_b.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_opra_input_obi_v5_1_b.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_opra_input_obi_v5_1_b.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.block_pad_byte.parse(range)
  local display = siac_opra_input_obi_v5_1_b.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Separator: Two byte sequence (Hex 0xA5 0x5A) preceding every block

siac_opra_input_obi_v5_1_b.block_separator = {}

-- Size: Block Separator
siac_opra_input_obi_v5_1_b.block_separator.size = 2

-- Parse: Block Separator
siac_opra_input_obi_v5_1_b.block_separator.parse = TvbRange.uint

-- Display: Block Separator
siac_opra_input_obi_v5_1_b.block_separator.display = function(value)
  return "Block Separator: "..value
end

-- Dissect: Block Separator
siac_opra_input_obi_v5_1_b.block_separator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.block_separator.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.block_separator.parse(range)
  local display = siac_opra_input_obi_v5_1_b.block_separator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_separator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Last Block Sequence Number received on the input line.

siac_opra_input_obi_v5_1_b.block_sequence_number = {}

-- Size: Block Sequence Number
siac_opra_input_obi_v5_1_b.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_opra_input_obi_v5_1_b.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_opra_input_obi_v5_1_b.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_opra_input_obi_v5_1_b.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.block_sequence_number.parse(range)
  local display = siac_opra_input_obi_v5_1_b.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size In Bytes Of Entire Transmission Block

siac_opra_input_obi_v5_1_b.block_size = {}

-- Size: Block Size
siac_opra_input_obi_v5_1_b.block_size.size = 2

-- Parse: Block Size
siac_opra_input_obi_v5_1_b.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_opra_input_obi_v5_1_b.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_opra_input_obi_v5_1_b.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.block_size.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.block_size.parse(range)
  local display = siac_opra_input_obi_v5_1_b.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

siac_opra_input_obi_v5_1_b.control_message_type = {}

-- Size: Control Message Type
siac_opra_input_obi_v5_1_b.control_message_type.size = 1

-- Parse: Control Message Type
siac_opra_input_obi_v5_1_b.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_opra_input_obi_v5_1_b.control_message_type.labels = {
  ["C"] = "Control Message Type: Start Of Day (C)",
  ["E"] = "Control Message Type: Start Of Summary (E)",
  ["F"] = "Control Message Type: End Of Summary (F)",
  ["J"] = "Control Message Type: End Of Day (J)",
  ["O"] = "Control Message Type: Line Integrity (O)",
}

siac_opra_input_obi_v5_1_b.control_message_type.display = function(value)
  return siac_opra_input_obi_v5_1_b.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_opra_input_obi_v5_1_b.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.control_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message Type

siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type = {}

-- Size: Equity And Index End Of Day Summary Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.size = 1

-- Parse: Equity And Index End Of Day Summary Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.parse = TvbRange.string

-- Display: Equity And Index End Of Day Summary Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.display = function(value)
  if value == " " then
    return "Equity And Index End Of Day Summary Message Type: End Of Day Summary (<whitespace>)"
  end

  return "Equity And Index End Of Day Summary Message Type: Unknown("..value..")"
end

-- Dissect: Equity And Index End Of Day Summary Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equity And Index Last Sale Message Type

siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type = {}

-- Size: Equity And Index Last Sale Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.size = 1

-- Parse: Equity And Index Last Sale Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.parse = TvbRange.string

-- Display: Equity And Index Last Sale Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.labels = {
  ["A"] = "Equity And Index Last Sale Message Type: Canc (A)",
  ["B"] = "Equity And Index Last Sale Message Type: Oseq (B)",
  ["C"] = "Equity And Index Last Sale Message Type: Cncl (C)",
  ["D"] = "Equity And Index Last Sale Message Type: Late (D)",
  ["E"] = "Equity And Index Last Sale Message Type: Cnco (E)",
  ["F"] = "Equity And Index Last Sale Message Type: Open (F)",
  ["G"] = "Equity And Index Last Sale Message Type: Cnol (G)",
  ["H"] = "Equity And Index Last Sale Message Type: Opnl (H)",
  ["I"] = "Equity And Index Last Sale Message Type: Auto (I)",
  ["J"] = "Equity And Index Last Sale Message Type: Reop (J)",
  ["S"] = "Equity And Index Last Sale Message Type: Isoi (S)",
  ["a"] = "Equity And Index Last Sale Message Type: Slan (a)",
  ["b"] = "Equity And Index Last Sale Message Type: Slai (b)",
  ["c"] = "Equity And Index Last Sale Message Type: Slcn (c)",
  ["d"] = "Equity And Index Last Sale Message Type: Scli (d)",
  ["e"] = "Equity And Index Last Sale Message Type: Slft (e)",
  ["f"] = "Equity And Index Last Sale Message Type: Mlet (f)",
  ["g"] = "Equity And Index Last Sale Message Type: Mlat (g)",
  ["h"] = "Equity And Index Last Sale Message Type: Mlct (h)",
  ["i"] = "Equity And Index Last Sale Message Type: Mlft (i)",
  ["j"] = "Equity And Index Last Sale Message Type: Mesl (j)",
  ["k"] = "Equity And Index Last Sale Message Type: Tlat (k)",
  ["l"] = "Equity And Index Last Sale Message Type: Masl (l)",
  ["m"] = "Equity And Index Last Sale Message Type: Mfsl (m)",
  ["n"] = "Equity And Index Last Sale Message Type: Tlet (n)",
  ["o"] = "Equity And Index Last Sale Message Type: Tlct (o)",
  ["p"] = "Equity And Index Last Sale Message Type: Tlft (p)",
  ["q"] = "Equity And Index Last Sale Message Type: Tesl (q)",
  ["r"] = "Equity And Index Last Sale Message Type: Tasl (r)",
  ["s"] = "Equity And Index Last Sale Message Type: Tfsl (s)",
  ["t"] = "Equity And Index Last Sale Message Type: Cbmo (t)",
  ["u"] = "Equity And Index Last Sale Message Type: Mctp (u)",
  ["v"] = "Equity And Index Last Sale Message Type: Exht (v)",
}

siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.display = function(value)
  return siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.labels[value] or "Equity And Index Last Sale Message Type: Unknown("..value..")"
end

-- Dissect: Equity And Index Last Sale Message Type
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the month the series expires. Hex 0x01 to 0x1F.

siac_opra_input_obi_v5_1_b.expiration_day = {}

-- Size: Expiration Day
siac_opra_input_obi_v5_1_b.expiration_day.size = 1

-- Parse: Expiration Day
siac_opra_input_obi_v5_1_b.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
siac_opra_input_obi_v5_1_b.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
siac_opra_input_obi_v5_1_b.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.expiration_day.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.expiration_day.parse(range)
  local display = siac_opra_input_obi_v5_1_b.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month identifying Call or Put.

siac_opra_input_obi_v5_1_b.expiration_month = {}

-- Size: Expiration Month
siac_opra_input_obi_v5_1_b.expiration_month.size = 1

-- Parse: Expiration Month
siac_opra_input_obi_v5_1_b.expiration_month.parse = TvbRange.string

-- Display: Expiration Month
siac_opra_input_obi_v5_1_b.expiration_month.labels = {
  ["A"] = "Expiration Month: Call January (A)",
  ["B"] = "Expiration Month: Call February (B)",
  ["C"] = "Expiration Month: Call March (C)",
  ["D"] = "Expiration Month: Call April (D)",
  ["E"] = "Expiration Month: Call May (E)",
  ["F"] = "Expiration Month: Call June (F)",
  ["G"] = "Expiration Month: Call July (G)",
  ["H"] = "Expiration Month: Call August (H)",
  ["I"] = "Expiration Month: Call September (I)",
  ["J"] = "Expiration Month: Call October (J)",
  ["K"] = "Expiration Month: Call November (K)",
  ["L"] = "Expiration Month: Call December (L)",
  ["M"] = "Expiration Month: Put January (M)",
  ["N"] = "Expiration Month: Put February (N)",
  ["O"] = "Expiration Month: Put March (O)",
  ["P"] = "Expiration Month: Put April (P)",
  ["Q"] = "Expiration Month: Put May (Q)",
  ["R"] = "Expiration Month: Put June (R)",
  ["S"] = "Expiration Month: Put July (S)",
  ["T"] = "Expiration Month: Put August (T)",
  ["U"] = "Expiration Month: Put September (U)",
  ["V"] = "Expiration Month: Put October (V)",
  ["W"] = "Expiration Month: Put November (W)",
  ["X"] = "Expiration Month: Put December (X)",
}

siac_opra_input_obi_v5_1_b.expiration_month.display = function(value)
  return siac_opra_input_obi_v5_1_b.expiration_month.labels[value] or "Expiration Month: Unknown("..value..")"
end

-- Dissect: Expiration Month
siac_opra_input_obi_v5_1_b.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.expiration_month.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.expiration_month.parse(range)
  local display = siac_opra_input_obi_v5_1_b.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Year starting with year 2000. Hex 0x00 to 0x63.

siac_opra_input_obi_v5_1_b.expiration_year = {}

-- Size: Expiration Year
siac_opra_input_obi_v5_1_b.expiration_year.size = 1

-- Parse: Expiration Year
siac_opra_input_obi_v5_1_b.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
siac_opra_input_obi_v5_1_b.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
siac_opra_input_obi_v5_1_b.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.expiration_year.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.expiration_year.parse(range)
  local display = siac_opra_input_obi_v5_1_b.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: Highest price paid during the day.

siac_opra_input_obi_v5_1_b.high_price = {}

-- Size: High Price
siac_opra_input_obi_v5_1_b.high_price.size = 4

-- Parse: High Price
siac_opra_input_obi_v5_1_b.high_price.parse = TvbRange.int

-- Display: High Price
siac_opra_input_obi_v5_1_b.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
siac_opra_input_obi_v5_1_b.high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.high_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.high_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: Last Sale Index Value.

siac_opra_input_obi_v5_1_b.index_value = {}

-- Size: Index Value
siac_opra_input_obi_v5_1_b.index_value.size = 4

-- Parse: Index Value
siac_opra_input_obi_v5_1_b.index_value.parse = TvbRange.int

-- Display: Index Value
siac_opra_input_obi_v5_1_b.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
siac_opra_input_obi_v5_1_b.index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.index_value.parse(range)
  local display = siac_opra_input_obi_v5_1_b.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value Denominator Code: Indicates the position of the floating decimal point within the
-- Index Value field.

siac_opra_input_obi_v5_1_b.index_value_denominator_code = {}

-- Size: Index Value Denominator Code
siac_opra_input_obi_v5_1_b.index_value_denominator_code.size = 1

-- Parse: Index Value Denominator Code
siac_opra_input_obi_v5_1_b.index_value_denominator_code.parse = TvbRange.string

-- Display: Index Value Denominator Code
siac_opra_input_obi_v5_1_b.index_value_denominator_code.labels = {
  ["A"] = "Index Value Denominator Code: Ten (A)",
  ["B"] = "Index Value Denominator Code: Hundred (B)",
  ["C"] = "Index Value Denominator Code: Thousand (C)",
  ["D"] = "Index Value Denominator Code: Ten Thousand (D)",
  ["E"] = "Index Value Denominator Code: Hundred Thousand (E)",
  ["F"] = "Index Value Denominator Code: Million (F)",
  ["G"] = "Index Value Denominator Code: Ten Million (G)",
  ["I"] = "Index Value Denominator Code: No Fraction (I)",
}

siac_opra_input_obi_v5_1_b.index_value_denominator_code.display = function(value)
  return siac_opra_input_obi_v5_1_b.index_value_denominator_code.labels[value] or "Index Value Denominator Code: Unknown("..value..")"
end

-- Dissect: Index Value Denominator Code
siac_opra_input_obi_v5_1_b.index_value_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.index_value_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.index_value_denominator_code.parse(range)
  local display = siac_opra_input_obi_v5_1_b.index_value_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.index_value_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Last price paid during the day.

siac_opra_input_obi_v5_1_b.last_price = {}

-- Size: Last Price
siac_opra_input_obi_v5_1_b.last_price.size = 4

-- Parse: Last Price
siac_opra_input_obi_v5_1_b.last_price.parse = TvbRange.int

-- Display: Last Price
siac_opra_input_obi_v5_1_b.last_price.display = function(value)
  return "Last Price: "..value
end

-- Dissect: Last Price
siac_opra_input_obi_v5_1_b.last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.last_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.last_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Equity And Index Quote Message Type

siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type = {}

-- Size: Long Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.size = 1

-- Parse: Long Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.parse = TvbRange.string

-- Display: Long Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.display = function(value)
  if value == " " then
    return "Long Equity And Index Quote Message Type: Regular Trading (<whitespace>)"
  end
  if value == "F" then
    return "Long Equity And Index Quote Message Type: Non Firm Quote (F)"
  end
  if value == "I" then
    return "Long Equity And Index Quote Message Type: Indicative Value (I)"
  end
  if value == "R" then
    return "Long Equity And Index Quote Message Type: Rotation (R)"
  end
  if value == "T" then
    return "Long Equity And Index Quote Message Type: Trading Halted (T)"
  end
  if value == "A" then
    return "Long Equity And Index Quote Message Type: Eligible For Automatic Execution (A)"
  end
  if value == "B" then
    return "Long Equity And Index Quote Message Type: Bid Contains Customer Trading Interest (B)"
  end
  if value == "O" then
    return "Long Equity And Index Quote Message Type: Offer Contains Customer Trading Interest (O)"
  end
  if value == "C" then
    return "Long Equity And Index Quote Message Type: Both Bid And Offer Contain Customer Trading Interest (C)"
  end
  if value == "X" then
    return "Long Equity And Index Quote Message Type: Offer Side Of Quote Not Firm Bid Side Firm (X)"
  end
  if value == "Y" then
    return "Long Equity And Index Quote Message Type: Bid Side Of Quote Not Firm Offer Side Firm (Y)"
  end

  return "Long Equity And Index Quote Message Type: Unknown("..value..")"
end

-- Dissect: Long Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Lowest price paid during the day.

siac_opra_input_obi_v5_1_b.low_price = {}

-- Size: Low Price
siac_opra_input_obi_v5_1_b.low_price.size = 4

-- Parse: Low Price
siac_opra_input_obi_v5_1_b.low_price.parse = TvbRange.int

-- Display: Low Price
siac_opra_input_obi_v5_1_b.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
siac_opra_input_obi_v5_1_b.low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.low_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.low_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Identifies the message category, drives first level dispatch

siac_opra_input_obi_v5_1_b.message_category = {}

-- Size: Message Category
siac_opra_input_obi_v5_1_b.message_category.size = 1

-- Parse: Message Category
siac_opra_input_obi_v5_1_b.message_category.parse = TvbRange.string

-- Display: Message Category
siac_opra_input_obi_v5_1_b.message_category.labels = {
  ["a"] = "Message Category: Equity And Index Last Sale (a)",
  ["f"] = "Message Category: Equity And Index End Of Day Summary (f)",
  ["k"] = "Message Category: Long Equity And Index Quote (k)",
  ["q"] = "Message Category: Short Equity And Index Quote (q)",
  ["C"] = "Message Category: Administrative (C)",
  ["H"] = "Message Category: Control (H)",
  ["N"] = "Message Category: Sequence Number Status (N)",
  ["Y"] = "Message Category: Underlying Value Message (Y)",
}

siac_opra_input_obi_v5_1_b.message_category.display = function(value)
  return siac_opra_input_obi_v5_1_b.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_opra_input_obi_v5_1_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.message_category.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.message_category.parse(range)
  local display = siac_opra_input_obi_v5_1_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Count of messages received on the line since startup.

siac_opra_input_obi_v5_1_b.message_count = {}

-- Size: Message Count
siac_opra_input_obi_v5_1_b.message_count.size = 8

-- Parse: Message Count
siac_opra_input_obi_v5_1_b.message_count.parse = TvbRange.uint64

-- Display: Message Count
siac_opra_input_obi_v5_1_b.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
siac_opra_input_obi_v5_1_b.message_count.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.message_count.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.message_count.parse(range)
  local display = siac_opra_input_obi_v5_1_b.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Data: Variable length printable Ascii text up to 200 characters.

siac_opra_input_obi_v5_1_b.message_data = {}

-- Display: Message Data
siac_opra_input_obi_v5_1_b.message_data.display = function(value)
  return "Message Data: "..value
end

-- Dissect runtime sized field: Message Data
siac_opra_input_obi_v5_1_b.message_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = siac_opra_input_obi_v5_1_b.message_data.display(value, packet, parent, size)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Message Data Length: Length of the Message Data field, can be zero.

siac_opra_input_obi_v5_1_b.message_data_length = {}

-- Size: Message Data Length
siac_opra_input_obi_v5_1_b.message_data_length.size = 2

-- Parse: Message Data Length
siac_opra_input_obi_v5_1_b.message_data_length.parse = TvbRange.uint

-- Display: Message Data Length
siac_opra_input_obi_v5_1_b.message_data_length.display = function(value)
  return "Message Data Length: "..value
end

-- Dissect: Message Data Length
siac_opra_input_obi_v5_1_b.message_data_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.message_data_length.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.message_data_length.parse(range)
  local display = siac_opra_input_obi_v5_1_b.message_data_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_data_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The Number Of Messages Contained In The Block Data

siac_opra_input_obi_v5_1_b.messages_in_block = {}

-- Size: Messages In Block
siac_opra_input_obi_v5_1_b.messages_in_block.size = 1

-- Parse: Messages In Block
siac_opra_input_obi_v5_1_b.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_opra_input_obi_v5_1_b.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_opra_input_obi_v5_1_b.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.messages_in_block.parse(range)
  local display = siac_opra_input_obi_v5_1_b.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The Nanosecond Portion Of The Time

siac_opra_input_obi_v5_1_b.nanoseconds = {}

-- Size: Nanoseconds
siac_opra_input_obi_v5_1_b.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_opra_input_obi_v5_1_b.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_opra_input_obi_v5_1_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_opra_input_obi_v5_1_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.nanoseconds.parse(range)
  local display = siac_opra_input_obi_v5_1_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Change: Change from previous day close.

siac_opra_input_obi_v5_1_b.net_change = {}

-- Size: Net Change
siac_opra_input_obi_v5_1_b.net_change.size = 4

-- Parse: Net Change
siac_opra_input_obi_v5_1_b.net_change.parse = TvbRange.int

-- Display: Net Change
siac_opra_input_obi_v5_1_b.net_change.display = function(value)
  return "Net Change: "..value
end

-- Dissect: Net Change
siac_opra_input_obi_v5_1_b.net_change.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.net_change.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.net_change.parse(range)
  local display = siac_opra_input_obi_v5_1_b.net_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.net_change, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Index Value: Index value using current offer values of component securities.

siac_opra_input_obi_v5_1_b.offer_index_value = {}

-- Size: Offer Index Value
siac_opra_input_obi_v5_1_b.offer_index_value.size = 4

-- Parse: Offer Index Value
siac_opra_input_obi_v5_1_b.offer_index_value.parse = TvbRange.int

-- Display: Offer Index Value
siac_opra_input_obi_v5_1_b.offer_index_value.display = function(value)
  return "Offer Index Value: "..value
end

-- Dissect: Offer Index Value
siac_opra_input_obi_v5_1_b.offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.offer_index_value.parse(range)
  local display = siac_opra_input_obi_v5_1_b.offer_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.offer_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: Represents the price at which a seller is offering to sell an option.

siac_opra_input_obi_v5_1_b.offer_price = {}

-- Size: Offer Price
siac_opra_input_obi_v5_1_b.offer_price.size = 4

-- Parse: Offer Price
siac_opra_input_obi_v5_1_b.offer_price.parse = TvbRange.int

-- Display: Offer Price
siac_opra_input_obi_v5_1_b.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Dissect: Offer Price
siac_opra_input_obi_v5_1_b.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.offer_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Offer Price with implied Premium Denominator Code B. Short quote variant.

siac_opra_input_obi_v5_1_b.offer_price_short = {}

-- Size: Offer Price Short
siac_opra_input_obi_v5_1_b.offer_price_short.size = 2

-- Parse: Offer Price Short
siac_opra_input_obi_v5_1_b.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
siac_opra_input_obi_v5_1_b.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
siac_opra_input_obi_v5_1_b.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
siac_opra_input_obi_v5_1_b.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_input_obi_v5_1_b.offer_price_short.parse(range)
  local value = siac_opra_input_obi_v5_1_b.offer_price_short.translate(raw)
  local display = siac_opra_input_obi_v5_1_b.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: Number of contracts at the Offer Price.

siac_opra_input_obi_v5_1_b.offer_size = {}

-- Size: Offer Size
siac_opra_input_obi_v5_1_b.offer_size.size = 4

-- Parse: Offer Size
siac_opra_input_obi_v5_1_b.offer_size.parse = TvbRange.uint

-- Display: Offer Size
siac_opra_input_obi_v5_1_b.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
siac_opra_input_obi_v5_1_b.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_size.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.offer_size.parse(range)
  local display = siac_opra_input_obi_v5_1_b.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: Number of contracts at the Offer Price. Short quote variant.

siac_opra_input_obi_v5_1_b.offer_size_short = {}

-- Size: Offer Size Short
siac_opra_input_obi_v5_1_b.offer_size_short.size = 2

-- Parse: Offer Size Short
siac_opra_input_obi_v5_1_b.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
siac_opra_input_obi_v5_1_b.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
siac_opra_input_obi_v5_1_b.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.offer_size_short.parse(range)
  local display = siac_opra_input_obi_v5_1_b.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Volume: Total open option contracts.

siac_opra_input_obi_v5_1_b.open_interest_volume = {}

-- Size: Open Interest Volume
siac_opra_input_obi_v5_1_b.open_interest_volume.size = 4

-- Parse: Open Interest Volume
siac_opra_input_obi_v5_1_b.open_interest_volume.parse = TvbRange.uint

-- Display: Open Interest Volume
siac_opra_input_obi_v5_1_b.open_interest_volume.display = function(value)
  return "Open Interest Volume: "..value
end

-- Dissect: Open Interest Volume
siac_opra_input_obi_v5_1_b.open_interest_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.open_interest_volume.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.open_interest_volume.parse(range)
  local display = siac_opra_input_obi_v5_1_b.open_interest_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.open_interest_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: Opening price for the day.

siac_opra_input_obi_v5_1_b.open_price = {}

-- Size: Open Price
siac_opra_input_obi_v5_1_b.open_price.size = 4

-- Parse: Open Price
siac_opra_input_obi_v5_1_b.open_price.parse = TvbRange.int

-- Display: Open Price
siac_opra_input_obi_v5_1_b.open_price.display = function(value)
  return "Open Price: "..value
end

-- Dissect: Open Price
siac_opra_input_obi_v5_1_b.open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.open_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.open_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Identifies the Participant or Processor that initiated the message

siac_opra_input_obi_v5_1_b.participant_id = {}

-- Size: Participant Id
siac_opra_input_obi_v5_1_b.participant_id.size = 1

-- Parse: Participant Id
siac_opra_input_obi_v5_1_b.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_opra_input_obi_v5_1_b.participant_id.labels = {
  ["A"] = "Participant Id: AMEX (A)",
  ["B"] = "Participant Id: BOX (B)",
  ["C"] = "Participant Id: CBOE (C)",
  ["D"] = "Participant Id: EMERALD (D)",
  ["E"] = "Participant Id: EDGX (E)",
  ["G"] = "Participant Id: MX2 (G)",
  ["H"] = "Participant Id: GEMX (H)",
  ["I"] = "Participant Id: ISE (I)",
  ["J"] = "Participant Id: MRX (J)",
  ["M"] = "Participant Id: MIAX (M)",
  ["N"] = "Participant Id: NYSE (N)",
  ["O"] = "Participant Id: OPRA (O)",
  ["P"] = "Participant Id: PEARL (P)",
  ["Q"] = "Participant Id: NASD (Q)",
  ["S"] = "Participant Id: SPHR (S)",
  ["T"] = "Participant Id: BX (T)",
  ["U"] = "Participant Id: MEMX (U)",
  ["V"] = "Participant Id: IEX (V)",
  ["W"] = "Participant Id: C2 (W)",
  ["X"] = "Participant Id: PHLX (X)",
  ["Z"] = "Participant Id: BATS (Z)",
}

siac_opra_input_obi_v5_1_b.participant_id.display = function(value)
  return siac_opra_input_obi_v5_1_b.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_opra_input_obi_v5_1_b.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.participant_id.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.participant_id.parse(range)
  local display = siac_opra_input_obi_v5_1_b.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Optional reference number for use by the Participant. Does not need
-- to be unique on a per security basis.

siac_opra_input_obi_v5_1_b.participant_reference_number = {}

-- Size: Participant Reference Number
siac_opra_input_obi_v5_1_b.participant_reference_number.size = 4

-- Parse: Participant Reference Number
siac_opra_input_obi_v5_1_b.participant_reference_number.parse = TvbRange.uint

-- Display: Participant Reference Number
siac_opra_input_obi_v5_1_b.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_opra_input_obi_v5_1_b.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.participant_reference_number.parse(range)
  local display = siac_opra_input_obi_v5_1_b.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Price: Premium Price of the option.

siac_opra_input_obi_v5_1_b.premium_price = {}

-- Size: Premium Price
siac_opra_input_obi_v5_1_b.premium_price.size = 4

-- Parse: Premium Price
siac_opra_input_obi_v5_1_b.premium_price.parse = TvbRange.int

-- Display: Premium Price
siac_opra_input_obi_v5_1_b.premium_price.display = function(value)
  return "Premium Price: "..value
end

-- Dissect: Premium Price
siac_opra_input_obi_v5_1_b.premium_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.premium_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.premium_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.premium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.premium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Price Denominator Code: Indicates the position of the floating decimal point within the
-- Premium Price field.

siac_opra_input_obi_v5_1_b.premium_price_denominator_code = {}

-- Size: Premium Price Denominator Code
siac_opra_input_obi_v5_1_b.premium_price_denominator_code.size = 1

-- Parse: Premium Price Denominator Code
siac_opra_input_obi_v5_1_b.premium_price_denominator_code.parse = TvbRange.string

-- Display: Premium Price Denominator Code
siac_opra_input_obi_v5_1_b.premium_price_denominator_code.labels = {
  ["A"] = "Premium Price Denominator Code: Ten (A)",
  ["B"] = "Premium Price Denominator Code: Hundred (B)",
  ["C"] = "Premium Price Denominator Code: Thousand (C)",
  ["D"] = "Premium Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Premium Price Denominator Code: Hundred Thousand (E)",
  ["F"] = "Premium Price Denominator Code: Million (F)",
  ["G"] = "Premium Price Denominator Code: Ten Million (G)",
  ["I"] = "Premium Price Denominator Code: No Fraction (I)",
}

siac_opra_input_obi_v5_1_b.premium_price_denominator_code.display = function(value)
  return siac_opra_input_obi_v5_1_b.premium_price_denominator_code.labels[value] or "Premium Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Premium Price Denominator Code
siac_opra_input_obi_v5_1_b.premium_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.parse(range)
  local display = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.premium_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved for future use

siac_opra_input_obi_v5_1_b.reserved = {}

-- Size: Reserved
siac_opra_input_obi_v5_1_b.reserved.size = 1

-- Parse: Reserved
siac_opra_input_obi_v5_1_b.reserved.parse = TvbRange.uint

-- Display: Reserved
siac_opra_input_obi_v5_1_b.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_opra_input_obi_v5_1_b.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.reserved.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.reserved.parse(range)
  local display = siac_opra_input_obi_v5_1_b.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.reserved_1 = {}

-- Size: Reserved 1
siac_opra_input_obi_v5_1_b.reserved_1.size = 1

-- Parse: Reserved 1
siac_opra_input_obi_v5_1_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
siac_opra_input_obi_v5_1_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
siac_opra_input_obi_v5_1_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.reserved_1.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.reserved_1.parse(range):tohex(false, " ")
  local display = siac_opra_input_obi_v5_1_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.reserved_3 = {}

-- Size: Reserved 3
siac_opra_input_obi_v5_1_b.reserved_3.size = 3

-- Parse: Reserved 3
siac_opra_input_obi_v5_1_b.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
siac_opra_input_obi_v5_1_b.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
siac_opra_input_obi_v5_1_b.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.reserved_3.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.reserved_3.parse(range):tohex(false, " ")
  local display = siac_opra_input_obi_v5_1_b.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.reserved_4 = {}

-- Size: Reserved 4
siac_opra_input_obi_v5_1_b.reserved_4.size = 4

-- Parse: Reserved 4
siac_opra_input_obi_v5_1_b.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
siac_opra_input_obi_v5_1_b.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
siac_opra_input_obi_v5_1_b.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.reserved_4.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.reserved_4.parse(range):tohex(false, " ")
  local display = siac_opra_input_obi_v5_1_b.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.reserved_8 = {}

-- Size: Reserved 8
siac_opra_input_obi_v5_1_b.reserved_8.size = 8

-- Parse: Reserved 8
siac_opra_input_obi_v5_1_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
siac_opra_input_obi_v5_1_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
siac_opra_input_obi_v5_1_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.reserved_8.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.reserved_8.parse(range):tohex(false, " ")
  local display = siac_opra_input_obi_v5_1_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved: Reserved for future use

siac_opra_input_obi_v5_1_b.second_reserved = {}

-- Size: Second Reserved
siac_opra_input_obi_v5_1_b.second_reserved.size = 1

-- Parse: Second Reserved
siac_opra_input_obi_v5_1_b.second_reserved.parse = TvbRange.uint

-- Display: Second Reserved
siac_opra_input_obi_v5_1_b.second_reserved.display = function(value)
  return "Second Reserved: "..value
end

-- Dissect: Second Reserved
siac_opra_input_obi_v5_1_b.second_reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.second_reserved.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.second_reserved.parse(range)
  local display = siac_opra_input_obi_v5_1_b.second_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.second_reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 4: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.second_reserved_4 = {}

-- Size: Second Reserved 4
siac_opra_input_obi_v5_1_b.second_reserved_4.size = 4

-- Parse: Second Reserved 4
siac_opra_input_obi_v5_1_b.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
siac_opra_input_obi_v5_1_b.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
siac_opra_input_obi_v5_1_b.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.second_reserved_4.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.second_reserved_4.parse(range):tohex(false, " ")
  local display = siac_opra_input_obi_v5_1_b.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number Of Seconds From Epoch 1/1/1970 00:00:00 UTC

siac_opra_input_obi_v5_1_b.seconds = {}

-- Size: Seconds
siac_opra_input_obi_v5_1_b.seconds.size = 4

-- Parse: Seconds
siac_opra_input_obi_v5_1_b.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_opra_input_obi_v5_1_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.seconds.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_opra_input_obi_v5_1_b.fields.seconds
  if siac_opra_input_obi_v5_1_b.timestamp_format == 3 then field = omi_siac_opra_input_obi_v5_1_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: The security symbol is used for Equity and Index options. It identifies the
-- unique symbol assigned to the underlying security. Left justified, space filled.

siac_opra_input_obi_v5_1_b.security_symbol = {}

-- Size: Security Symbol
siac_opra_input_obi_v5_1_b.security_symbol.size = 5

-- Display: Security Symbol
siac_opra_input_obi_v5_1_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_opra_input_obi_v5_1_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_opra_input_obi_v5_1_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Security Symbol restricted to four characters for short quote messages
-- (category 'q'). Left justified, space filled.

siac_opra_input_obi_v5_1_b.security_symbol_short = {}

-- Size: Security Symbol Short
siac_opra_input_obi_v5_1_b.security_symbol_short.size = 4

-- Display: Security Symbol Short
siac_opra_input_obi_v5_1_b.security_symbol_short.display = function(value)
  return "Security Symbol Short: "..value
end

-- Dissect: Security Symbol Short
siac_opra_input_obi_v5_1_b.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_opra_input_obi_v5_1_b.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number Status Message Type

siac_opra_input_obi_v5_1_b.sequence_number_status_message_type = {}

-- Size: Sequence Number Status Message Type
siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.size = 1

-- Parse: Sequence Number Status Message Type
siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.parse = TvbRange.string

-- Display: Sequence Number Status Message Type
siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.display = function(value)
  return "Sequence Number Status Message Type: "..value
end

-- Dissect: Sequence Number Status Message Type
siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.sequence_number_status_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Indicator: Session Indicator value on messages from Participant to OPRA. 0x00 for regular
-- trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours).

siac_opra_input_obi_v5_1_b.session_indicator = {}

-- Size: Session Indicator
siac_opra_input_obi_v5_1_b.session_indicator.size = 1

-- Parse: Session Indicator
siac_opra_input_obi_v5_1_b.session_indicator.parse = TvbRange.uint

-- Display: Session Indicator
siac_opra_input_obi_v5_1_b.session_indicator.labels = {
  [0] = "Session Indicator: Regular (0)",
  [1] = "Session Indicator: Gth Monday (1)",
  [2] = "Session Indicator: Gth Tuesday (2)",
  [3] = "Session Indicator: Gth Wednesday (3)",
  [4] = "Session Indicator: Gth Thursday (4)",
  [5] = "Session Indicator: Gth Friday (5)",
}

siac_opra_input_obi_v5_1_b.session_indicator.display = function(value)
  return siac_opra_input_obi_v5_1_b.session_indicator.labels[value] or "Session Indicator: Unknown("..value..")"
end

-- Dissect: Session Indicator
siac_opra_input_obi_v5_1_b.session_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.session_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.session_indicator.parse(range)
  local display = siac_opra_input_obi_v5_1_b.session_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.session_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Equity And Index Quote Message Type

siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type = {}

-- Size: Short Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.size = 1

-- Parse: Short Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.parse = TvbRange.string

-- Display: Short Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.display = function(value)
  if value == " " then
    return "Short Equity And Index Quote Message Type: Regular Trading (<whitespace>)"
  end
  if value == "F" then
    return "Short Equity And Index Quote Message Type: Non Firm Quote (F)"
  end
  if value == "I" then
    return "Short Equity And Index Quote Message Type: Indicative Value (I)"
  end
  if value == "R" then
    return "Short Equity And Index Quote Message Type: Rotation (R)"
  end
  if value == "T" then
    return "Short Equity And Index Quote Message Type: Trading Halted (T)"
  end
  if value == "A" then
    return "Short Equity And Index Quote Message Type: Eligible For Automatic Execution (A)"
  end
  if value == "B" then
    return "Short Equity And Index Quote Message Type: Bid Contains Customer Trading Interest (B)"
  end
  if value == "O" then
    return "Short Equity And Index Quote Message Type: Offer Contains Customer Trading Interest (O)"
  end
  if value == "C" then
    return "Short Equity And Index Quote Message Type: Both Bid And Offer Contain Customer Trading Interest (C)"
  end
  if value == "X" then
    return "Short Equity And Index Quote Message Type: Offer Side Of Quote Not Firm Bid Side Firm (X)"
  end
  if value == "Y" then
    return "Short Equity And Index Quote Message Type: Bid Side Of Quote Not Firm Offer Side Firm (Y)"
  end

  return "Short Equity And Index Quote Message Type: Unknown("..value..")"
end

-- Dissect: Short Equity And Index Quote Message Type
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: The Strike Price of the option series.

siac_opra_input_obi_v5_1_b.strike_price = {}

-- Size: Strike Price
siac_opra_input_obi_v5_1_b.strike_price.size = 4

-- Parse: Strike Price
siac_opra_input_obi_v5_1_b.strike_price.parse = TvbRange.int

-- Display: Strike Price
siac_opra_input_obi_v5_1_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
siac_opra_input_obi_v5_1_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.strike_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.strike_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Denominator Code: Indicates the position of the floating decimal point within the
-- Strike Price field.

siac_opra_input_obi_v5_1_b.strike_price_denominator_code = {}

-- Size: Strike Price Denominator Code
siac_opra_input_obi_v5_1_b.strike_price_denominator_code.size = 1

-- Parse: Strike Price Denominator Code
siac_opra_input_obi_v5_1_b.strike_price_denominator_code.parse = TvbRange.string

-- Display: Strike Price Denominator Code
siac_opra_input_obi_v5_1_b.strike_price_denominator_code.labels = {
  ["A"] = "Strike Price Denominator Code: Ten (A)",
  ["B"] = "Strike Price Denominator Code: Hundred (B)",
  ["C"] = "Strike Price Denominator Code: Thousand (C)",
  ["D"] = "Strike Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Strike Price Denominator Code: Hundred Thousand (E)",
  ["I"] = "Strike Price Denominator Code: No Fraction (I)",
}

siac_opra_input_obi_v5_1_b.strike_price_denominator_code.display = function(value)
  return siac_opra_input_obi_v5_1_b.strike_price_denominator_code.labels[value] or "Strike Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Strike Price Denominator Code
siac_opra_input_obi_v5_1_b.strike_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.parse(range)
  local display = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.strike_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Short: The Strike Price of the option series with implied Denominator Code A. Short
-- quote variant.

siac_opra_input_obi_v5_1_b.strike_price_short = {}

-- Size: Strike Price Short
siac_opra_input_obi_v5_1_b.strike_price_short.size = 2

-- Parse: Strike Price Short
siac_opra_input_obi_v5_1_b.strike_price_short.parse = TvbRange.uint

-- Display: Strike Price Short
siac_opra_input_obi_v5_1_b.strike_price_short.display = function(value)
  return "Strike Price Short: "..value
end

-- Translate: Strike Price Short
siac_opra_input_obi_v5_1_b.strike_price_short.translate = function(raw)
  return raw/10
end

-- Dissect: Strike Price Short
siac_opra_input_obi_v5_1_b.strike_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.strike_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_input_obi_v5_1_b.strike_price_short.parse(range)
  local value = siac_opra_input_obi_v5_1_b.strike_price_short.translate(raw)
  local display = siac_opra_input_obi_v5_1_b.strike_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.strike_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved: Reserved for future use

siac_opra_input_obi_v5_1_b.third_reserved = {}

-- Size: Third Reserved
siac_opra_input_obi_v5_1_b.third_reserved.size = 1

-- Parse: Third Reserved
siac_opra_input_obi_v5_1_b.third_reserved.parse = TvbRange.uint

-- Display: Third Reserved
siac_opra_input_obi_v5_1_b.third_reserved.display = function(value)
  return "Third Reserved: "..value
end

-- Dissect: Third Reserved
siac_opra_input_obi_v5_1_b.third_reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.third_reserved.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.third_reserved.parse(range)
  local display = siac_opra_input_obi_v5_1_b.third_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.third_reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Identifier: Reserved for future use. Filled with Hex 0x00.

siac_opra_input_obi_v5_1_b.trade_identifier = {}

-- Size: Trade Identifier
siac_opra_input_obi_v5_1_b.trade_identifier.size = 4

-- Parse: Trade Identifier
siac_opra_input_obi_v5_1_b.trade_identifier.parse = TvbRange.uint

-- Display: Trade Identifier
siac_opra_input_obi_v5_1_b.trade_identifier.display = function(value)
  return "Trade Identifier: "..value
end

-- Dissect: Trade Identifier
siac_opra_input_obi_v5_1_b.trade_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.trade_identifier.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.trade_identifier.parse(range)
  local display = siac_opra_input_obi_v5_1_b.trade_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.trade_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Identifier: Field is used to indicate the applicable trading session for a trade.

siac_opra_input_obi_v5_1_b.trading_session_identifier = {}

-- Size: Trading Session Identifier
siac_opra_input_obi_v5_1_b.trading_session_identifier.size = 1

-- Parse: Trading Session Identifier
siac_opra_input_obi_v5_1_b.trading_session_identifier.parse = TvbRange.uint

-- Display: Trading Session Identifier
siac_opra_input_obi_v5_1_b.trading_session_identifier.labels = {
  [0] = "Trading Session Identifier: Regular Trading Session (0)",
  [1] = "Trading Session Identifier: Extended Trading Session (1)",
}

siac_opra_input_obi_v5_1_b.trading_session_identifier.display = function(value)
  return siac_opra_input_obi_v5_1_b.trading_session_identifier.labels[value] or "Trading Session Identifier: Unknown("..value..")"
end

-- Dissect: Trading Session Identifier
siac_opra_input_obi_v5_1_b.trading_session_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.trading_session_identifier.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.trading_session_identifier.parse(range)
  local display = siac_opra_input_obi_v5_1_b.trading_session_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.trading_session_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Price: Price of the underlying security.

siac_opra_input_obi_v5_1_b.underlying_price = {}

-- Size: Underlying Price
siac_opra_input_obi_v5_1_b.underlying_price.size = 8

-- Parse: Underlying Price
siac_opra_input_obi_v5_1_b.underlying_price.parse = TvbRange.int64

-- Display: Underlying Price
siac_opra_input_obi_v5_1_b.underlying_price.display = function(value)
  return "Underlying Price: "..value
end

-- Dissect: Underlying Price
siac_opra_input_obi_v5_1_b.underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.underlying_price.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.underlying_price.parse(range)
  local display = siac_opra_input_obi_v5_1_b.underlying_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Price Denominator Code: Indicates the position of the floating decimal point within
-- the Underlying Price field.

siac_opra_input_obi_v5_1_b.underlying_price_denominator_code = {}

-- Size: Underlying Price Denominator Code
siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.size = 1

-- Parse: Underlying Price Denominator Code
siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.parse = TvbRange.string

-- Display: Underlying Price Denominator Code
siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.labels = {
  ["A"] = "Underlying Price Denominator Code: Ten (A)",
  ["B"] = "Underlying Price Denominator Code: Hundred (B)",
  ["C"] = "Underlying Price Denominator Code: Thousand (C)",
  ["D"] = "Underlying Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Underlying Price Denominator Code: Hundred Thousand (E)",
  ["F"] = "Underlying Price Denominator Code: Million (F)",
  ["G"] = "Underlying Price Denominator Code: Ten Million (G)",
  ["H"] = "Underlying Price Denominator Code: Hundred Million (H)",
  ["I"] = "Underlying Price Denominator Code: No Fraction (I)",
}

siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.display = function(value)
  return siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.labels[value] or "Underlying Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Underlying Price Denominator Code
siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.parse(range)
  local display = siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Value Message Message Type

siac_opra_input_obi_v5_1_b.underlying_value_message_message_type = {}

-- Size: Underlying Value Message Message Type
siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.size = 1

-- Parse: Underlying Value Message Message Type
siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.parse = TvbRange.string

-- Display: Underlying Value Message Message Type
siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.display = function(value)
  return "Underlying Value Message Message Type: "..value
end

-- Dissect: Underlying Value Message Message Type
siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.parse(range)
  local display = siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_message_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Indicates The Opra Binary Protocol Version

siac_opra_input_obi_v5_1_b.version = {}

-- Size: Version
siac_opra_input_obi_v5_1_b.version.size = 1

-- Parse: Version
siac_opra_input_obi_v5_1_b.version.parse = TvbRange.uint

-- Display: Version
siac_opra_input_obi_v5_1_b.version.display = function(value)
  if value == 4 then
    return "Version: Opra 4 (4)"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
siac_opra_input_obi_v5_1_b.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.version.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.version.parse(range)
  local display = siac_opra_input_obi_v5_1_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Number of contracts traded.

siac_opra_input_obi_v5_1_b.volume = {}

-- Size: Volume
siac_opra_input_obi_v5_1_b.volume.size = 4

-- Parse: Volume
siac_opra_input_obi_v5_1_b.volume.parse = TvbRange.uint

-- Display: Volume
siac_opra_input_obi_v5_1_b.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
siac_opra_input_obi_v5_1_b.volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.volume.size
  local range = buffer(offset, length)
  local value = siac_opra_input_obi_v5_1_b.volume.parse(range)
  local display = siac_opra_input_obi_v5_1_b.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Bid Index Value

siac_opra_input_obi_v5_1_b.scaled_bid_index_value = {}

-- Display: Scaled Bid Index Value
siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display = function(value)
  return "Scaled Bid Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Bid Index Value with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display_uncoded = function(value)
  return "Scaled Bid Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Bid Index Value
siac_opra_input_obi_v5_1_b.scaled_bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_bid_index_value, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.bid_index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.bid_index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Bid Price

siac_opra_input_obi_v5_1_b.scaled_bid_price = {}

-- Display: Scaled Bid Price
siac_opra_input_obi_v5_1_b.scaled_bid_price.display = function(value)
  return "Scaled Bid Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Bid Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_bid_price.display_uncoded = function(value)
  return "Scaled Bid Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Bid Price
siac_opra_input_obi_v5_1_b.scaled_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_bid_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_bid_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.bid_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.bid_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled High Price

siac_opra_input_obi_v5_1_b.scaled_high_price = {}

-- Display: Scaled High Price
siac_opra_input_obi_v5_1_b.scaled_high_price.display = function(value)
  return "Scaled High Price: " .. string.format("%.15g", value)
end

-- Display: Scaled High Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_high_price.display_uncoded = function(value)
  return "Scaled High Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled High Price
siac_opra_input_obi_v5_1_b.scaled_high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_high_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_high_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.high_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.high_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Index Value

siac_opra_input_obi_v5_1_b.scaled_index_value = {}

-- Display: Scaled Index Value
siac_opra_input_obi_v5_1_b.scaled_index_value.display = function(value)
  return "Scaled Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Index Value with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_index_value.display_uncoded = function(value)
  return "Scaled Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Index Value
siac_opra_input_obi_v5_1_b.scaled_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_index_value, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Last Price

siac_opra_input_obi_v5_1_b.scaled_last_price = {}

-- Display: Scaled Last Price
siac_opra_input_obi_v5_1_b.scaled_last_price.display = function(value)
  return "Scaled Last Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Last Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_last_price.display_uncoded = function(value)
  return "Scaled Last Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Last Price
siac_opra_input_obi_v5_1_b.scaled_last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.last_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_last_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_last_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.last_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.last_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Low Price

siac_opra_input_obi_v5_1_b.scaled_low_price = {}

-- Display: Scaled Low Price
siac_opra_input_obi_v5_1_b.scaled_low_price.display = function(value)
  return "Scaled Low Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Low Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_low_price.display_uncoded = function(value)
  return "Scaled Low Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Low Price
siac_opra_input_obi_v5_1_b.scaled_low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_low_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_low_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.low_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.low_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Net Change

siac_opra_input_obi_v5_1_b.scaled_net_change = {}

-- Display: Scaled Net Change
siac_opra_input_obi_v5_1_b.scaled_net_change.display = function(value)
  return "Scaled Net Change: " .. string.format("%.15g", value)
end

-- Display: Scaled Net Change with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_net_change.display_uncoded = function(value)
  return "Scaled Net Change: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Net Change
siac_opra_input_obi_v5_1_b.scaled_net_change.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.net_change.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_net_change.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_net_change, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.net_change.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.net_change, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Offer Index Value

siac_opra_input_obi_v5_1_b.scaled_offer_index_value = {}

-- Display: Scaled Offer Index Value
siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display = function(value)
  return "Scaled Offer Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Offer Index Value with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display_uncoded = function(value)
  return "Scaled Offer Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Offer Index Value
siac_opra_input_obi_v5_1_b.scaled_offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_offer_index_value, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.offer_index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.offer_index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Offer Price

siac_opra_input_obi_v5_1_b.scaled_offer_price = {}

-- Display: Scaled Offer Price
siac_opra_input_obi_v5_1_b.scaled_offer_price.display = function(value)
  return "Scaled Offer Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Offer Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_offer_price.display_uncoded = function(value)
  return "Scaled Offer Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Offer Price
siac_opra_input_obi_v5_1_b.scaled_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.offer_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_offer_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_offer_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.offer_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.offer_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Open Price

siac_opra_input_obi_v5_1_b.scaled_open_price = {}

-- Display: Scaled Open Price
siac_opra_input_obi_v5_1_b.scaled_open_price.display = function(value)
  return "Scaled Open Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Open Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_open_price.display_uncoded = function(value)
  return "Scaled Open Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Open Price
siac_opra_input_obi_v5_1_b.scaled_open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.open_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_open_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_open_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.open_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.open_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Premium Price

siac_opra_input_obi_v5_1_b.scaled_premium_price = {}

-- Display: Scaled Premium Price
siac_opra_input_obi_v5_1_b.scaled_premium_price.display = function(value)
  return "Scaled Premium Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Premium Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_premium_price.display_uncoded = function(value)
  return "Scaled Premium Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Premium Price
siac_opra_input_obi_v5_1_b.scaled_premium_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.premium_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_premium_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_premium_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.premium_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.premium_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Strike Price

siac_opra_input_obi_v5_1_b.scaled_strike_price = {}

-- Display: Scaled Strike Price
siac_opra_input_obi_v5_1_b.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_strike_price.display_uncoded = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike Price
siac_opra_input_obi_v5_1_b.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if strike_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display(value)
  else
    value = mantissa
    display = siac_opra_input_obi_v5_1_b.scaled_strike_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_strike_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.strike_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.strike_price, range, mantissa, mantissa_display)

  local strike_price_denominator_code_entry = tree.add(field_tree, "Strike Price Denominator Code: " .. tostring(strike_price_denominator_code))
  tree.set_generated(strike_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Underlying Price

siac_opra_input_obi_v5_1_b.scaled_underlying_price = {}

-- Display: Scaled Underlying Price
siac_opra_input_obi_v5_1_b.scaled_underlying_price.display = function(value)
  return "Scaled Underlying Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Underlying Price with an unrecognised code
siac_opra_input_obi_v5_1_b.scaled_underlying_price.display_uncoded = function(value)
  return "Scaled Underlying Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Underlying Price
siac_opra_input_obi_v5_1_b.scaled_underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_input_obi_v5_1_b.underlying_price.size
  local range = buffer(offset, length)
  local mantissa = range:int64()

  local value
  local display
  if underlying_price_denominator_code == "A" then
    value = mantissa:tonumber() / (10 ^ 1)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "B" then
    value = mantissa:tonumber() / (10 ^ 2)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "C" then
    value = mantissa:tonumber() / (10 ^ 3)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "D" then
    value = mantissa:tonumber() / (10 ^ 4)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "E" then
    value = mantissa:tonumber() / (10 ^ 5)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "F" then
    value = mantissa:tonumber() / (10 ^ 6)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "G" then
    value = mantissa:tonumber() / (10 ^ 7)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "H" then
    value = mantissa:tonumber() / (10 ^ 8)
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "I" then
    value = mantissa:tonumber()
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display(value)
  else
    value = mantissa:tonumber()
    display = siac_opra_input_obi_v5_1_b.scaled_underlying_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.scaled_underlying_price, range, value, display)
  local mantissa_display = siac_opra_input_obi_v5_1_b.underlying_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_input_obi_v5_1_b.fields.underlying_price, range, mantissa, mantissa_display)

  local underlying_price_denominator_code_entry = tree.add(field_tree, "Underlying Price Denominator Code: " .. tostring(underlying_price_denominator_code))
  tree.set_generated(underlying_price_denominator_code_entry)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Opra Input Obi 5.1.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Underlying Value Bid And Offer Message: Underlying Value Bid and Offer message containing the
-- Last Sale Bid Offer Index Value

siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message = {}

-- Size: Underlying Value Bid And Offer Message
siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol.size + 
  siac_opra_input_obi_v5_1_b.reserved_1.size + 
  siac_opra_input_obi_v5_1_b.index_value_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.bid_index_value.size + 
  siac_opra_input_obi_v5_1_b.offer_index_value.size

-- Display: Underlying Value Bid And Offer Message
siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Bid And Offer Message
siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_input_obi_v5_1_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_input_obi_v5_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_1.size
  end

  -- Index Value Denominator Code: Alphanumeric
  index, index_value_denominator_code = siac_opra_input_obi_v5_1_b.index_value_denominator_code.dissect(buffer, index, packet, parent)

  -- Bid Index Value: signed integer
  index, bid_index_value = siac_opra_input_obi_v5_1_b.scaled_bid_index_value.dissect(buffer, index, packet, parent)

  -- Offer Index Value: signed integer
  index, offer_index_value = siac_opra_input_obi_v5_1_b.scaled_offer_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Value Bid And Offer Message
siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_bid_and_offer_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Value Last Sale Message: Underlying Value Last Sale message containing the Last Sale
-- Index Value

siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message = {}

-- Size: Underlying Value Last Sale Message
siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol.size + 
  siac_opra_input_obi_v5_1_b.reserved_1.size + 
  siac_opra_input_obi_v5_1_b.index_value_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.index_value.size + 
  siac_opra_input_obi_v5_1_b.reserved_4.size

-- Display: Underlying Value Last Sale Message
siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Last Sale Message
siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_input_obi_v5_1_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_input_obi_v5_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_1.size
  end

  -- Index Value Denominator Code: Alphanumeric
  index, index_value_denominator_code = siac_opra_input_obi_v5_1_b.index_value_denominator_code.dissect(buffer, index, packet, parent)

  -- Index Value: signed integer
  index, index_value = siac_opra_input_obi_v5_1_b.scaled_index_value.dissect(buffer, index, packet, parent)

  -- Reserved 4: unsigned integer
  if show.padding then
    index, reserved_4 = siac_opra_input_obi_v5_1_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_4.size
  end

  return index
end

-- Dissect: Underlying Value Last Sale Message
siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_last_sale_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Value Message Message Payload: Branch

siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload = {}

-- Dispatch: Underlying Value Message Message Payload
siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload.dispatch = {
  [" "] = siac_opra_input_obi_v5_1_b.underlying_value_last_sale_message.dissect,
  ["I"] = siac_opra_input_obi_v5_1_b.underlying_value_bid_and_offer_message.dissect,
}

-- Dissect: Underlying Value Message Message Payload
siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload.dissect = function(buffer, offset, packet, parent, underlying_value_message_message_type)
  local dissect = siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload.dispatch[underlying_value_message_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Underlying Value Message Category: Underlying Value Message Containing Index Values For The
-- Underlying Security

siac_opra_input_obi_v5_1_b.underlying_value_message_category = {}

-- Calculate size of: Underlying Value Message Category
siac_opra_input_obi_v5_1_b.underlying_value_message_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.size

  -- Calculate runtime size of Underlying Value Message Message Payload field
  local underlying_value_message_message_payload_offset = offset + index
  local underlying_value_message_message_payload_type = buffer(underlying_value_message_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload.size(buffer, underlying_value_message_message_payload_offset, underlying_value_message_message_payload_type)

  return index
end

-- Display: Underlying Value Message Category
siac_opra_input_obi_v5_1_b.underlying_value_message_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Message Category
siac_opra_input_obi_v5_1_b.underlying_value_message_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Value Message Message Type: 1 Byte Ascii String
  index, underlying_value_message_message_type = siac_opra_input_obi_v5_1_b.underlying_value_message_message_type.dissect(buffer, index, packet, parent)

  -- Underlying Value Message Message Payload: Runtime Type with 2 branches
  index = siac_opra_input_obi_v5_1_b.underlying_value_message_message_payload.dissect(buffer, index, packet, parent, underlying_value_message_message_type)

  return index
end

-- Dissect: Underlying Value Message Category
siac_opra_input_obi_v5_1_b.underlying_value_message_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.underlying_value_message_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.underlying_value_message_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.underlying_value_message_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.underlying_value_message_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Count Status Response Message: Message Count Status Response sent from Opra to the
-- Participant containing the count of messages received on an individual line since startup

siac_opra_input_obi_v5_1_b.message_count_status_response_message = {}

-- Size: Message Count Status Response Message
siac_opra_input_obi_v5_1_b.message_count_status_response_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.message_count.size

-- Display: Message Count Status Response Message
siac_opra_input_obi_v5_1_b.message_count_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Count Status Response Message
siac_opra_input_obi_v5_1_b.message_count_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message Count: unsigned integer
  index, message_count = siac_opra_input_obi_v5_1_b.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Count Status Response Message
siac_opra_input_obi_v5_1_b.message_count_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_count_status_response_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.message_count_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.message_count_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.message_count_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Count Status Inquiry Request Message: Message Count Status Inquiry Request sent by the
-- Participant to request the message count on that line

siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message = {}

-- Size: Message Count Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.reserved_8.size

-- Display: Message Count Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Count Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Reserved 8: unsigned integer
  if show.padding then
    index, reserved_8 = siac_opra_input_obi_v5_1_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_8.size
  end

  return index
end

-- Dissect: Message Count Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_count_status_inquiry_request_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Sequence Number Status Response Message: Block Sequence Number Status Response sent to the
-- Participant by Opra in response to a Type L message contains the last Block Sequence Number
-- received on that input line

siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message = {}

-- Size: Block Sequence Number Status Response Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.block_sequence_number.size + 
  siac_opra_input_obi_v5_1_b.reserved_4.size

-- Display: Block Sequence Number Status Response Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Sequence Number Status Response Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_opra_input_obi_v5_1_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Reserved 4: unsigned integer
  if show.padding then
    index, reserved_4 = siac_opra_input_obi_v5_1_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_4.size
  end

  return index
end

-- Dissect: Block Sequence Number Status Response Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number_status_response_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Sequence Number Status Inquiry Request Message: Block Sequence Number Status Inquiry
-- Request sent by the Participant to request the last Block Sequence Number received on that line

siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message = {}

-- Size: Block Sequence Number Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.reserved_4.size + 
  siac_opra_input_obi_v5_1_b.second_reserved_4.size

-- Display: Block Sequence Number Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Sequence Number Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Reserved 4: unsigned integer
  if show.padding then
    index, reserved_4 = siac_opra_input_obi_v5_1_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_4.size
  end

  -- Second Reserved 4: unsigned integer
  if show.padding then
    index, second_reserved_4 = siac_opra_input_obi_v5_1_b.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.second_reserved_4.size
  end

  return index
end

-- Dissect: Block Sequence Number Status Inquiry Request Message
siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_sequence_number_status_inquiry_request_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Number Status Message Payload: Branch

siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload = {}

-- Dispatch: Sequence Number Status Message Payload
siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload.dispatch = {
  ["L"] = siac_opra_input_obi_v5_1_b.block_sequence_number_status_inquiry_request_message.dissect,
  ["M"] = siac_opra_input_obi_v5_1_b.block_sequence_number_status_response_message.dissect,
  ["R"] = siac_opra_input_obi_v5_1_b.message_count_status_inquiry_request_message.dissect,
  ["S"] = siac_opra_input_obi_v5_1_b.message_count_status_response_message.dissect,
}

-- Dissect: Sequence Number Status Message Payload
siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload.dissect = function(buffer, offset, packet, parent, sequence_number_status_message_type)
  local dissect = siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload.dispatch[sequence_number_status_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequence Number Status Category: Sequence Number Status Messages Synchronize Block Sequence
-- Numbers And Retrieve Message Counts

siac_opra_input_obi_v5_1_b.sequence_number_status_category = {}

-- Calculate size of: Sequence Number Status Category
siac_opra_input_obi_v5_1_b.sequence_number_status_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.size

  -- Calculate runtime size of Sequence Number Status Message Payload field
  local sequence_number_status_message_payload_offset = offset + index
  local sequence_number_status_message_payload_type = buffer(sequence_number_status_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload.size(buffer, sequence_number_status_message_payload_offset, sequence_number_status_message_payload_type)

  return index
end

-- Display: Sequence Number Status Category
siac_opra_input_obi_v5_1_b.sequence_number_status_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Status Category
siac_opra_input_obi_v5_1_b.sequence_number_status_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number Status Message Type: 1 Byte Ascii String
  index, sequence_number_status_message_type = siac_opra_input_obi_v5_1_b.sequence_number_status_message_type.dissect(buffer, index, packet, parent)

  -- Sequence Number Status Message Payload: Runtime Type with 4 branches
  index = siac_opra_input_obi_v5_1_b.sequence_number_status_message_payload.dissect(buffer, index, packet, parent, sequence_number_status_message_type)

  return index
end

-- Dissect: Sequence Number Status Category
siac_opra_input_obi_v5_1_b.sequence_number_status_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.sequence_number_status_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.sequence_number_status_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.sequence_number_status_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.sequence_number_status_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message: Control message performs specified control functions consists of standard
-- Message Header only

siac_opra_input_obi_v5_1_b.control_message = {}

-- Size: Control Message
siac_opra_input_obi_v5_1_b.control_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size

-- Display: Control Message
siac_opra_input_obi_v5_1_b.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_opra_input_obi_v5_1_b.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message
siac_opra_input_obi_v5_1_b.control_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.control_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_opra_input_obi_v5_1_b.control_message_payload = {}

-- Dissect: Control Message Payload
siac_opra_input_obi_v5_1_b.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  -- Dissect Control Message
  if control_message_type == "C" or control_message_type == "E" or control_message_type == "F" or control_message_type == "J" or control_message_type == "O" then
    return siac_opra_input_obi_v5_1_b.control_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Category: Control Message Performs Specified Control Functions Consists Of Standard
-- Message Header Only

siac_opra_input_obi_v5_1_b.control_category = {}

-- Calculate size of: Control Category
siac_opra_input_obi_v5_1_b.control_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Category
siac_opra_input_obi_v5_1_b.control_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Category
siac_opra_input_obi_v5_1_b.control_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 5 values
  index, control_message_type = siac_opra_input_obi_v5_1_b.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Category
siac_opra_input_obi_v5_1_b.control_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.control_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.control_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.control_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.control_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message: Administrative unformatted message carrying free form printable Ascii
-- text up to 200 characters

siac_opra_input_obi_v5_1_b.administrative_message = {}

-- Read runtime size of: Administrative Message
siac_opra_input_obi_v5_1_b.administrative_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Data Length
  local message_data_length = buffer(offset + 5, 2):uint()

  return message_data_length + 7
end

-- Display: Administrative Message
siac_opra_input_obi_v5_1_b.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_opra_input_obi_v5_1_b.administrative_message.fields = function(buffer, offset, packet, parent, size_of_administrative_message)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message Data Length: unsigned integer
  index, message_data_length = siac_opra_input_obi_v5_1_b.message_data_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Message Data
  local message_data = nil

  local message_data_exists = message_data_length > 0

  if message_data_exists then

    -- Runtime Size Of: Message Data
    index, message_data = siac_opra_input_obi_v5_1_b.message_data.dissect(buffer, index, packet, parent, message_data_length)
  end

  return index
end

-- Dissect: Administrative Message
siac_opra_input_obi_v5_1_b.administrative_message.dissect = function(buffer, offset, packet, parent, size_of_administrative_message)
  local size_of_administrative_message = siac_opra_input_obi_v5_1_b.administrative_message.size(buffer, offset)
  local index = offset + size_of_administrative_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.administrative_message, buffer(offset, 0))
    local current = siac_opra_input_obi_v5_1_b.administrative_message.fields(buffer, offset, packet, parent, size_of_administrative_message)
    tree.set_len(parent, size_of_administrative_message)
    local display = siac_opra_input_obi_v5_1_b.administrative_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    siac_opra_input_obi_v5_1_b.administrative_message.fields(buffer, offset, packet, parent, size_of_administrative_message)

    return index
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_opra_input_obi_v5_1_b.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_opra_input_obi_v5_1_b.administrative_message_payload.dispatch = {
  [" "] = siac_opra_input_obi_v5_1_b.administrative_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_opra_input_obi_v5_1_b.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_opra_input_obi_v5_1_b.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Category: Administrative Unformatted Message Carrying Free Form Printable Ascii
-- Text Up To 200 Characters

siac_opra_input_obi_v5_1_b.administrative_category = {}

-- Calculate size of: Administrative Category
siac_opra_input_obi_v5_1_b.administrative_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Category
siac_opra_input_obi_v5_1_b.administrative_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Category
siac_opra_input_obi_v5_1_b.administrative_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String Enum with 1 values
  index, administrative_message_type = siac_opra_input_obi_v5_1_b.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Category
siac_opra_input_obi_v5_1_b.administrative_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.administrative_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.administrative_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.administrative_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.administrative_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Expiration Block

siac_opra_input_obi_v5_1_b.expiration_block = {}

-- Size: Expiration Block
siac_opra_input_obi_v5_1_b.expiration_block.size =
  siac_opra_input_obi_v5_1_b.expiration_month.size + 
  siac_opra_input_obi_v5_1_b.expiration_day.size + 
  siac_opra_input_obi_v5_1_b.expiration_year.size

-- Display: Expiration Block
siac_opra_input_obi_v5_1_b.expiration_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Expiration Block
siac_opra_input_obi_v5_1_b.expiration_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Expiration Month: Alphanumeric
  index, expiration_month = siac_opra_input_obi_v5_1_b.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: unsigned integer
  index, expiration_day = siac_opra_input_obi_v5_1_b.expiration_day.dissect(buffer, index, packet, parent)

  -- Expiration Year: unsigned integer
  index, expiration_year = siac_opra_input_obi_v5_1_b.expiration_year.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Expiration Block
siac_opra_input_obi_v5_1_b.expiration_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.expiration_block, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.expiration_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.expiration_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.expiration_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Equity And Index Quote Message: Short Equity and Index Quote message containing a short
-- quote using two byte unsigned integers for prices and sizes

siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message = {}

-- Size: Short Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol_short.size + 
  siac_opra_input_obi_v5_1_b.expiration_block.size + 
  siac_opra_input_obi_v5_1_b.strike_price_short.size + 
  siac_opra_input_obi_v5_1_b.bid_price_short.size + 
  siac_opra_input_obi_v5_1_b.bid_size_short.size + 
  siac_opra_input_obi_v5_1_b.offer_price_short.size + 
  siac_opra_input_obi_v5_1_b.offer_size_short.size

-- Display: Short Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Alphanumeric
  index, security_symbol_short = siac_opra_input_obi_v5_1_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_input_obi_v5_1_b.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Short: unsigned integer
  index, strike_price_short = siac_opra_input_obi_v5_1_b.strike_price_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: unsigned integer
  index, bid_price_short = siac_opra_input_obi_v5_1_b.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: unsigned integer
  index, bid_size_short = siac_opra_input_obi_v5_1_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: unsigned integer
  index, offer_price_short = siac_opra_input_obi_v5_1_b.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: unsigned integer
  index, offer_size_short = siac_opra_input_obi_v5_1_b.offer_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Equity And Index Quote Message Payload: Branch

siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_payload = {}

-- Dissect: Short Equity And Index Quote Message Payload
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_payload.dissect = function(buffer, offset, packet, parent, short_equity_and_index_quote_message_type)
  -- Dissect Short Equity And Index Quote Message
  if short_equity_and_index_quote_message_type == " " or short_equity_and_index_quote_message_type == "F" or short_equity_and_index_quote_message_type == "I" or short_equity_and_index_quote_message_type == "R" or short_equity_and_index_quote_message_type == "T" or short_equity_and_index_quote_message_type == "A" or short_equity_and_index_quote_message_type == "B" or short_equity_and_index_quote_message_type == "O" or short_equity_and_index_quote_message_type == "C" or short_equity_and_index_quote_message_type == "X" or short_equity_and_index_quote_message_type == "Y" then
    return siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Short Equity And Index Quote Category: Short Equity And Index Quote Message Containing A Short
-- Quote Using Two Byte Unsigned Integers For Prices And Sizes

siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category = {}

-- Calculate size of: Short Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.size

  -- Calculate runtime size of Short Equity And Index Quote Message Payload field
  local short_equity_and_index_quote_message_payload_offset = offset + index
  local short_equity_and_index_quote_message_payload_type = buffer(short_equity_and_index_quote_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_payload.size(buffer, short_equity_and_index_quote_message_payload_offset, short_equity_and_index_quote_message_payload_type)

  return index
end

-- Display: Short Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Short Equity And Index Quote Message Type: 1 Byte Ascii String Enum with 11 values
  index, short_equity_and_index_quote_message_type = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_type.dissect(buffer, index, packet, parent)

  -- Short Equity And Index Quote Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_message_payload.dissect(buffer, index, packet, parent, short_equity_and_index_quote_message_type)

  return index
end

-- Dissect: Short Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.short_equity_and_index_quote_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Equity And Index Quote Message: Long Equity and Index Quote message containing a full quote
-- using four byte integers for prices and sizes

siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message = {}

-- Size: Long Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol.size + 
  siac_opra_input_obi_v5_1_b.reserved_1.size + 
  siac_opra_input_obi_v5_1_b.expiration_block.size + 
  siac_opra_input_obi_v5_1_b.strike_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.strike_price.size + 
  siac_opra_input_obi_v5_1_b.premium_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.bid_price.size + 
  siac_opra_input_obi_v5_1_b.bid_size.size + 
  siac_opra_input_obi_v5_1_b.offer_price.size + 
  siac_opra_input_obi_v5_1_b.offer_size.size

-- Display: Long Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_input_obi_v5_1_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_input_obi_v5_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_input_obi_v5_1_b.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: Alphanumeric
  index, strike_price_denominator_code = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_input_obi_v5_1_b.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: Alphanumeric
  index, premium_price_denominator_code = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Bid Price: signed integer
  index, bid_price = siac_opra_input_obi_v5_1_b.scaled_bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: unsigned integer
  index, bid_size = siac_opra_input_obi_v5_1_b.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Price: signed integer
  index, offer_price = siac_opra_input_obi_v5_1_b.scaled_offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: unsigned integer
  index, offer_size = siac_opra_input_obi_v5_1_b.offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Equity And Index Quote Message
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Equity And Index Quote Message Payload: Branch

siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_payload = {}

-- Dissect: Long Equity And Index Quote Message Payload
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_payload.dissect = function(buffer, offset, packet, parent, long_equity_and_index_quote_message_type)
  -- Dissect Long Equity And Index Quote Message
  if long_equity_and_index_quote_message_type == " " or long_equity_and_index_quote_message_type == "F" or long_equity_and_index_quote_message_type == "I" or long_equity_and_index_quote_message_type == "R" or long_equity_and_index_quote_message_type == "T" or long_equity_and_index_quote_message_type == "A" or long_equity_and_index_quote_message_type == "B" or long_equity_and_index_quote_message_type == "O" or long_equity_and_index_quote_message_type == "C" or long_equity_and_index_quote_message_type == "X" or long_equity_and_index_quote_message_type == "Y" then
    return siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Long Equity And Index Quote Category: Long Equity And Index Quote Message Containing A Full Quote
-- Using Four Byte Integers For Prices And Sizes

siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category = {}

-- Calculate size of: Long Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.size

  -- Calculate runtime size of Long Equity And Index Quote Message Payload field
  local long_equity_and_index_quote_message_payload_offset = offset + index
  local long_equity_and_index_quote_message_payload_type = buffer(long_equity_and_index_quote_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_payload.size(buffer, long_equity_and_index_quote_message_payload_offset, long_equity_and_index_quote_message_payload_type)

  return index
end

-- Display: Long Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Long Equity And Index Quote Message Type: 1 Byte Ascii String Enum with 11 values
  index, long_equity_and_index_quote_message_type = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_type.dissect(buffer, index, packet, parent)

  -- Long Equity And Index Quote Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_message_payload.dissect(buffer, index, packet, parent, long_equity_and_index_quote_message_type)

  return index
end

-- Dissect: Long Equity And Index Quote Category
siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.long_equity_and_index_quote_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message: Equity and Index End of Day Summary message
-- providing per symbol open high low last net change and underlying information

siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message = {}

-- Size: Equity And Index End Of Day Summary Message
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol.size + 
  siac_opra_input_obi_v5_1_b.reserved_1.size + 
  siac_opra_input_obi_v5_1_b.expiration_block.size + 
  siac_opra_input_obi_v5_1_b.strike_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.strike_price.size + 
  siac_opra_input_obi_v5_1_b.volume.size + 
  siac_opra_input_obi_v5_1_b.open_interest_volume.size + 
  siac_opra_input_obi_v5_1_b.premium_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.open_price.size + 
  siac_opra_input_obi_v5_1_b.high_price.size + 
  siac_opra_input_obi_v5_1_b.low_price.size + 
  siac_opra_input_obi_v5_1_b.last_price.size + 
  siac_opra_input_obi_v5_1_b.net_change.size + 
  siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.underlying_price.size + 
  siac_opra_input_obi_v5_1_b.bid_price.size + 
  siac_opra_input_obi_v5_1_b.offer_price.size

-- Display: Equity And Index End Of Day Summary Message
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index End Of Day Summary Message
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_input_obi_v5_1_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_input_obi_v5_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_input_obi_v5_1_b.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: Alphanumeric
  index, strike_price_denominator_code = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_input_obi_v5_1_b.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Volume: unsigned integer
  index, volume = siac_opra_input_obi_v5_1_b.volume.dissect(buffer, index, packet, parent)

  -- Open Interest Volume: unsigned integer
  index, open_interest_volume = siac_opra_input_obi_v5_1_b.open_interest_volume.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: Alphanumeric
  index, premium_price_denominator_code = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Open Price: signed integer
  index, open_price = siac_opra_input_obi_v5_1_b.scaled_open_price.dissect(buffer, index, packet, parent)

  -- High Price: signed integer
  index, high_price = siac_opra_input_obi_v5_1_b.scaled_high_price.dissect(buffer, index, packet, parent)

  -- Low Price: signed integer
  index, low_price = siac_opra_input_obi_v5_1_b.scaled_low_price.dissect(buffer, index, packet, parent)

  -- Last Price: signed integer
  index, last_price = siac_opra_input_obi_v5_1_b.scaled_last_price.dissect(buffer, index, packet, parent)

  -- Net Change: signed integer
  index, net_change = siac_opra_input_obi_v5_1_b.scaled_net_change.dissect(buffer, index, packet, parent)

  -- Underlying Price Denominator Code: Alphanumeric
  index, underlying_price_denominator_code = siac_opra_input_obi_v5_1_b.underlying_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Underlying Price: signed integer
  index, underlying_price = siac_opra_input_obi_v5_1_b.scaled_underlying_price.dissect(buffer, index, packet, parent)

  -- Bid Price: signed integer
  index, bid_price = siac_opra_input_obi_v5_1_b.scaled_bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: signed integer
  index, offer_price = siac_opra_input_obi_v5_1_b.scaled_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equity And Index End Of Day Summary Message
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message Payload: Branch

siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload = {}

-- Dispatch: Equity And Index End Of Day Summary Message Payload
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload.dispatch = {
  [" "] = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message.dissect,
}

-- Dissect: Equity And Index End Of Day Summary Message Payload
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload.dissect = function(buffer, offset, packet, parent, equity_and_index_end_of_day_summary_message_type)
  local dissect = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload.dispatch[equity_and_index_end_of_day_summary_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Category: Equity And Index End Of Day Summary Message
-- Providing Per Symbol Open High Low Last Net Change And Underlying Information

siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category = {}

-- Calculate size of: Equity And Index End Of Day Summary Category
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.size

  -- Calculate runtime size of Equity And Index End Of Day Summary Message Payload field
  local equity_and_index_end_of_day_summary_message_payload_offset = offset + index
  local equity_and_index_end_of_day_summary_message_payload_type = buffer(equity_and_index_end_of_day_summary_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload.size(buffer, equity_and_index_end_of_day_summary_message_payload_offset, equity_and_index_end_of_day_summary_message_payload_type)

  return index
end

-- Display: Equity And Index End Of Day Summary Category
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index End Of Day Summary Category
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Equity And Index End Of Day Summary Message Type: 1 Byte Ascii String Enum with 1 values
  index, equity_and_index_end_of_day_summary_message_type = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_type.dissect(buffer, index, packet, parent)

  -- Equity And Index End Of Day Summary Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_message_payload.dissect(buffer, index, packet, parent, equity_and_index_end_of_day_summary_message_type)

  return index
end

-- Dissect: Equity And Index End Of Day Summary Category
siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_end_of_day_summary_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index Last Sale Message: Equity and Index Last Sale message used to report equity and
-- index options last sale information

siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message = {}

-- Size: Equity And Index Last Sale Message
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.size =
  siac_opra_input_obi_v5_1_b.session_indicator.size + 
  siac_opra_input_obi_v5_1_b.participant_reference_number.size + 
  siac_opra_input_obi_v5_1_b.security_symbol.size + 
  siac_opra_input_obi_v5_1_b.reserved_1.size + 
  siac_opra_input_obi_v5_1_b.expiration_block.size + 
  siac_opra_input_obi_v5_1_b.strike_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.strike_price.size + 
  siac_opra_input_obi_v5_1_b.volume.size + 
  siac_opra_input_obi_v5_1_b.premium_price_denominator_code.size + 
  siac_opra_input_obi_v5_1_b.premium_price.size + 
  siac_opra_input_obi_v5_1_b.trade_identifier.size + 
  siac_opra_input_obi_v5_1_b.trading_session_identifier.size + 
  siac_opra_input_obi_v5_1_b.reserved_3.size

-- Display: Equity And Index Last Sale Message
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index Last Sale Message
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_input_obi_v5_1_b.session_indicator.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_input_obi_v5_1_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_input_obi_v5_1_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_input_obi_v5_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_input_obi_v5_1_b.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: Alphanumeric
  index, strike_price_denominator_code = siac_opra_input_obi_v5_1_b.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_input_obi_v5_1_b.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Volume: unsigned integer
  index, volume = siac_opra_input_obi_v5_1_b.volume.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: Alphanumeric
  index, premium_price_denominator_code = siac_opra_input_obi_v5_1_b.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Premium Price: signed integer
  index, premium_price = siac_opra_input_obi_v5_1_b.scaled_premium_price.dissect(buffer, index, packet, parent)

  -- Trade Identifier: unsigned integer
  index, trade_identifier = siac_opra_input_obi_v5_1_b.trade_identifier.dissect(buffer, index, packet, parent)

  -- Trading Session Identifier: unsigned integer
  index, trading_session_identifier = siac_opra_input_obi_v5_1_b.trading_session_identifier.dissect(buffer, index, packet, parent)

  -- Reserved 3: unsigned integer
  if show.padding then
    index, reserved_3 = siac_opra_input_obi_v5_1_b.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_input_obi_v5_1_b.reserved_3.size
  end

  return index
end

-- Dissect: Equity And Index Last Sale Message
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index Last Sale Message Payload: Branch

siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_payload = {}

-- Dissect: Equity And Index Last Sale Message Payload
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_payload.dissect = function(buffer, offset, packet, parent, equity_and_index_last_sale_message_type)
  -- Dissect Equity And Index Last Sale Message
  if equity_and_index_last_sale_message_type == "A" or equity_and_index_last_sale_message_type == "B" or equity_and_index_last_sale_message_type == "C" or equity_and_index_last_sale_message_type == "D" or equity_and_index_last_sale_message_type == "E" or equity_and_index_last_sale_message_type == "F" or equity_and_index_last_sale_message_type == "G" or equity_and_index_last_sale_message_type == "H" or equity_and_index_last_sale_message_type == "I" or equity_and_index_last_sale_message_type == "J" or equity_and_index_last_sale_message_type == "S" or equity_and_index_last_sale_message_type == "a" or equity_and_index_last_sale_message_type == "b" or equity_and_index_last_sale_message_type == "c" or equity_and_index_last_sale_message_type == "d" or equity_and_index_last_sale_message_type == "e" or equity_and_index_last_sale_message_type == "f" or equity_and_index_last_sale_message_type == "g" or equity_and_index_last_sale_message_type == "h" or equity_and_index_last_sale_message_type == "i" or equity_and_index_last_sale_message_type == "j" or equity_and_index_last_sale_message_type == "k" or equity_and_index_last_sale_message_type == "l" or equity_and_index_last_sale_message_type == "m" or equity_and_index_last_sale_message_type == "n" or equity_and_index_last_sale_message_type == "o" or equity_and_index_last_sale_message_type == "p" or equity_and_index_last_sale_message_type == "q" or equity_and_index_last_sale_message_type == "r" or equity_and_index_last_sale_message_type == "s" or equity_and_index_last_sale_message_type == "t" or equity_and_index_last_sale_message_type == "u" or equity_and_index_last_sale_message_type == "v" then
    return siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Equity And Index Last Sale Category: Equity And Index Last Sale Message Used To Report Equity And
-- Index Options Last Sale Information

siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category = {}

-- Calculate size of: Equity And Index Last Sale Category
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.size

  -- Calculate runtime size of Equity And Index Last Sale Message Payload field
  local equity_and_index_last_sale_message_payload_offset = offset + index
  local equity_and_index_last_sale_message_payload_type = buffer(equity_and_index_last_sale_message_payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_payload.size(buffer, equity_and_index_last_sale_message_payload_offset, equity_and_index_last_sale_message_payload_type)

  return index
end

-- Display: Equity And Index Last Sale Category
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index Last Sale Category
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Equity And Index Last Sale Message Type: 1 Byte Ascii String Enum with 33 values
  index, equity_and_index_last_sale_message_type = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_type.dissect(buffer, index, packet, parent)

  -- Equity And Index Last Sale Message Payload: Runtime Type with 1 branches
  index = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_message_payload.dissect(buffer, index, packet, parent, equity_and_index_last_sale_message_type)

  return index
end

-- Dissect: Equity And Index Last Sale Category
siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.equity_and_index_last_sale_category, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

siac_opra_input_obi_v5_1_b.payload = {}

-- Dispatch: Payload
siac_opra_input_obi_v5_1_b.payload.dispatch = {
  ["a"] = siac_opra_input_obi_v5_1_b.equity_and_index_last_sale_category.dissect,
  ["f"] = siac_opra_input_obi_v5_1_b.equity_and_index_end_of_day_summary_category.dissect,
  ["k"] = siac_opra_input_obi_v5_1_b.long_equity_and_index_quote_category.dissect,
  ["q"] = siac_opra_input_obi_v5_1_b.short_equity_and_index_quote_category.dissect,
  ["C"] = siac_opra_input_obi_v5_1_b.administrative_category.dissect,
  ["H"] = siac_opra_input_obi_v5_1_b.control_category.dissect,
  ["N"] = siac_opra_input_obi_v5_1_b.sequence_number_status_category.dissect,
  ["Y"] = siac_opra_input_obi_v5_1_b.underlying_value_message_category.dissect,
}

-- Dissect: Payload
siac_opra_input_obi_v5_1_b.payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_opra_input_obi_v5_1_b.payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Opra Message Header first level dispatch

siac_opra_input_obi_v5_1_b.message_header = {}

-- Size: Message Header
siac_opra_input_obi_v5_1_b.message_header.size =
  siac_opra_input_obi_v5_1_b.participant_id.size + 
  siac_opra_input_obi_v5_1_b.message_category.size

-- Display: Message Header
siac_opra_input_obi_v5_1_b.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
siac_opra_input_obi_v5_1_b.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: ASCII character
  index, participant_id = siac_opra_input_obi_v5_1_b.participant_id.dissect(buffer, index, packet, parent)

  -- Message Category: ASCII character
  index, message_category = siac_opra_input_obi_v5_1_b.message_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
siac_opra_input_obi_v5_1_b.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_header, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Opra Obi Block Data containing messages

siac_opra_input_obi_v5_1_b.message = {}

-- Calculate size of: Message
siac_opra_input_obi_v5_1_b.message.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_input_obi_v5_1_b.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + siac_opra_input_obi_v5_1_b.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
siac_opra_input_obi_v5_1_b.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_opra_input_obi_v5_1_b.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = siac_opra_input_obi_v5_1_b.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 8 branches
  index = siac_opra_input_obi_v5_1_b.payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_opra_input_obi_v5_1_b.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.message, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-- ***********************************************************************
-- Block Timestamp: Opra block timestamp

siac_opra_input_obi_v5_1_b.block_timestamp = {}

-- Size: Block Timestamp
siac_opra_input_obi_v5_1_b.block_timestamp.size =
  siac_opra_input_obi_v5_1_b.seconds.size + 
  siac_opra_input_obi_v5_1_b.nanoseconds.size

-- Display: Block Timestamp
siac_opra_input_obi_v5_1_b.block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_opra_input_obi_v5_1_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Block Timestamp
siac_opra_input_obi_v5_1_b.block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_opra_input_obi_v5_1_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_opra_input_obi_v5_1_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, block_timestamp
end

-- Dissect: Block Timestamp
siac_opra_input_obi_v5_1_b.block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_opra_input_obi_v5_1_b.block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_opra_input_obi_v5_1_b.fields.block_timestamp_utc
    if siac_opra_input_obi_v5_1_b.timestamp_format == 2 then field = omi_siac_opra_input_obi_v5_1_b.fields.block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_opra_input_obi_v5_1_b.block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Opra Tcp block header

siac_opra_input_obi_v5_1_b.block_header = {}

-- Size: Block Header
siac_opra_input_obi_v5_1_b.block_header.size =
  siac_opra_input_obi_v5_1_b.version.size + 
  siac_opra_input_obi_v5_1_b.block_size.size + 
  siac_opra_input_obi_v5_1_b.reserved.size + 
  siac_opra_input_obi_v5_1_b.second_reserved.size + 
  siac_opra_input_obi_v5_1_b.third_reserved.size + 
  siac_opra_input_obi_v5_1_b.block_sequence_number.size + 
  siac_opra_input_obi_v5_1_b.messages_in_block.size + 
  siac_opra_input_obi_v5_1_b.block_timestamp.size + 
  siac_opra_input_obi_v5_1_b.block_checksum.size

-- Display: Block Header
siac_opra_input_obi_v5_1_b.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_opra_input_obi_v5_1_b.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_opra_input_obi_v5_1_b.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_opra_input_obi_v5_1_b.block_size.dissect(buffer, index, packet, parent)

  -- Reserved: unsigned integer
  index, reserved = siac_opra_input_obi_v5_1_b.reserved.dissect(buffer, index, packet, parent)

  -- Second Reserved: unsigned integer
  index, second_reserved = siac_opra_input_obi_v5_1_b.second_reserved.dissect(buffer, index, packet, parent)

  -- Third Reserved: unsigned integer
  index, third_reserved = siac_opra_input_obi_v5_1_b.third_reserved.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_opra_input_obi_v5_1_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_opra_input_obi_v5_1_b.messages_in_block.dissect(buffer, index, packet, parent)

  -- Block Timestamp: Struct of 2 fields
  index, block_timestamp = siac_opra_input_obi_v5_1_b.block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_opra_input_obi_v5_1_b.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_opra_input_obi_v5_1_b.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_input_obi_v5_1_b.fields.block_header, buffer(offset, 0))
    local index = siac_opra_input_obi_v5_1_b.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_input_obi_v5_1_b.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_input_obi_v5_1_b.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Opra Tcp Block

siac_opra_input_obi_v5_1_b.packet = {}

-- Verify required size of Tcp packet
siac_opra_input_obi_v5_1_b.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_opra_input_obi_v5_1_b.block_separator.size + siac_opra_input_obi_v5_1_b.block_header.size
end

-- Dissect Packet
siac_opra_input_obi_v5_1_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Separator: unsigned integer
  index, block_separator = siac_opra_input_obi_v5_1_b.block_separator.dissect(buffer, index, packet, parent)

  -- Block Header: Struct of 9 fields
  index, block_header = siac_opra_input_obi_v5_1_b.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do
    index, message = siac_opra_input_obi_v5_1_b.message.dissect(buffer, index, packet, parent, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_opra_input_obi_v5_1_b.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_opra_input_obi_v5_1_b.init()
end

-- Dissector for Siac Opra Input Obi 5.1.b
function omi_siac_opra_input_obi_v5_1_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_opra_input_obi_v5_1_b.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < 2 + siac_opra_input_obi_v5_1_b.block_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 3, 2):uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 23 then
      parent:add_proto_expert_info(omi_siac_opra_input_obi_v5_1_b.experts.block_size_too_small, "Packet of "..size.." bytes ends inside its Block Header")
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

    local protocol = tree.add(parent, omi_siac_opra_input_obi_v5_1_b, buffer(index, size), omi_siac_opra_input_obi_v5_1_b.description, "("..size.." Bytes)")
    siac_opra_input_obi_v5_1_b.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Version Field
siac_opra_input_obi_v5_1_b.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 2 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(2, 1):uint()

  if value == 4 then
    return true
  end

  return false
end

-- Dissector Heuristic for Siac Opra Input Obi 5.1.b (Tcp)
local function omi_siac_opra_input_obi_v5_1_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_opra_input_obi_v5_1_b.packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not siac_opra_input_obi_v5_1_b.version.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_opra_input_obi_v5_1_b
  omi_siac_opra_input_obi_v5_1_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Opra Input Obi 5.1.b
omi_siac_opra_input_obi_v5_1_b:register_heuristic("tcp", omi_siac_opra_input_obi_v5_1_b_tcp_heuristic)

-- Register Siac Opra Input Obi 5.1.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_siac_opra_input_obi_v5_1_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 5.1.b
--   Date: Tuesday, November 17, 2026
--   Specification: OPRA_Pillar_Input_Specification.pdf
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
