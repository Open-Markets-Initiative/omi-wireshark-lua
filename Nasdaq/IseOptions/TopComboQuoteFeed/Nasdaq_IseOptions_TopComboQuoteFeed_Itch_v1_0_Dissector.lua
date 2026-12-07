-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Protocol
local omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0 = Proto("Omi.Nasdaq.IseOptions.TopComboQuoteFeed.Itch.v1.0", "Nasdaq IseOptions TopComboQuoteFeed Itch 1.0")

-- Protocol table
local nasdaq_iseoptions_topcomboquotefeed_itch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Fields
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_cust_size = ProtoField.new("Ask Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.askcustsize", ftypes.UINT32, nil, nil, nil, "Customer quantity on the ask side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_market_size = ProtoField.new("Ask Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.askmarketsize", ftypes.UINT32, nil, nil, nil, "Aggregate market quantity on Ask side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_ntt_market_size = ProtoField.new("Ask Ntt Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.asknttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated NTT Market Size on Ask Size.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_ntt_size = ProtoField.new("Ask Ntt Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.asknttsize", ftypes.UINT32, nil, nil, nil, "Limit Ask size that can’t be traded through.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_price = ProtoField.new("Ask Price", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.askprice", ftypes.DOUBLE, nil, nil, nil, "Best ask price in fixed point format with 6 whole number places followed by 4 decimal digits.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_pro_cust_size = ProtoField.new("Ask Pro Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.askprocustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the ask side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_size = ProtoField.new("Ask Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.asksize", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the ask side being displayed in the options market at the current time.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_cust_size = ProtoField.new("Bid Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidcustsize", ftypes.UINT32, nil, nil, nil, "Customer quantity on the bid side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_market_size = ProtoField.new("Bid Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregate market size on Bid side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_ntt_market_size = ProtoField.new("Bid Ntt Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidnttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated NTT Market Size on Bid Size.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_ntt_size = ProtoField.new("Bid Ntt Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidnttsize", ftypes.UINT32, nil, nil, nil, "Limit Bid size that can’t be traded through.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_price = ProtoField.new("Bid Price", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidprice", ftypes.DOUBLE, nil, nil, nil, "Best bid price in fixed point format with 6 whole number places followed by 4 decimal digits.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_pro_cust_size = ProtoField.new("Bid Pro Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidprocustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_size = ProtoField.new("Bid Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.bidsize", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid side being displayed in the options market at the current time.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_day = ProtoField.new("Current Day", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.currentday", ftypes.UINT8, nil, nil, nil, "The current calendar day, with values 1 to 31 inclusive.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_month = ProtoField.new("Current Month", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.currentmonth", ftypes.UINT8, nil, nil, nil, "The current calendar month, with values 1 to 12 inclusive, January=1, etc.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the strategy on the ISE market.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_year = ProtoField.new("Current Year", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.currentyear", ftypes.UINT16, nil, nil, nil, "The current calendar year (example: 2016).")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.cust_size = ProtoField.new("Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.custsize", ftypes.UINT32, nil, nil, nil, "Customer Quantity on the bid or ask side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.event_code = ProtoField.new("Event Code", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the explicit strike price of the option. Refer to Data Types for field processing notes.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.first = ProtoField.new("First", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.first", ftypes.DOUBLE, nil, nil, nil, "Opening price for the day")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.high = ProtoField.new("High", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.high", ftypes.DOUBLE, nil, nil, nil, "High price for the day.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.last_price = ProtoField.new("Last Price", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.lastprice", ftypes.DOUBLE, nil, nil, nil, "Most recent price.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_id = ProtoField.new("Leg Id", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.legid", ftypes.UINT8, nil, nil, nil, "Leg identifier within this strategy. This is an exchange-assigned 0-based index. E.g. Nth leg has LegId=N-1.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_information = ProtoField.new("Leg Information", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.leginformation", ftypes.STRING)
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.legratio", ftypes.UINT32)
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.low = ProtoField.new("Low", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.low", ftypes.DOUBLE, nil, nil, nil, "Low price for the day.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.market_size = ProtoField.new("Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.marketsize", ftypes.UINT32, nil, nil, nil, "The aggregate market size.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_count = ProtoField.new("Message Count", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_length = ProtoField.new("Message Length", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_type = ProtoField.new("Message Type", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ntt_market_size = ProtoField.new("Ntt Market Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.nttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated NTT Market Size.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ntt_size = ProtoField.new("Ntt Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.nttsize", ftypes.UINT32, nil, nil, nil, "Limit size that can’t be traded through")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy NOTE: Leg field offsets below are an equation, where “n” is the zero based leg number (0, 1, …)")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.open_state = ProtoField.new("Open State", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.openstate", ftypes.STRING, nil, nil, nil, "Reflects the current eligibility for auto execution of the options security in the options market.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.option_id = ProtoField.new("Option Id", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.optionid", ftypes.UINT32, nil, nil, nil, "ISE’s Option ID for this leg, valid for the trading day. The same ID as the corresponding Option in the Options Directory Message. Zero (0) for Stock Leg.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.option_type = ProtoField.new("Option Type", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.optiontype", ftypes.STRING, nil, nil, nil, "Option Type:")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.price = ProtoField.new("Price", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Best bid or ask price in fixed point format with 6 whole number places followed by 4 decimal digits, the side determined by Message Type.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.pro_cust_size = ProtoField.new("Pro Cust Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.procustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid or ask side.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.quote_condition = ProtoField.new("Quote Condition", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.quotecondition", ftypes.STRING, nil, nil, nil, "<space> = regular quote/autox eligible “X” = Pre-Open/Halted")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.session = ProtoField.new("Session", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.side = ProtoField.new("Side", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.side", ftypes.STRING, nil, nil, nil, "Indicates the side of the leg")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.size = ProtoField.new("Size", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.size", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid or ask side being displayed in the options market at the current time.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.source = ProtoField.new("Source", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.source", ftypes.UINT8, nil, nil, nil, "Identifies the source of the Strategy, valid for the trading day")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategyid", ftypes.UINT32, nil, nil, nil, "ISE’s Strategy ID assigned daily, valid while there are any open complex orders for the day")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_type = ProtoField.new("Strategy Type", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategytype", ftypes.STRING, nil, nil, nil, "StrategyType value")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.sub_version = ProtoField.new("Sub Version", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.subversion", ftypes.UINT8, nil, nil, nil, "Sub-version of this interface. Currently set to 0.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.timestamp", ftypes.UINT64, nil, nil, nil, "The time, expressed as the number of nanoseconds after midnight.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.trade_condition = ProtoField.new("Trade Condition", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.tradecondition", ftypes.STRING, nil, nil, nil, "Same value as the Trade Condition sent to OPRA for this trade. To obtain a list of Trade Conditions, refer to the NOTES below.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Symbol for the strategy. All legs in this strategy belong to this Underlying")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.version = ProtoField.new("Version", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.version", ftypes.UINT8, nil, nil, nil, "Version of this interface. Currently set to 1.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.volume = ProtoField.new("Volume", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.volume", ftypes.UINT32, nil, nil, nil, "Total traded quantity.")

-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Framing
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message = ProtoField.new("Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_header = ProtoField.new("Message Header", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.packet = ProtoField.new("Packet", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq IseOptions TopComboQuoteFeed 1.0 Application Messages
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.complex_strategy_directory_message = ProtoField.new("Complex Strategy Directory Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.complexstrategydirectorymessage", ftypes.STRING, nil, nil, nil, "Whenever a complex order is added in the system for an underlying, the order is normalized and results in either the creation of a new complex strategy or is added to an existing strategy. A Complex Strategy Message containing the strategy definition will be sent.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.complex_strategy_ticker_message = ProtoField.new("Complex Strategy Ticker Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.complexstrategytickermessage", ftypes.STRING, nil, nil, nil, "The ticker message is used to send real time trade information")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_ask_update = ProtoField.new("Strategy Best Ask Update", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategybestaskupdate", ftypes.STRING, nil, nil, nil, "The options system will continuously calculate its best offer position for active strategies on the options market during the trading day. Whenever the best ask position changes on one side but not the other side, the options system will send its best ask update via this feed for the affected security")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_bid_and_ask_update = ProtoField.new("Strategy Best Bid And Ask Update", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategybestbidandaskupdate", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate when an strategy has completed the opening process and is now available for auto execution or when the option has closed and is no longer available for auto execution.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_bid_update = ProtoField.new("Strategy Best Bid Update", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategybestbidupdate", ftypes.STRING, nil, nil, nil, "The options system will continuously calculate its best bid position for active strategies on the options market during the trading day. Whenever the best bid position changes on one side but not the other side, the options system will send its best bid update via this feed for the affected security.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_open_closed_message = ProtoField.new("Strategy Open Closed Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategyopenclosedmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate when an strategy has completed the opening process and is now available for auto execution or when the option has closed and is no longer available for auto execution.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_trading_action_message = ProtoField.new("Strategy Trading Action Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.strategytradingactionmessage", ftypes.STRING, nil, nil, nil, "ISE uses this administrative message to indicate the current trading status of a strategy within the ISE Options Market.")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq IseOptions TopComboQuoteFeed 1.0 Session Messages
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Generated Fields
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_information_index = ProtoField.new("Leg Information Index", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.leginformationindex", ftypes.UINT16)
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_index = ProtoField.new("Message Index", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messageindex", ftypes.UINT16)
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.iseoptions.topcomboquotefeed.itch.v1.0.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Show Options
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_headers then
    show.headers = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_headers
  end
  if show.repeating_groups ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_structs then
    show.structs = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_indexes then
    show.indexes = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_sequences then
    show.sequences = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.show_sequences
  end
  if nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format ~= omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.timestamp_format then
    nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.prefs.timestamp_format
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
-- Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Cust Size: Customer quantity on the ask side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size = {}

-- Size: Ask Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.size = 4

-- Parse: Ask Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.parse = TvbRange.uint

-- Display: Ask Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.display = function(value)
  return "Ask Cust Size: "..value
end

-- Dissect: Ask Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Market Size: Aggregate market quantity on Ask side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size = {}

-- Size: Ask Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.size = 4

-- Parse: Ask Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.parse = TvbRange.uint

-- Display: Ask Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.display = function(value)
  return "Ask Market Size: "..value
end

-- Dissect: Ask Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Ntt Market Size: The aggregated NTT Market Size on Ask Size.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size = {}

-- Size: Ask Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.size = 4

-- Parse: Ask Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.parse = TvbRange.uint

-- Display: Ask Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.display = function(value)
  return "Ask Ntt Market Size: "..value
end

-- Dissect: Ask Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_ntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Ntt Size: Limit Ask size that can’t be traded through.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size = {}

-- Size: Ask Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.size = 4

-- Parse: Ask Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.parse = TvbRange.uint

-- Display: Ask Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.display = function(value)
  return "Ask Ntt Size: "..value
end

-- Dissect: Ask Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_ntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price: Best ask price in fixed point format with 6 whole number places followed by 4 decimal
-- digits.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price = {}

-- Size: Ask Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.size = 4

-- Parse: Ask Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.parse = TvbRange.int

-- Display: Ask Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Pro Cust Size: Customer professional quantity on the ask side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size = {}

-- Size: Ask Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.size = 4

-- Parse: Ask Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.parse = TvbRange.uint

-- Display: Ask Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.display = function(value)
  return "Ask Pro Cust Size: "..value
end

-- Dissect: Ask Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size: Aggregated number of contracts on the ask side being displayed in the options market at
-- the current time.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size = {}

-- Size: Ask Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.size = 4

-- Parse: Ask Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.parse = TvbRange.uint

-- Display: Ask Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Cust Size: Customer quantity on the bid side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size = {}

-- Size: Bid Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.size = 4

-- Parse: Bid Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.parse = TvbRange.uint

-- Display: Bid Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.display = function(value)
  return "Bid Cust Size: "..value
end

-- Dissect: Bid Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Market Size: The aggregate market size on Bid side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size = {}

-- Size: Bid Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.size = 4

-- Parse: Bid Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.parse = TvbRange.uint

-- Display: Bid Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.display = function(value)
  return "Bid Market Size: "..value
end

-- Dissect: Bid Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Ntt Market Size: The aggregated NTT Market Size on Bid Size.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size = {}

-- Size: Bid Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.size = 4

-- Parse: Bid Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.parse = TvbRange.uint

-- Display: Bid Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.display = function(value)
  return "Bid Ntt Market Size: "..value
end

-- Dissect: Bid Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_ntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Ntt Size: Limit Bid size that can’t be traded through.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size = {}

-- Size: Bid Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.size = 4

-- Parse: Bid Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.parse = TvbRange.uint

-- Display: Bid Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.display = function(value)
  return "Bid Ntt Size: "..value
end

-- Dissect: Bid Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_ntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Best bid price in fixed point format with 6 whole number places followed by 4 decimal
-- digits.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price = {}

-- Size: Bid Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.size = 4

-- Parse: Bid Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.parse = TvbRange.int

-- Display: Bid Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Pro Cust Size: Customer professional quantity on the bid side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size = {}

-- Size: Bid Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.size = 4

-- Parse: Bid Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.parse = TvbRange.uint

-- Display: Bid Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.display = function(value)
  return "Bid Pro Cust Size: "..value
end

-- Dissect: Bid Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Aggregated number of contracts on the bid side being displayed in the options market at
-- the current time.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size = {}

-- Size: Bid Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.size = 4

-- Parse: Bid Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.parse = TvbRange.uint

-- Display: Bid Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Day: The current calendar day, with values 1 to 31 inclusive.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day = {}

-- Size: Current Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.size = 1

-- Parse: Current Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.parse = TvbRange.uint

-- Display: Current Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.display = function(value)
  return "Current Day: "..value
end

-- Dissect: Current Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Month: The current calendar month, with values 1 to 12 inclusive, January=1, etc.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month = {}

-- Size: Current Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.size = 1

-- Parse: Current Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.parse = TvbRange.uint

-- Display: Current Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.display = function(value)
  return "Current Month: "..value
end

-- Dissect: Current Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the strategy on the ISE market.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state = {}

-- Size: Current Trading State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Trading Resumed (T)",
}

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.display = function(value)
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Year: The current calendar year (example: 2016).

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year = {}

-- Size: Current Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.size = 2

-- Parse: Current Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.parse = TvbRange.uint

-- Display: Current Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.display = function(value)
  return "Current Year: "..value
end

-- Dissect: Current Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.current_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Size: Customer Quantity on the bid or ask side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size = {}

-- Size: Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.size = 4

-- Parse: Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.parse = TvbRange.uint

-- Display: Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.display = function(value)
  return "Cust Size: "..value
end

-- Dissect: Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code = {}

-- Size: Event Code
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.size = 1

-- Parse: Event Code
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.display = function(value)
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the Month of expiration (1-31)

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day = {}

-- Size: Expiration Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.size = 1

-- Parse: Expiration Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month = {}

-- Size: Expiration Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year = {}

-- Size: Expiration Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Denotes the explicit strike price of the option. Refer to Data Types for
-- field processing notes.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.size = 8

-- Parse: Explicit Strike Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.parse = TvbRange.int64

-- Display: Explicit Strike Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Explicit Strike Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First: Opening price for the day

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first = {}

-- Size: First
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.size = 8

-- Parse: First
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.parse = TvbRange.int64

-- Display: First
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.display = function(value)
  return "First: "..value
end

-- Translate: First
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: First
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.first, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High: High price for the day.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high = {}

-- Size: High
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.size = 8

-- Parse: High
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.parse = TvbRange.int64

-- Display: High
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.display = function(value)
  return "High: "..value
end

-- Translate: High
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: High
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.high, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Most recent price.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price = {}

-- Size: Last Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.size = 8

-- Parse: Last Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.parse = TvbRange.int64

-- Display: Last Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id: Leg identifier within this strategy. This is an exchange-assigned 0-based index. E.g. Nth
-- leg has LegId=N-1.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id = {}

-- Size: Leg Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.size = 1

-- Parse: Leg Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.parse = TvbRange.uint

-- Display: Leg Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.display = function(value)
  return "Leg Id: "..value
end

-- Dissect: Leg Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low: Low price for the day.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low = {}

-- Size: Low
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.size = 8

-- Parse: Low
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.parse = TvbRange.int64

-- Display: Low
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.display = function(value)
  return "Low: "..value
end

-- Translate: Low
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Low
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.low, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Size: The aggregate market size.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size = {}

-- Size: Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.size = 4

-- Parse: Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.parse = TvbRange.uint

-- Display: Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.display = function(value)
  return "Market Size: "..value
end

-- Dissect: Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count = {}

-- Size: Message Count
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.size = 2

-- Parse: Message Count
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length = {}

-- Size: Message Length
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.size = 2

-- Parse: Message Length
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type = {}

-- Size: Message Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.size = 1

-- Parse: Message Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Complex Strategy Directory Message (R)",
  ["O"] = "Message Type: Strategy Open Closed Message (O)",
  ["H"] = "Message Type: Strategy Trading Action Message (H)",
  ["C"] = "Message Type: Strategy Best Bid And Ask Update (C)",
  ["D"] = "Message Type: Strategy Best Bid Update (D)",
  ["E"] = "Message Type: Strategy Best Ask Update (E)",
  ["t"] = "Message Type: Complex Strategy Ticker Message (t)",
}

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.display = function(value)
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ntt Market Size: The aggregated NTT Market Size.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size = {}

-- Size: Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.size = 4

-- Parse: Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.parse = TvbRange.uint

-- Display: Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.display = function(value)
  return "Ntt Market Size: "..value
end

-- Dissect: Ntt Market Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ntt Size: Limit size that can’t be traded through

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size = {}

-- Size: Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.size = 4

-- Parse: Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.parse = TvbRange.uint

-- Display: Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.display = function(value)
  return "Ntt Size: "..value
end

-- Dissect: Ntt Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.ntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy NOTE: Leg field offsets below are an equation,
-- where “n” is the zero based leg number (0, 1, …)

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open State: Reflects the current eligibility for auto execution of the options security in the
-- options market.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state = {}

-- Size: Open State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.size = 1

-- Parse: Open State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.parse = TvbRange.string

-- Display: Open State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.labels = {
  ["Y"] = "Open State: Open (Y)",
  ["N"] = "Open State: Closed (N)",
}

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.display = function(value)
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.labels[value] or "Open State: Unknown("..value..")"
end

-- Dissect: Open State
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.open_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: ISE’s Option ID for this leg, valid for the trading day. The same ID as the
-- corresponding Option in the Options Directory Message. Zero (0) for Stock Leg.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id = {}

-- Size: Option Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.size = 4

-- Parse: Option Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Option Type:

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type = {}

-- Size: Option Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.size = 1

-- Parse: Option Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.display = function(value)
  if value == "C" then
    return "Option Type: Call (C)"
  end
  if value == "P" then
    return "Option Type: Put (P)"
  end
  if value == " " then
    return "Option Type: Na (<whitespace>)"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Best bid or ask price in fixed point format with 6 whole number places followed by 4
-- decimal digits, the side determined by Message Type.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price = {}

-- Size: Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.size = 4

-- Parse: Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.parse = TvbRange.int

-- Display: Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.parse(range)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.translate(raw)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pro Cust Size: Customer professional quantity on the bid or ask side.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size = {}

-- Size: Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.size = 4

-- Parse: Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.parse = TvbRange.uint

-- Display: Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.display = function(value)
  return "Pro Cust Size: "..value
end

-- Dissect: Pro Cust Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: <space> = regular quote/autox eligible “X” = Pre-Open/Halted

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition = {}

-- Size: Quote Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.size = 1

-- Parse: Quote Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.display = function(value)
  if value == " " then
    return "Quote Condition: Regular Quote (<whitespace>)"
  end
  if value == "X" then
    return "Quote Condition: Halted (X)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol = {}

-- Size: Security Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.size = 6

-- Display: Security Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number = {}

-- Size: Sequence Number
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session = {}

-- Size: Session
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.size = 10

-- Display: Session
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.size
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

  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Indicates the side of the leg

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side = {}

-- Size: Side
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.size = 1

-- Parse: Side
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.parse = TvbRange.string

-- Display: Side
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.display = function(value)
  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end
  if value == " " then
    return "Side: Hidden (<whitespace>)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Aggregated number of contracts on the bid or ask side being displayed in the options market
-- at the current time.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size = {}

-- Size: Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.size = 4

-- Parse: Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.parse = TvbRange.uint

-- Display: Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Identifies the source of the Strategy, valid for the trading day

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source = {}

-- Size: Source
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.size = 1

-- Parse: Source
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.parse = TvbRange.uint

-- Display: Source
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: ISE’s Strategy ID assigned daily, valid while there are any open complex orders for
-- the day

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id = {}

-- Size: Strategy Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type: StrategyType value

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type = {}

-- Size: Strategy Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.size = 1

-- Parse: Strategy Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.parse = TvbRange.string

-- Display: Strategy Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.labels = {
  ["V"] = "Strategy Type: Vertical Spread (V)",
  ["T"] = "Strategy Type: Time Spread (T)",
  ["D"] = "Strategy Type: Diagonal Spread (D)",
  ["S"] = "Strategy Type: Straddle (S)",
  ["G"] = "Strategy Type: Strangle (G)",
  ["C"] = "Strategy Type: Combo (C)",
  ["R"] = "Strategy Type: Risk Reversal (R)",
  ["A"] = "Strategy Type: Ratio Spread (A)",
  ["U"] = "Strategy Type: Custom (U)",
}

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.display = function(value)
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.labels[value] or "Strategy Type: Unknown("..value..")"
end

-- Dissect: Strategy Type
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Version: Sub-version of this interface. Currently set to 0.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version = {}

-- Size: Sub Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.size = 1

-- Parse: Sub Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.parse = TvbRange.uint

-- Display: Sub Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.display = function(value)
  return "Sub Version: "..value
end

-- Dissect: Sub Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.sub_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: The time, expressed as the number of nanoseconds after midnight.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp = {}

-- Size: Timestamp
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size = 6

-- Parse: Timestamp
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Same value as the Trade Condition sent to OPRA for this trade. To obtain a list
-- of Trade Conditions, refer to the NOTES below.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition = {}

-- Size: Trade Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.size = 1

-- Parse: Trade Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.display = function(value)
  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Symbol for the strategy. All legs in this strategy belong to this
-- Underlying

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of this interface. Currently set to 1.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version = {}

-- Size: Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.size = 1

-- Parse: Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.parse = TvbRange.uint

-- Display: Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Total traded quantity.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume = {}

-- Size: Volume
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.size = 4

-- Parse: Volume
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.parse(range)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq IseOptions TopComboQuoteFeed Itch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Complex Strategy Ticker Message: The ticker message is used to send real time trade information

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message = {}

-- Size: Complex Strategy Ticker Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.size

-- Display: Complex Strategy Ticker Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Ticker Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Last Price: Integer
  index, last_price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.last_price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.volume.dissect(buffer, index, packet, parent)

  -- High: Integer
  index, high = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.high.dissect(buffer, index, packet, parent)

  -- Low: Integer
  index, low = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.low.dissect(buffer, index, packet, parent)

  -- First: Integer
  index, first = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.first.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Strategy Ticker Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.complex_strategy_ticker_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Best Ask Update: The options system will continuously calculate its best offer position
-- for active strategies on the options market during the trading day. Whenever the best ask
-- position changes on one side but not the other side, the options system will send its best ask
-- update via this feed for the affected security

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update = {}

-- Size: Strategy Best Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.size

-- Display: Strategy Best Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.dissect(buffer, index, packet, parent)

  -- Cust Size: Integer
  index, cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.dissect(buffer, index, packet, parent)

  -- Pro Cust Size: Integer
  index, pro_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.dissect(buffer, index, packet, parent)

  -- Ntt Size: Integer
  index, ntt_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.dissect(buffer, index, packet, parent)

  -- Market Size: Integer
  index, market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.dissect(buffer, index, packet, parent)

  -- Ntt Market Size: Integer
  index, ntt_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_ask_update, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Best Bid Update: The options system will continuously calculate its best bid position
-- for active strategies on the options market during the trading day. Whenever the best bid
-- position changes on one side but not the other side, the options system will send its best bid
-- update via this feed for the affected security.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update = {}

-- Size: Strategy Best Bid Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.size

-- Display: Strategy Best Bid Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Bid Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.size.dissect(buffer, index, packet, parent)

  -- Cust Size: Integer
  index, cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.cust_size.dissect(buffer, index, packet, parent)

  -- Pro Cust Size: Integer
  index, pro_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.pro_cust_size.dissect(buffer, index, packet, parent)

  -- Ntt Size: Integer
  index, ntt_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_size.dissect(buffer, index, packet, parent)

  -- Market Size: Integer
  index, market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.market_size.dissect(buffer, index, packet, parent)

  -- Ntt Market Size: Integer
  index, ntt_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Bid Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_bid_update, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Best Bid And Ask Update: The options system uses this administrative message to indicate
-- when an strategy has completed the opening process and is now available for auto execution or
-- when the option has closed and is no longer available for auto execution.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update = {}

-- Size: Strategy Best Bid And Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.size

-- Display: Strategy Best Bid And Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Bid And Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Price: Integer
  index, bid_price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Cust Size: Integer
  index, bid_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_cust_size.dissect(buffer, index, packet, parent)

  -- Bid Pro Cust Size: Integer
  index, bid_pro_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_pro_cust_size.dissect(buffer, index, packet, parent)

  -- Bid Ntt Size: Integer
  index, bid_ntt_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_size.dissect(buffer, index, packet, parent)

  -- Bid Market Size: Integer
  index, bid_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_market_size.dissect(buffer, index, packet, parent)

  -- Bid Ntt Market Size: Integer
  index, bid_ntt_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.bid_ntt_market_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Integer
  index, ask_price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_size.dissect(buffer, index, packet, parent)

  -- Ask Cust Size: Integer
  index, ask_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_cust_size.dissect(buffer, index, packet, parent)

  -- Ask Pro Cust Size: Integer
  index, ask_pro_cust_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_pro_cust_size.dissect(buffer, index, packet, parent)

  -- Ask Ntt Size: Integer
  index, ask_ntt_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_size.dissect(buffer, index, packet, parent)

  -- Ask Market Size: Integer
  index, ask_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_market_size.dissect(buffer, index, packet, parent)

  -- Ask Ntt Market Size: Integer
  index, ask_ntt_market_size = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.ask_ntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Bid And Ask Update
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_best_bid_and_ask_update, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Trading Action Message: ISE uses this administrative message to indicate the current
-- trading status of a strategy within the ISE Options Market.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message = {}

-- Size: Strategy Trading Action Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.size

-- Display: Strategy Trading Action Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Trading Action Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Trading Action Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_trading_action_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Open Closed Message: The options system uses this administrative message to indicate
-- when an strategy has completed the opening process and is now available for auto execution or
-- when the option has closed and is no longer available for auto execution.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message = {}

-- Size: Strategy Open Closed Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.size

-- Display: Strategy Open Closed Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Open Closed Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Open State: Alpha
  index, open_state = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.open_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Open Closed Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.strategy_open_closed_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Information

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information = {}

-- Size: Leg Information
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.size

-- Display: Leg Information
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Information
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.fields = function(buffer, offset, packet, parent, leg_information_index)
  local index = offset

  -- Implicit Leg Information Index
  if leg_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_information_index, leg_information_index)
    tree.set_generated(iteration)
  end

  -- Option Id: Integer
  index, option_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_id.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: Integer
  index, expiration_day = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.expiration_day.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.option_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Information
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.dissect = function(buffer, offset, packet, parent, leg_information_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.leg_information, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Directory Message: Whenever a complex order is added in the system for an
-- underlying, the order is normalized and results in either the creation of a new complex strategy
-- or is added to an existing strategy. A Complex Strategy Message containing the strategy
-- definition will be sent.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message = {}

-- Calculate size of: Complex Strategy Directory Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.size

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.size

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.size

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.size

  index = index + nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.size

  -- Calculate field size from count
  local leg_information_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_information_count * 28

  return index
end

-- Display: Complex Strategy Directory Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Directory Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Type: Alpha
  index, strategy_type = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_type.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Information
  for leg_information_index = 1, number_of_legs do
    index, leg_information = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.leg_information.dissect(buffer, index, packet, parent, leg_information_index)
  end

  return index
end

-- Dissect: Complex Strategy Directory Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.complex_strategy_directory_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message = {}

-- Size: System Event Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.size

-- Display: System Event Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.event_code.dissect(buffer, index, packet, parent)

  -- Current Year: Integer
  index, current_year = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_year.dissect(buffer, index, packet, parent)

  -- Current Month: Integer
  index, current_month = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_month.dissect(buffer, index, packet, parent)

  -- Current Day: Integer
  index, current_day = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.current_day.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.version.dissect(buffer, index, packet, parent)

  -- Sub Version: Integer
  index, sub_version = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sub_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.payload = {}

-- Dispatch: Payload
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.payload.dispatch = {
  ["S"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.system_event_message.dissect,
  ["R"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_directory_message.dissect,
  ["O"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_open_closed_message.dissect,
  ["H"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_trading_action_message.dissect,
  ["C"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_and_ask_update.dissect,
  ["D"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_bid_update.dissect,
  ["E"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.strategy_best_ask_update.dissect,
  ["t"] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.complex_strategy_ticker_message.dissect,
}

-- Dissect: Payload
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header = {}

-- Size: Message Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.size

-- Display: Message Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 8 values
  index, message_type = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_header, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message = {}

-- Read runtime size of: Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message_sequence_number, UInt64.new(nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 8 branches
  index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.message, buffer(offset, 0))
    local current = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.end_of_session = {}

-- Display: End Of Session
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.heartbeat = {}

-- Display: Heartbeat
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.messages = {}

-- Dispatch: Messages
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.messages.dispatch = {
  [0] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.heartbeat.dissect,
  [65535] = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header = {}

-- Size: Packet Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.size =
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.size + 
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.size

-- Display: Packet Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet = {}

-- Verify required size of Udp packet
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.size
end

-- Dissect Packet
nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.init()
end

-- Dissector for Nasdaq IseOptions TopComboQuoteFeed Itch 1.0
function omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0, buffer(), omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.description, "("..buffer:len().." Bytes)")
  return nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 (Udp)
local function omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0
  omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq IseOptions TopComboQuoteFeed Itch 1.0
omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0:register_heuristic("udp", omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0_udp_heuristic)

-- Register Nasdaq IseOptions TopComboQuoteFeed Itch 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_iseoptions_topcomboquotefeed_itch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.0
--   Date: Wednesday, August 23, 2017
--   Specification: ISE GEMX MRX Top Combo Quote Feed.pdf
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
