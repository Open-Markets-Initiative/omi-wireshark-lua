-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Protocol
local omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a = Proto("Omi.Miax.OnyxFutures.DepthOfMarketRetransmission.SesM.v1.3.a", "Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a")

-- Protocol table
local miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Fields
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.aggressor_side = ProtoField.new("Aggressor Side", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.aggressorside", ftypes.STRING, nil, nil, nil, "Side of the trade that was the Aggressor:")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.anticipated_opening_price = ProtoField.new("Anticipated Opening Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.anticipatedopeningprice", ftypes.DOUBLE)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.application_protocol = ProtoField.new("Application Protocol", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.applicationprotocol", ftypes.STRING, nil, nil, nil, "Miax Application Protocol")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.buy_order_id = ProtoField.new("Buy Order Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.buyorderid", ftypes.UINT64, nil, nil, nil, "Provided in the Add Order message")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_trade_id = ProtoField.new("Complex Trade Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.complextradeid", ftypes.UINT64, nil, nil, nil, "For Trade Type")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.computer_id = ProtoField.new("Computer Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.computerid", ftypes.STRING, nil, nil, nil, "issued by MIAX Futures Exchange during initial setup")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.contract_date = ProtoField.new("Contract Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.contractdate", ftypes.UINT32, nil, nil, nil, "The Contract Date will be assigned to each Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.correction_number = ProtoField.new("Correction Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.currency = ProtoField.new("Currency", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.currency", ftypes.STRING, nil, nil, nil, "The currency in which all Futures Instruments of the Futures Product will trade")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.deprecated_instrument_leg = ProtoField.new("Deprecated Instrument Leg", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.deprecatedinstrumentleg", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.do_m_version = ProtoField.new("Do M Version", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.domversion", ftypes.STRING, nil, nil, nil, "e.g.: DoM1.0")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.end_of_refresh = ProtoField.new("End Of Refresh", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.endofrefresh", ftypes.STRING, nil, nil, nil, "Sent when the refresh of the requested message type is complete")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.exchange = ProtoField.new("Exchange", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.exchange", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_delivery_date = ProtoField.new("First Delivery Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.firstdeliverydate", ftypes.UINT16, nil, nil, nil, "First Delivery Date will be the first business day of the month of the Maturity Date of the Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_notice_date = ProtoField.new("First Notice Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.firstnoticedate", ftypes.UINT16, nil, nil, nil, "Last business date of the month preceding the month of the Maturity Date of the Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_trade_date = ProtoField.new("First Trade Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.firsttradedate", ftypes.UINT16, nil, nil, nil, "First Trade Date will be the Trading Date that the Simple Instrument is initially made available for Trading on MIAX Futures Onyx")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.high_limit_price = ProtoField.new("High Limit Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.highlimitprice", ftypes.DOUBLE, nil, nil, nil, "The Upper Band of the Daily Trading Limit of a Futures Product")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "the highest sequence number that the server currently has for the client")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id = ProtoField.new("Instrument Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentid", ftypes.UINT32, nil, nil, nil, "Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id_formerly_known_as_strategy_id = ProtoField.new("Instrument Id Formerly Known As Strategy Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentidformerlyknownasstrategyid", ftypes.UINT32, nil, nil, nil, "Unique ID assigned by MIAX Futures Onyx for a Complex instrument and is permanent for the life of an instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id_source = ProtoField.new("Instrument Id Source", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentidsource", ftypes.STRING, nil, nil, nil, "Indicates whether the Instrument ID has been assigned by the exchange or from an external industry source")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_leg = ProtoField.new("Instrument Leg", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentleg", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_listing_status = ProtoField.new("Instrument Listing Status", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentlistingstatus", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_type = ProtoField.new("Instrument Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumenttype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_delivery_date = ProtoField.new("Last Delivery Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.lastdeliverydate", ftypes.UINT16, nil, nil, nil, "Last Delivery Date will be the seventh business day following the Last Trading Date of the Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_notice_date = ProtoField.new("Last Notice Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.lastnoticedate", ftypes.UINT16, nil, nil, nil, "Last Notice Date will be the business day preceding the Last Delivery Date of the Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_trade_date = ProtoField.new("Last Trade Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.lasttradedate", ftypes.UINT16, nil, nil, nil, "Last Trade Date will be the Maturity Date of the Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.leg_ratio_and_side = ProtoField.new("Leg Ratio And Side", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.legratioandside", ftypes.INT32, nil, nil, nil, "Leg ratio for the specified instrument Positive indicates Buy Negative indicates Sell")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_request = ProtoField.new("Login Request", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client must send a Login request packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_response = ProtoField.new("Login Response", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response a Login request packet from the client")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_status = ProtoField.new("Login Status", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.loginstatus", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_reason = ProtoField.new("Logout Reason", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.logoutreason", ftypes.STRING, nil, nil, nil, "Logout Request Reason")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_request = ProtoField.new("Logout Request", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_text = ProtoField.new("Logout Text", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.low_limit_price = ProtoField.new("Low Limit Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.lowlimitprice", ftypes.DOUBLE, nil, nil, nil, "The Lower Band of the Daily Trading Limit of a Futures Product")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.market_state = ProtoField.new("Market State", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.marketstate", ftypes.UINT8, nil, nil, nil, "1 - Pre-Opening 2 - Extended 1 Trading Session 3 - Regular Trading Session 4 - Extended 2 Trading Session")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.match_algorithm = ProtoField.new("Match Algorithm", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.matchalgorithm", ftypes.STRING, nil, nil, nil, "The allocation model used by the MIAX Futures Onyx Trading Platform for the Product")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.maturity_date = ProtoField.new("Maturity Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.maturitydate", ftypes.UINT16, nil, nil, nil, "Maturity Date is the expiration date of a Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.maximum_size = ProtoField.new("Maximum Size", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.maximumsize", ftypes.UINT32, nil, nil, nil, "Maximum Order Size")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.message_type = ProtoField.new("Message Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.minimum_size = ProtoField.new("Minimum Size", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.minimumsize", ftypes.UINT32, nil, nil, nil, "Minimum Order Size")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of strategy legs")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.open_interest_quantity = ProtoField.new("Open Interest Quantity", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.openinterestquantity", ftypes.UINT32, nil, nil, nil, "The amount of aggregate open contracts in a Simple Instrument")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.opening_match_quantity = ProtoField.new("Opening Match Quantity", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.openingmatchquantity", ftypes.UINT32, nil, nil, nil, "Opening Matched Quantity")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_expiration_type = ProtoField.new("Option Expiration Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.optionexpirationtype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_strike_currency = ProtoField.new("Option Strike Currency", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.optionstrikecurrency", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_strike_price = ProtoField.new("Option Strike Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.optionstrikeprice", ftypes.DOUBLE, nil, nil, nil, "NULL when Instrument Type not equal to")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_type = ProtoField.new("Option Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.optiontype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_id = ProtoField.new("Order Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.orderid", ftypes.UINT64, nil, nil, nil, "Matching engine assigned Order ID")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_side = ProtoField.new("Order Side", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.orderside", ftypes.STRING, nil, nil, nil, "Side of order")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_type = ProtoField.new("Order Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.ordertype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.price = ProtoField.new("Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.price", ftypes.DOUBLE, nil, nil, nil, "Order price")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.product_group_code_alphanumeric_13 = ProtoField.new("Product Group Code Alphanumeric 13", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.productgroupcodealphanumeric13", ftypes.STRING, nil, nil, nil, "Product Group Code: e.g.: MWE for Hard Red Spring Wheat Standard Deliverable (5000 Bushels) Cross Product Spread example: XXX-YYY")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.product_group_code_alphanumeric_6 = ProtoField.new("Product Group Code Alphanumeric 6", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.productgroupcodealphanumeric6", ftypes.STRING, nil, nil, nil, "Product Group Code: e.g.: MWE for Hard Red Spring Wheat Standard Deliverable (5000 Bushels)")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_message_type = ProtoField.new("Refresh Message Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.refreshmessagetype", ftypes.STRING, nil, nil, nil, "Category of data being refreshed")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_request = ProtoField.new("Refresh Request", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.refreshrequest", ftypes.STRING, nil, nil, nil, "Firms request a last value refresh of market data and status information")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_response = ProtoField.new("Refresh Response", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.refreshresponse", ftypes.STRING, nil, nil, nil, "One refreshed application message, replayed in response to a refresh request")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_type = ProtoField.new("Refresh Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.refreshtype", ftypes.STRING, nil, nil, nil, "Request or response type of this unsequenced packet")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.requested_session = ProtoField.new("Requested Session", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_3 = ProtoField.new("Reserved 3", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved3", ftypes.BYTES, nil, nil, nil, "Currently reserved for future use")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_32 = ProtoField.new("Reserved 32", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved32", ftypes.BYTES, nil, nil, nil, "Currently reserved for future use")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_4 = ProtoField.new("Reserved 4", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved4", ftypes.BYTES, nil, nil, nil, "Previously was Maturity Month-Year field; replaced by the Maturity Date field below")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_6 = ProtoField.new("Reserved 6", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved6", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_64 = ProtoField.new("Reserved 64", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.reserved64", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sell_order_id = ProtoField.new("Sell Order Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sellorderid", ftypes.UINT64, nil, nil, nil, "Provided in the Add Order message")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sequencenumber", ftypes.UINT64, nil, nil, nil, "Original sequence number from the live feed")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "Gap fill replay of a sequenced packet from the live feed, carrying one application message")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_version = ProtoField.new("Sesm Version", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmversion", ftypes.STRING, nil, nil, nil, "SesM protocol version: 1.0 (right padded with spaces)")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.session_id = ProtoField.new("Session Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sessionid", ftypes.UINT8, nil, nil, nil, "Current trading session identifier")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_currency = ProtoField.new("Settlement Currency", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.settlementcurrency", ftypes.STRING, nil, nil, nil, "The Currency in which the Product settles")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price = ProtoField.new("Settlement Price", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.settlementprice", ftypes.DOUBLE, nil, nil, nil, "The previous day")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_type = ProtoField.new("Settlement Price Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.settlementpricetype", ftypes.STRING, nil, nil, nil, "Daily or Final Settlement Price Indicator")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_type_calc_method = ProtoField.new("Settlement Price Type Calc Method", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.settlementpricetypecalcmethod", ftypes.STRING, nil, nil, nil, "Actual or Theoretical Settlement Price Indicator")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.size = ProtoField.new("Size", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.size", ftypes.UINT32, nil, nil, nil, "Open order size")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.size_flags = ProtoField.new("Size Flags", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sizeflags", ftypes.UINT32, nil, nil, nil, "Open order size after this modify")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.spread_type = ProtoField.new("Spread Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.spreadtype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.system_status = ProtoField.new("System Status", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.systemstatus", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.tick = ProtoField.new("Tick", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tick", ftypes.DOUBLE, nil, nil, nil, "Order Entry Price Tick of the Product")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.timestamp_utc = ProtoField.new("Timestamp", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Matching Engine time")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Matching Engine time")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.total_volume = ProtoField.new("Total Volume", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.totalvolume", ftypes.UINT32, nil, nil, nil, "The aggregate amount of volume that has traded from the prior Trading Day")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_date = ProtoField.new("Trade Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradedate", ftypes.UINT16)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradeid", ftypes.UINT64, nil, nil, nil, "Unique ID assigned by the Matching Engine")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_type = ProtoField.new("Trade Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradetype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_collar_variation = ProtoField.new("Trading Collar Variation", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradingcollarvariation", ftypes.DOUBLE, nil, nil, nil, "The Dollar Value or Percentage Value used in the calculation of the Trading Collar")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_collar_variation_type = ProtoField.new("Trading Collar Variation Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradingcollarvariationtype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_status = ProtoField.new("Trading Status", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradingstatus", ftypes.UINT8, nil, nil, nil, "1 - Pre-Open 2 - Opening Freeze 3 - Trading 4 - Halt 5 - Operational Halt 6 - Closed")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_alphanumeric_4 = ProtoField.new("Underlying Asset Alphanumeric 4", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.underlyingassetalphanumeric4", ftypes.STRING, nil, nil, nil, "Underlying Asset Code")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_alphanumeric_9 = ProtoField.new("Underlying Asset Alphanumeric 9", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.underlyingassetalphanumeric9", ftypes.STRING, nil, nil, nil, "Underlying Asset Code")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_type = ProtoField.new("Underlying Asset Type", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.underlyingassettype", ftypes.STRING, nil, nil, nil, "Underlying Asset Type of this instrument:")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_future_instrument_id = ProtoField.new("Underlying Future Instrument Id", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.underlyingfutureinstrumentid", ftypes.UINT32, nil, nil, nil, "The Instrument ID of the Futures Instrument that is the Underlying Asset of the Options on Futures , TAS, or BTIC, Instrument Value of 0 when Instrument Type is")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.unitofmeasure", ftypes.STRING, nil, nil, nil, "Individual unit of the Deliverable of the Underlying Asset associated with the Futures Contract")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unit_of_measure_quantity = ProtoField.new("Unit Of Measure Quantity", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.unitofmeasurequantity", ftypes.UINT32, nil, nil, nil, "The quantity of the Underlying Asset that is required for the Deliverable associated with the Futures Contract")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Carries the Last Value Refresh request, response and completion messages of the retransmission interface")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.username = ProtoField.new("Username", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.username", ftypes.STRING, nil, nil, nil, "issued by MIAX Futures Exchange during initial setup")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.valuation_date = ProtoField.new("Valuation Date", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.valuationdate", ftypes.UINT16, nil, nil, nil, "The date that the Final Settlement Price will be calculated for purposes of Simple Instrument expiration")

-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Framing
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.packet = ProtoField.new("Packet", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.packet", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmpacketheader", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmtcppacket", ftypes.STRING)

-- Miax OnyxFutures DepthOfMarketRetransmission 1.3.a Application Messages
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.add_order_message = ProtoField.new("Add Order Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.addordermessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.anticipated_opening_price_message = ProtoField.new("Anticipated Opening Price Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.anticipatedopeningpricemessage", ftypes.STRING, nil, nil, nil, "Anticipated Opening Price")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_instrument_definition_deprecated_message = ProtoField.new("Complex Instrument Definition Deprecated Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.complexinstrumentdefinitiondeprecatedmessage", ftypes.STRING, nil, nil, nil, "Complex Instrument Definition (deprecated)")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_instrument_definition_message = ProtoField.new("Complex Instrument Definition Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.complexinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "Complex Instrument Definition")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.delete_order_message = ProtoField.new("Delete Order Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.deleteordermessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_clear_message = ProtoField.new("Instrument Clear Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentclearmessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_trading_status_notification_message = ProtoField.new("Instrument Trading Status Notification Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumenttradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "Instrument Trading Status Notification")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.modify_order_message = ProtoField.new("Modify Order Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.modifyordermessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.open_interest_update_message = ProtoField.new("Open Interest Update Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.openinterestupdatemessage", ftypes.STRING, nil, nil, nil, "Open Interest Update")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_execution_message = ProtoField.new("Order Execution Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.orderexecutionmessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_update_message = ProtoField.new("Settlement Price Update Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.settlementpriceupdatemessage", ftypes.STRING, nil, nil, nil, "Settlement Price Update")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.simple_instrument_definition_message = ProtoField.new("Simple Instrument Definition Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.simpleinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "Simple Instrument Definition")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.system_state_message = ProtoField.new("System State Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.systemstatemessage", ftypes.STRING, nil, nil, nil, "System State")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.total_volume_update_message = ProtoField.new("Total Volume Update Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.totalvolumeupdatemessage", ftypes.STRING, nil, nil, nil, "Total Volume Update")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.tradecancelmessage", ftypes.STRING)

-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Generated Fields
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.deprecated_instrument_leg_index = ProtoField.new("Deprecated Instrument Leg Index", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.deprecatedinstrumentlegindex", ftypes.UINT16)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_leg_index = ProtoField.new("Instrument Leg Index", "miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.instrumentlegindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.undecoded = ProtoExpert.new("miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.trailing_bytes = ProtoExpert.new("miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.onyxfutures.depthofmarketretransmission.sesm.v1.3.a.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Show Options
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_headers then
    show.headers = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_padding then
    show.padding = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_repeating_groups
  end
  if show.structs ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_structs then
    show.structs = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_indexes then
    show.indexes = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.show_indexes
  end
  if miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp_format ~= omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.timestamp_format then
    miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp_format = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side: Side of the trade that was the Aggressor:

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side = {}

-- Size: Aggressor Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.size = 1

-- Parse: Aggressor Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.parse = TvbRange.string

-- Display: Aggressor Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.labels = {
  ["B"] = "Aggressor Side: Buy Side (B)",
  ["S"] = "Aggressor Side: Sell Side (S)",
  ["N"] = "Aggressor Side: Not Applicable (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.labels[value] or "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Anticipated Opening Price

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price = {}

-- Size: Anticipated Opening Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.size = 8

-- Parse: Anticipated Opening Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.parse = TvbRange.le_int64

-- Display: Anticipated Opening Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return "Anticipated Opening Price: No Opening Price"
  end

  return "Anticipated Opening Price: "..value
end

-- Translate: Anticipated Opening Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Anticipated Opening Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.anticipated_opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Protocol: Miax Application Protocol

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol = {}

-- Size: Application Protocol
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.size = 8

-- Parse: Application Protocol
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.parse = TvbRange.string

-- Display: Application Protocol
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.application_protocol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Order Id: Provided in the Add Order message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id = {}

-- Size: Buy Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.size = 8

-- Parse: Buy Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.parse = TvbRange.le_uint64

-- Display: Buy Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.display = function(value)
  return "Buy Order Id: "..value
end

-- Dissect: Buy Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Trade Id: For Trade Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id = {}

-- Size: Complex Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.size = 8

-- Parse: Complex Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.parse = TvbRange.le_uint64

-- Display: Complex Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.display = function(value)
  return "Complex Trade Id: "..value
end

-- Dissect: Complex Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Computer Id: issued by MIAX Futures Exchange during initial setup

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id = {}

-- Size: Computer Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.size = 8

-- Display: Computer Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.computer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Date: The Contract Date will be assigned to each Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date = {}

-- Size: Contract Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.size = 4

-- Parse: Contract Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.parse = TvbRange.le_uint

-- Display: Contract Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.display = function(value)
  return "Contract Date: "..value
end

-- Dissect: Contract Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.contract_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number = {}

-- Size: Correction Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.size = 1

-- Parse: Correction Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: The currency in which all Futures Instruments of the Futures Product will trade

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency = {}

-- Size: Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.size = 1

-- Parse: Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.parse = TvbRange.string

-- Display: Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.labels = {
  ["U"] = "Currency: Usd (U)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Do M Version: e.g.: DoM1.0

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version = {}

-- Size: Do M Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.size = 8

-- Display: Do M Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.display = function(value)
  return "Do M Version: "..value
end

-- Dissect: Do M Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.do_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number = {}

-- Size: End Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange = {}

-- Size: Exchange
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.size = 4

-- Display: Exchange
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.labels = {
  ["XMGE"] = "Exchange: Miax Futures Exchange Commodities (XMGE)",
  ["XMFE"] = "Exchange: Miax Futures Exchange Financials (XMFE)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.labels[value] or "Exchange: Unknown("..value..")"
end

-- Dissect: Exchange
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Delivery Date: First Delivery Date will be the first business day of the month of the
-- Maturity Date of the Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date = {}

-- Size: First Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.size = 2

-- Parse: First Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.parse = TvbRange.le_uint

-- Display: First Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.display = function(value)
  return string.format("First Delivery Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_delivery_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Notice Date: Last business date of the month preceding the month of the Maturity Date of
-- the Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date = {}

-- Size: First Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.size = 2

-- Parse: First Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.parse = TvbRange.le_uint

-- Display: First Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.display = function(value)
  return string.format("First Notice Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_notice_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trade Date: First Trade Date will be the Trading Date that the Simple Instrument is
-- initially made available for Trading on MIAX Futures Onyx

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date = {}

-- Size: First Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.size = 2

-- Parse: First Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.parse = TvbRange.le_uint

-- Display: First Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.display = function(value)
  return string.format("First Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.first_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Price: The Upper Band of the Daily Trading Limit of a Futures Product

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price = {}

-- Size: High Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.size = 8

-- Parse: High Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return "High Limit Price: No Limit"
  end

  return "High Limit Price: "..value
end

-- Translate: High Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Highest Sequence Number: the highest sequence number that the server currently has for the client

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is
-- permanent for the life of a Simple instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id = {}

-- Size: Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size = 4

-- Parse: Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id Formerly Known As Strategy Id: Unique ID assigned by MIAX Futures Onyx for a
-- Complex instrument and is permanent for the life of an instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id = {}

-- Size: Instrument Id Formerly Known As Strategy Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.size = 4

-- Parse: Instrument Id Formerly Known As Strategy Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.parse = TvbRange.le_uint

-- Display: Instrument Id Formerly Known As Strategy Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.display = function(value)
  return "Instrument Id Formerly Known As Strategy Id: "..value
end

-- Dissect: Instrument Id Formerly Known As Strategy Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id_formerly_known_as_strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id Source: Indicates whether the Instrument ID has been assigned by the exchange or
-- from an external industry source

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source = {}

-- Size: Instrument Id Source
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.size = 1

-- Parse: Instrument Id Source
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.parse = TvbRange.string

-- Display: Instrument Id Source
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.labels = {
  ["E"] = "Instrument Id Source: Exchange (E)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.labels[value] or "Instrument Id Source: Unknown("..value..")"
end

-- Dissect: Instrument Id Source
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Listing Status

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status = {}

-- Size: Instrument Listing Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.size = 1

-- Parse: Instrument Listing Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.parse = TvbRange.string

-- Display: Instrument Listing Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.labels = {
  ["A"] = "Instrument Listing Status: Active (A)",
  ["I"] = "Instrument Listing Status: Inactive (I)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.labels[value] or "Instrument Listing Status: Unknown("..value..")"
end

-- Dissect: Instrument Listing Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_listing_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type = {}

-- Size: Instrument Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size = 1

-- Parse: Instrument Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.labels = {
  ["F"] = "Instrument Type: Futures (F)",
  ["O"] = "Instrument Type: Options On Futures (O)",
  ["T"] = "Instrument Type: Trade At Settlement Tas (T)",
  ["B"] = "Instrument Type: Basis Trade At Index Close Btic (B)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Delivery Date: Last Delivery Date will be the seventh business day following the Last
-- Trading Date of the Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date = {}

-- Size: Last Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.size = 2

-- Parse: Last Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.parse = TvbRange.le_uint

-- Display: Last Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.display = function(value)
  return string.format("Last Delivery Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Delivery Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_delivery_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Notice Date: Last Notice Date will be the business day preceding the Last Delivery Date of
-- the Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date = {}

-- Size: Last Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.size = 2

-- Parse: Last Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.parse = TvbRange.le_uint

-- Display: Last Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.display = function(value)
  return string.format("Last Notice Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Notice Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_notice_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Date: Last Trade Date will be the Maturity Date of the Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date = {}

-- Size: Last Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.size = 2

-- Parse: Last Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.parse = TvbRange.le_uint

-- Display: Last Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.display = function(value)
  return string.format("Last Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.last_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio And Side: Leg ratio for the specified instrument Positive indicates Buy Negative
-- indicates Sell

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side = {}

-- Size: Leg Ratio And Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.size = 4

-- Parse: Leg Ratio And Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.parse = TvbRange.le_int

-- Display: Leg Ratio And Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.display = function(value)
  return "Leg Ratio And Side: "..value
end

-- Dissect: Leg Ratio And Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.leg_ratio_and_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status = {}

-- Size: Login Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.size = 1

-- Parse: Login Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.parse = TvbRange.string

-- Display: Login Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.display = function(value)
  if value == " " then
    return "Login Status: Successful (<whitespace>)"
  end
  if value == "X" then
    return "Login Status: Rejected (X)"
  end
  if value == "S" then
    return "Login Status: Requested Session Is Not Available (S)"
  end
  if value == "N" then
    return "Login Status: Invalid Start Sequence Number Requested (N)"
  end
  if value == "I" then
    return "Login Status: Incompatible Session Protocol Version (I)"
  end
  if value == "A" then
    return "Login Status: Incompatible Application Protocol Version (A)"
  end
  if value == "L" then
    return "Login Status: Request Rejected Because Client Already Logged In (L)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: Logout Request Reason

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason = {}

-- Size: Logout Reason
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.size = 1

-- Parse: Logout Reason
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.display = function(value)
  if value == " " then
    return "Logout Reason: Graceful Logout (<whitespace>)"
  end
  if value == "B" then
    return "Logout Reason: Bad Packet (B)"
  end
  if value == "L" then
    return "Logout Reason: Timed Out (L)"
  end
  if value == "A" then
    return "Logout Reason: Application Terminating Connection (A)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text: Free form human readable text

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text = {}

-- Display: Logout Text
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Low Limit Price: The Lower Band of the Daily Trading Limit of a Futures Product

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price = {}

-- Size: Low Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.size = 8

-- Parse: Low Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x589C0001, 0xF21F494C) then
    return "Low Limit Price: No Limit"
  end

  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x589C0001, 0xF21F494C) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low Limit Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State: 1 - Pre-Opening 2 - Extended 1 Trading Session 3 - Regular Trading Session 4 -
-- Extended 2 Trading Session

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state = {}

-- Size: Market State
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.size = 1

-- Parse: Market State
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.parse = TvbRange.uint

-- Display: Market State
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.labels = {
  [1] = "Market State: Pre Opening (1)",
  [2] = "Market State: Extended 1 Trading Session (2)",
  [3] = "Market State: Regular Trading Session (3)",
  [4] = "Market State: Extended 2 Trading Session (4)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Algorithm: The allocation model used by the MIAX Futures Onyx Trading Platform for the
-- Product

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm = {}

-- Size: Match Algorithm
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.size = 1

-- Parse: Match Algorithm
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.parse = TvbRange.string

-- Display: Match Algorithm
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.labels = {
  ["P"] = "Match Algorithm: Price Time (P)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.labels[value] or "Match Algorithm: Unknown("..value..")"
end

-- Dissect: Match Algorithm
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.match_algorithm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Maturity Date is the expiration date of a Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date = {}

-- Size: Maturity Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.size = 2

-- Parse: Maturity Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.display = function(value)
  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Size: Maximum Order Size

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size = {}

-- Size: Maximum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.size = 4

-- Parse: Maximum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.parse = TvbRange.le_uint

-- Display: Maximum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.display = function(value)
  return "Maximum Size: "..value
end

-- Dissect: Maximum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.maximum_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type = {}

-- Size: Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.size = 1

-- Parse: Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.parse = TvbRange.uint

-- Display: Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.labels = {
  [1] = "Message Type: Simple Instrument Definition Message (1)",
  [17] = "Message Type: Complex Instrument Definition Message (17)",
  [2] = "Message Type: Complex Instrument Definition Deprecated Message (2)",
  [3] = "Message Type: System State Message (3)",
  [4] = "Message Type: Instrument Trading Status Notification Message (4)",
  [5] = "Message Type: Anticipated Opening Price Message (5)",
  [6] = "Message Type: Settlement Price Update Message (6)",
  [7] = "Message Type: Open Interest Update Message (7)",
  [8] = "Message Type: Total Volume Update Message (8)",
  [9] = "Message Type: Instrument Clear Message (9)",
  [10] = "Message Type: Add Order Message (10)",
  [11] = "Message Type: Modify Order Message (11)",
  [12] = "Message Type: Delete Order Message (12)",
  [13] = "Message Type: Order Execution Message (13)",
  [14] = "Message Type: Trade Cancel Message (14)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Size: Minimum Order Size

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size = {}

-- Size: Minimum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.size = 4

-- Parse: Minimum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.parse = TvbRange.le_uint

-- Display: Minimum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.display = function(value)
  return "Minimum Size: "..value
end

-- Dissect: Minimum Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.minimum_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of strategy legs

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs = {}

-- Size: Number Of Legs
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Quantity: The amount of aggregate open contracts in a Simple Instrument

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity = {}

-- Size: Open Interest Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.size = 4

-- Parse: Open Interest Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.parse = TvbRange.le_uint

-- Display: Open Interest Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.display = function(value)
  return "Open Interest Quantity: "..value
end

-- Dissect: Open Interest Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.open_interest_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Match Quantity: Opening Matched Quantity

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity = {}

-- Size: Opening Match Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.size = 4

-- Parse: Opening Match Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.parse = TvbRange.le_uint

-- Display: Opening Match Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.display = function(value)
  return "Opening Match Quantity: "..value
end

-- Dissect: Opening Match Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.opening_match_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Expiration Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type = {}

-- Size: Option Expiration Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.size = 1

-- Parse: Option Expiration Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.parse = TvbRange.string

-- Display: Option Expiration Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.labels = {
  ["A"] = "Option Expiration Type: American Style Options (A)",
  ["E"] = "Option Expiration Type: European Style Options (E)",
  ["N"] = "Option Expiration Type: Na When Instrument Type Not Equal To O (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.labels[value] or "Option Expiration Type: Unknown("..value..")"
end

-- Dissect: Option Expiration Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_expiration_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Strike Currency

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency = {}

-- Size: Option Strike Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.size = 1

-- Parse: Option Strike Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.parse = TvbRange.string

-- Display: Option Strike Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.labels = {
  ["U"] = "Option Strike Currency: Us Dollar (U)",
  ["N"] = "Option Strike Currency: Na When Instrument Type Not Equal To O (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.labels[value] or "Option Strike Currency: Unknown("..value..")"
end

-- Dissect: Option Strike Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_strike_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Strike Price: NULL when Instrument Type not equal to

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price = {}

-- Size: Option Strike Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.size = 8

-- Parse: Option Strike Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.parse = TvbRange.le_int64

-- Display: Option Strike Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return "Option Strike Price: Not An Option"
  end

  return "Option Strike Price: "..value
end

-- Translate: Option Strike Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Option Strike Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type = {}

-- Size: Option Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.size = 1

-- Parse: Option Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.parse = TvbRange.string

-- Display: Option Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.labels = {
  ["C"] = "Option Type: Call Options (C)",
  ["P"] = "Option Type: Put Options (P)",
  ["N"] = "Option Type: Na When Instrument Type Not Equal To O (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Matching engine assigned Order ID

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id = {}

-- Size: Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.size = 8

-- Parse: Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Side: Side of order

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side = {}

-- Size: Order Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.size = 1

-- Parse: Order Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.parse = TvbRange.string

-- Display: Order Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.labels = {
  ["B"] = "Order Side: Buy (B)",
  ["S"] = "Order Side: Sell (S)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.labels[value] or "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type = {}

-- Size: Order Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.size = 1

-- Parse: Order Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.parse = TvbRange.string

-- Display: Order Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.labels = {
  ["S"] = "Order Type: Simple Order (S)",
  ["C"] = "Order Type: Complex Order (C)",
  ["D"] = "Order Type: Derived Order (D)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Order price

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price = {}

-- Size: Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size = 8

-- Parse: Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.parse = TvbRange.le_int64

-- Display: Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Group Code Alphanumeric 13: Product Group Code: e.g.: MWE for Hard Red Spring Wheat
-- Standard Deliverable (5000 Bushels) Cross Product Spread example: XXX-YYY

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13 = {}

-- Size: Product Group Code Alphanumeric 13
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.size = 13

-- Display: Product Group Code Alphanumeric 13
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.display = function(value)
  return "Product Group Code Alphanumeric 13: "..value
end

-- Dissect: Product Group Code Alphanumeric 13
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.product_group_code_alphanumeric_13, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Group Code Alphanumeric 6: Product Group Code: e.g.: MWE for Hard Red Spring Wheat
-- Standard Deliverable (5000 Bushels)

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6 = {}

-- Size: Product Group Code Alphanumeric 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.size = 6

-- Display: Product Group Code Alphanumeric 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.display = function(value)
  return "Product Group Code Alphanumeric 6: "..value
end

-- Dissect: Product Group Code Alphanumeric 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.product_group_code_alphanumeric_6, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Refresh Message Type: Category of data being refreshed

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type = {}

-- Size: Refresh Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.size = 1

-- Parse: Refresh Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.parse = TvbRange.string

-- Display: Refresh Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.labels = {
  ["I"] = "Refresh Message Type: Simple Complex Instrument Definition Refresh (I)",
  ["T"] = "Refresh Message Type: Instrument Trading Status Refresh (T)",
  ["S"] = "Refresh Message Type: System State Refresh (S)",
  ["O"] = "Refresh Message Type: Order Book Refresh (O)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.labels[value] or "Refresh Message Type: Unknown("..value..")"
end

-- Dissect: Refresh Message Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Refresh Type: Request or response type of this unsequenced packet

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type = {}

-- Size: Refresh Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.size = 1

-- Parse: Refresh Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.parse = TvbRange.string

-- Display: Refresh Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.labels = {
  ["R"] = "Refresh Type: Refresh Request (R)",
  ["r"] = "Refresh Type: Refresh Response (r)",
  ["E"] = "Refresh Type: End Of Request (E)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.labels[value] or "Refresh Type: Unknown("..value..")"
end

-- Dissect: Refresh Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies client requested sequence number

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session = {}

-- Size: Requested Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.size = 1

-- Parse: Requested Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16 = {}

-- Size: Reserved 16
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.size = 16

-- Parse: Reserved 16
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Currently reserved for future use

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3 = {}

-- Size: Reserved 3
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.size = 3

-- Parse: Reserved 3
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 32: Currently reserved for future use

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32 = {}

-- Size: Reserved 32
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.size = 32

-- Parse: Reserved 32
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Previously was Maturity Month-Year field; replaced by the Maturity Date field below

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4 = {}

-- Size: Reserved 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.size = 4

-- Parse: Reserved 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 6: Reserved for future use

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6 = {}

-- Size: Reserved 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.size = 6

-- Parse: Reserved 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 64: Reserved for future use

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64 = {}

-- Size: Reserved 64
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.size = 64

-- Parse: Reserved 64
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.parse = TvbRange.bytes

-- Display: Reserved 64
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.display = function(value)
  return "Reserved 64: "..value
end

-- Dissect: Reserved 64
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.reserved_64, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Order Id: Provided in the Add Order message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id = {}

-- Size: Sell Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.size = 8

-- Parse: Sell Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.parse = TvbRange.le_uint64

-- Display: Sell Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.display = function(value)
  return "Sell Order Id: "..value
end

-- Dissect: Sell Order Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Original sequence number from the live feed

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number = {}

-- Size: Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.size = 8

-- Parse: Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Packet Length: The length of rest of the packet

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Packet Type: Code identifying this packet type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.labels = {
  ["S"] = "Sesm Packet Type: Sequenced Data Packet (S)",
  ["U"] = "Sesm Packet Type: Unsequenced Data Packet (U)",
  ["L"] = "Sesm Packet Type: Login Request (L)",
  ["R"] = "Sesm Packet Type: Login Response (R)",
  ["C"] = "Sesm Packet Type: Synchronization Complete (C)",
  ["A"] = "Sesm Packet Type: Retransmission Request (A)",
  ["X"] = "Sesm Packet Type: Logout Request (X)",
  ["G"] = "Sesm Packet Type: Goodbye Packet (G)",
  ["E"] = "Sesm Packet Type: End Of Session (E)",
  ["0"] = "Sesm Packet Type: Server Heartbeat (0)",
  ["1"] = "Sesm Packet Type: Client Heartbeat (1)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Version: SesM protocol version: 1.0 (right padded with spaces)

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version = {}

-- Size: Sesm Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.size = 5

-- Display: Sesm Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Current trading session identifier

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id = {}

-- Size: Session Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.size = 1

-- Parse: Session Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Currency: The Currency in which the Product settles

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency = {}

-- Size: Settlement Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.size = 1

-- Parse: Settlement Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.parse = TvbRange.string

-- Display: Settlement Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.labels = {
  ["U"] = "Settlement Currency: Usd (U)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.labels[value] or "Settlement Currency: Unknown("..value..")"
end

-- Dissect: Settlement Currency
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price: The previous day

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price = {}

-- Size: Settlement Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.size = 8

-- Parse: Settlement Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Settlement Price
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Type: Daily or Final Settlement Price Indicator

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type = {}

-- Size: Settlement Price Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.size = 1

-- Parse: Settlement Price Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.parse = TvbRange.string

-- Display: Settlement Price Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.labels = {
  ["D"] = "Settlement Price Type: Daily (D)",
  ["F"] = "Settlement Price Type: Final (F)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.labels[value] or "Settlement Price Type: Unknown("..value..")"
end

-- Dissect: Settlement Price Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Type Calc Method: Actual or Theoretical Settlement Price Indicator

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method = {}

-- Size: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.size = 1

-- Parse: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.parse = TvbRange.string

-- Display: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.labels = {
  ["A"] = "Settlement Price Type Calc Method: Actual (A)",
  ["T"] = "Settlement Price Type Calc Method: Theoretical (T)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.labels[value] or "Settlement Price Type Calc Method: Unknown("..value..")"
end

-- Dissect: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_type_calc_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Open order size

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size = {}

-- Size: Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.size = 4

-- Parse: Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.parse = TvbRange.le_uint

-- Display: Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Flags: Open order size after this modify

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags = {}

-- Size: Size Flags
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.size = 4

-- Parse: Size Flags
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.parse = TvbRange.le_uint

-- Display: Size Flags
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.display = function(value)
  return "Size Flags: "..value
end

-- Dissect: Size Flags
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.size_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type = {}

-- Size: Spread Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.size = 1

-- Parse: Spread Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.parse = TvbRange.string

-- Display: Spread Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.labels = {
  ["S"] = "Spread Type: Standard Calendar Spread (S)",
  ["E"] = "Spread Type: Equity Calendar Spread (E)",
  ["B"] = "Spread Type: Butterfly Spread (B)",
  ["C"] = "Spread Type: Cross Product Spread (C)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.labels[value] or "Spread Type: Unknown("..value..")"
end

-- Dissect: Spread Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.spread_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number = {}

-- Size: Start Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status = {}

-- Size: System Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.size = 1

-- Parse: System Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.parse = TvbRange.string

-- Display: System Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session Sent Before Tests (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick: Order Entry Price Tick of the Product

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick = {}

-- Size: Tick
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.size = 8

-- Parse: Tick
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.parse = TvbRange.le_int64

-- Display: Tick
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.display = function(value)
  return "Tick: "..value
end

-- Translate: Tick
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Tick
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Matching Engine time

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp = {}

-- Size: Timestamp
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size = 8

-- Parse: Timestamp
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.timestamp
  if miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp_format == 3 then field = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: The aggregate amount of volume that has traded from the prior Trading Day

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume = {}

-- Size: Total Volume
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.size = 4

-- Parse: Total Volume
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date = {}

-- Size: Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size = 2

-- Parse: Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.display = function(value)
  return string.format("Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique ID assigned by the Matching Engine

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id = {}

-- Size: Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.size = 8

-- Parse: Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type = {}

-- Size: Trade Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.size = 1

-- Parse: Trade Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.parse = TvbRange.string

-- Display: Trade Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.labels = {
  ["O"] = "Trade Type: Outright Trade Between Two Simple Orders (O)",
  ["S"] = "Trade Type: Strategy Match Net Level Trade (S)",
  ["M"] = "Trade Type: Strategy Match Component Leg Trade (M)",
  ["C"] = "Trade Type: Complex Legging Derived Net Level Trade (C)",
  ["L"] = "Trade Type: Complex Legging Derived Component Leg Trade (L)",
  ["A"] = "Trade Type: Adjusted Late Manual Trade (A)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Collar Variation: The Dollar Value or Percentage Value used in the calculation of the
-- Trading Collar

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation = {}

-- Size: Trading Collar Variation
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.size = 8

-- Parse: Trading Collar Variation
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.parse = TvbRange.le_int64

-- Display: Trading Collar Variation
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.display = function(value)
  return "Trading Collar Variation: "..value
end

-- Translate: Trading Collar Variation
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Trading Collar Variation
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.parse(range)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.translate(raw)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_collar_variation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Collar Variation Type

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type = {}

-- Size: Trading Collar Variation Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.size = 1

-- Parse: Trading Collar Variation Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.parse = TvbRange.string

-- Display: Trading Collar Variation Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.labels = {
  ["D"] = "Trading Collar Variation Type: Product Dollar Collar Value (D)",
  ["P"] = "Trading Collar Variation Type: Product Collar Percentage Value (P)",
  ["N"] = "Trading Collar Variation Type: Not Applicable (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.labels[value] or "Trading Collar Variation Type: Unknown("..value..")"
end

-- Dissect: Trading Collar Variation Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_collar_variation_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: 1 - Pre-Open 2 - Opening Freeze 3 - Trading 4 - Halt 5 - Operational Halt 6 -
-- Closed

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status = {}

-- Size: Trading Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.size = 1

-- Parse: Trading Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.parse = TvbRange.uint

-- Display: Trading Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.labels = {
  [1] = "Trading Status: Pre Open (1)",
  [2] = "Trading Status: Opening Freeze (2)",
  [3] = "Trading Status: Trading (3)",
  [4] = "Trading Status: Halt (4)",
  [5] = "Trading Status: Operational Halt (5)",
  [6] = "Trading Status: Closed (6)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Asset Alphanumeric 4: Underlying Asset Code

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4 = {}

-- Size: Underlying Asset Alphanumeric 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.size = 4

-- Display: Underlying Asset Alphanumeric 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.display = function(value)
  return "Underlying Asset Alphanumeric 4: "..value
end

-- Dissect: Underlying Asset Alphanumeric 4
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_alphanumeric_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Asset Alphanumeric 9: Underlying Asset Code

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9 = {}

-- Size: Underlying Asset Alphanumeric 9
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.size = 9

-- Display: Underlying Asset Alphanumeric 9
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.display = function(value)
  return "Underlying Asset Alphanumeric 9: "..value
end

-- Dissect: Underlying Asset Alphanumeric 9
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_alphanumeric_9, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Asset Type: Underlying Asset Type of this instrument:

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type = {}

-- Size: Underlying Asset Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.size = 1

-- Parse: Underlying Asset Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.parse = TvbRange.string

-- Display: Underlying Asset Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.labels = {
  ["E"] = "Underlying Asset Type: Equity Index (E)",
  ["A"] = "Underlying Asset Type: Commodity Agriculture (A)",
  ["F"] = "Underlying Asset Type: Futures Contract (F)",
  ["N"] = "Underlying Asset Type: Not Applicable (N)",
}

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.display = function(value)
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.labels[value] or "Underlying Asset Type: Unknown("..value..")"
end

-- Dissect: Underlying Asset Type
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_asset_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Future Instrument Id: The Instrument ID of the Futures Instrument that is the
-- Underlying Asset of the Options on Futures , TAS, or BTIC, Instrument Value of 0 when Instrument
-- Type is

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id = {}

-- Size: Underlying Future Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.size = 4

-- Parse: Underlying Future Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.parse = TvbRange.le_uint

-- Display: Underlying Future Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.display = function(value)
  return "Underlying Future Instrument Id: "..value
end

-- Dissect: Underlying Future Instrument Id
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.underlying_future_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure: Individual unit of the Deliverable of the Underlying Asset associated with the
-- Futures Contract

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure = {}

-- Size: Unit Of Measure
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.size = 5

-- Display: Unit Of Measure
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.display = function(value)
  if value == "BU" then
    return "Unit Of Measure: Bushels (BU)"
  end
  if value == "USD" then
    return "Unit Of Measure: Usd (USD)"
  end
  if value == "FUT" then
    return "Unit Of Measure: Futures Contract (FUT)"
  end
  if value == "ST" then
    return "Unit Of Measure: Short Tons (ST)"
  end
  if value == "LB" then
    return "Unit Of Measure: Pounds (LB)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure: No Value"
  end

  return "Unit Of Measure: Unknown("..value..")"
end

-- Dissect: Unit Of Measure
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Unit Of Measure: No Value"
  end

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unit_of_measure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Quantity: The quantity of the Underlying Asset that is required for the
-- Deliverable associated with the Futures Contract

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity = {}

-- Size: Unit Of Measure Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.size = 4

-- Parse: Unit Of Measure Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.parse = TvbRange.le_uint

-- Display: Unit Of Measure Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.display = function(value)
  return "Unit Of Measure Quantity: "..value
end

-- Dissect: Unit Of Measure Quantity
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unit_of_measure_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: issued by MIAX Futures Exchange during initial setup

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username = {}

-- Size: Username
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.size = 5

-- Display: Username
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Valuation Date: The date that the Final Settlement Price will be calculated for purposes of
-- Simple Instrument expiration

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date = {}

-- Size: Valuation Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.size = 2

-- Parse: Valuation Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.parse = TvbRange.le_uint

-- Display: Valuation Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.display = function(value)
  return string.format("Valuation Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Valuation Date
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.parse(range)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.valuation_date, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Client Heartbeat: The SesM server sends a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.client_heartbeat = {}

-- Display: Client Heartbeat
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: The SesM server sends a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.server_heartbeat = {}

-- Display: Server Heartbeat
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Session: The SesM server sends an End of Session packet to denote that the current session
-- is finished

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_session = {}

-- Display: End Of Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request = {}

-- Calculate size of: Logout Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.logout_request, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request = {}

-- Size: Retransmission Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.size

-- Display: Retransmission Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.retransmission_request, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Synchronization Complete: The SesM server sends a Login response packet in response a Login
-- request packet from the client

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.synchronization_complete = {}

-- Display: Synchronization Complete
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Response: The SesM server sends a Login response packet in response a Login request packet
-- from the client

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response = {}

-- Size: Login Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.size

-- Display: Login Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_status.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_response, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request: The SesM client must send a Login request packet immediately upon establishing a
-- new TCP/IP socket connection to the server

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request = {}

-- Size: Login Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.size

-- Display: Login Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.login_request, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Refresh: Sent when the refresh of the requested message type is complete

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh = {}

-- Size: End Of Refresh
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.size

-- Display: End Of Refresh
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Refresh
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: 1 Byte Ascii String Enum with 4 values
  index, refresh_message_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Refresh
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.end_of_refresh, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Trade Cancel Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message = {}

-- Size: Order Execution Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Order Execution Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: BinaryU
  index, buy_order_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: BinaryU
  index, sell_order_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sell_order_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: Alphanumeric
  index, aggressor_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.aggressor_side.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Trade Type: Alphanumeric
  index, trade_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_type.dissect(buffer, index, packet, parent)

  -- Complex Trade Id: BinaryU
  index, complex_trade_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_trade_id.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.order_execution_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message = {}

-- Size: Delete Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Delete Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Order Side: Alphanumeric
  index, order_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.delete_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message = {}

-- Size: Modify Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Modify Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size Flags: BinaryU
  index, size_flags = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size_flags.dissect(buffer, index, packet, parent)

  -- Order Side: Alphanumeric
  index, order_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.modify_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message = {}

-- Size: Add Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Add Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alphanumeric
  index, order_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_type.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Order Side: Alphanumeric
  index, order_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_side.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.add_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Clear Message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message = {}

-- Size: Instrument Clear Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size

-- Display: Instrument Clear Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Clear Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Clear Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_clear_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Total Volume Update Message: Total Volume Update

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message = {}

-- Size: Total Volume Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.size

-- Display: Total Volume Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Total Volume Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Total Volume: BinaryU
  index, total_volume = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Total Volume Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.total_volume_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Update Message: Open Interest Update

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message = {}

-- Size: Open Interest Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.size

-- Display: Open Interest Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Open Interest Quantity: BinaryU
  index, open_interest_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.open_interest_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Price Update Message: Settlement Price Update

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message = {}

-- Size: Settlement Price Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.size

-- Display: Settlement Price Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Price Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9S
  index, settlement_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type: Alphanumeric
  index, settlement_price_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type.dissect(buffer, index, packet, parent)

  -- Settlement Price Type Calc Method: Alphanumeric
  index, settlement_price_type_calc_method = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Price Update Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.settlement_price_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Anticipated Opening Price Message: Anticipated Opening Price

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message = {}

-- Size: Anticipated Opening Price Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

-- Display: Anticipated Opening Price Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Anticipated Opening Price Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Anticipated Opening Price: Price9S
  index, anticipated_opening_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price.dissect(buffer, index, packet, parent)

  -- Opening Match Quantity: BinaryU
  index, opening_match_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.opening_match_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Anticipated Opening Price Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.anticipated_opening_price_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Trading Status Notification Message: Instrument Trading Status Notification

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message = {}

-- Size: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.size

-- Display: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading Status: BinaryU
  index, trading_status = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_status.dissect(buffer, index, packet, parent)

  -- Market State: BinaryU
  index, market_state = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.market_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_trading_status_notification_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: System State

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message = {}

-- Size: System State Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.size

-- Display: System State Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Do M Version: Alphanumeric
  index, do_m_version = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.do_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.system_state_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Deprecated Instrument Leg: Complex Strategy Number of Legs

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg = {}

-- Size: Deprecated Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.size

-- Display: Deprecated Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Deprecated Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.fields = function(buffer, offset, packet, parent, deprecated_instrument_leg_index)
  local index = offset

  -- Implicit Deprecated Instrument Leg Index
  if deprecated_instrument_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.deprecated_instrument_leg_index, deprecated_instrument_leg_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio And Side: BinaryS
  index, leg_ratio_and_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_4.size
  end

  -- Maturity Date: Date
  index, maturity_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Reserved 6: BinaryU
  if show.padding then
    index, reserved_6 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_6.size
  end

  return index
end

-- Dissect: Deprecated Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.dissect = function(buffer, offset, packet, parent, deprecated_instrument_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.deprecated_instrument_leg, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.fields(buffer, offset, packet, parent, deprecated_instrument_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.fields(buffer, offset, packet, parent, deprecated_instrument_leg_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Definition Deprecated Message: Complex Instrument Definition (deprecated)

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message = {}

-- Calculate size of: Complex Instrument Definition Deprecated Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.size

  -- Calculate field size from count
  local deprecated_instrument_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + deprecated_instrument_leg_count * 20

  return index
end

-- Display: Complex Instrument Definition Deprecated Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Definition Deprecated Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id Formerly Known As Strategy Id: BinaryU
  index, instrument_id_formerly_known_as_strategy_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_formerly_known_as_strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alphanumeric
  index, underlying_asset_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Underlying Asset Alphanumeric 4: Alphanumeric
  index, underlying_asset_alphanumeric_4 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.dissect(buffer, index, packet, parent)

  -- Product Group Code Alphanumeric 6: Alphanumeric
  index, product_group_code_alphanumeric_6 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.dissect(buffer, index, packet, parent)

  -- Spread Type: Alphanumeric
  index, spread_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.dissect(buffer, index, packet, parent)

  -- Exchange: Alphanumeric
  index, exchange = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.dissect(buffer, index, packet, parent)

  -- Instrument Id Source: Alphanumeric
  index, instrument_id_source = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency: Alphanumeric
  index, settlement_currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: Alphanumeric
  index, match_algorithm = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.dissect(buffer, index, packet, parent)

  -- Minimum Size: BinaryU
  index, minimum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.dissect(buffer, index, packet, parent)

  -- Maximum Size: BinaryU
  index, maximum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.dissect(buffer, index, packet, parent)

  -- Tick: Price9S
  index, tick = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Alphanumeric
  index, unit_of_measure = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Quantity: BinaryU
  index, unit_of_measure_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation Type: Alphanumeric
  index, trading_collar_variation_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation: Price9S
  index, trading_collar_variation = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_16.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Deprecated Instrument Leg
  for deprecated_instrument_leg_index = 1, number_of_legs do
    index, deprecated_instrument_leg = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.deprecated_instrument_leg.dissect(buffer, index, packet, parent, deprecated_instrument_leg_index)
  end

  return index
end

-- Dissect: Complex Instrument Definition Deprecated Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_instrument_definition_deprecated_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Leg: Complex Strategy Number of Legs

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg = {}

-- Size: Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.size

-- Display: Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.fields = function(buffer, offset, packet, parent, instrument_leg_index)
  local index = offset

  -- Implicit Instrument Leg Index
  if instrument_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_leg_index, instrument_leg_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio And Side: BinaryS
  index, leg_ratio_and_side = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.leg_ratio_and_side.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Reserved 32: BinaryU
  if show.padding then
    index, reserved_32 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_32.size
  end

  return index
end

-- Dissect: Instrument Leg
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.dissect = function(buffer, offset, packet, parent, instrument_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.instrument_leg, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.fields(buffer, offset, packet, parent, instrument_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.fields(buffer, offset, packet, parent, instrument_leg_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Definition Message: Complex Instrument Definition

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message = {}

-- Calculate size of: Complex Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.size

  index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.size

  -- Calculate field size from count
  local instrument_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + instrument_leg_count * 42

  return index
end

-- Display: Complex Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alphanumeric
  index, underlying_asset_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Underlying Asset Alphanumeric 9: Alphanumeric
  index, underlying_asset_alphanumeric_9 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_9.dissect(buffer, index, packet, parent)

  -- Product Group Code Alphanumeric 13: Alphanumeric
  index, product_group_code_alphanumeric_13 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_13.dissect(buffer, index, packet, parent)

  -- Spread Type: Alphanumeric
  index, spread_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.spread_type.dissect(buffer, index, packet, parent)

  -- Exchange: Alphanumeric
  index, exchange = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.dissect(buffer, index, packet, parent)

  -- Instrument Id Source: Alphanumeric
  index, instrument_id_source = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency: Alphanumeric
  index, settlement_currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: Alphanumeric
  index, match_algorithm = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.dissect(buffer, index, packet, parent)

  -- Minimum Size: BinaryU
  index, minimum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.dissect(buffer, index, packet, parent)

  -- Maximum Size: BinaryU
  index, maximum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.dissect(buffer, index, packet, parent)

  -- Tick: Price9S
  index, tick = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Alphanumeric
  index, unit_of_measure = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Quantity: BinaryU
  index, unit_of_measure_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9S
  index, settlement_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type Calc Method: Alphanumeric
  index, settlement_price_type_calc_method = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation Type: Alphanumeric
  index, trading_collar_variation_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation: Price9S
  index, trading_collar_variation = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.dissect(buffer, index, packet, parent)

  -- Instrument Listing Status: Alphanumeric
  index, instrument_listing_status = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.dissect(buffer, index, packet, parent)

  -- First Trade Date: Date
  index, first_trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.dissect(buffer, index, packet, parent)

  -- Reserved 64: BinaryU
  if show.padding then
    index, reserved_64 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_64.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Instrument Leg
  for instrument_leg_index = 1, number_of_legs do
    index, instrument_leg = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_leg.dissect(buffer, index, packet, parent, instrument_leg_index)
  end

  return index
end

-- Dissect: Complex Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.complex_instrument_definition_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Instrument Definition Message: Simple Instrument Definition

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message = {}

-- Size: Simple Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.size

-- Display: Simple Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alphanumeric
  index, underlying_asset_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Underlying Asset Alphanumeric 4: Alphanumeric
  index, underlying_asset_alphanumeric_4 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_asset_alphanumeric_4.dissect(buffer, index, packet, parent)

  -- Product Group Code Alphanumeric 6: Alphanumeric
  index, product_group_code_alphanumeric_6 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.product_group_code_alphanumeric_6.dissect(buffer, index, packet, parent)

  -- Exchange: Alphanumeric
  index, exchange = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.exchange.dissect(buffer, index, packet, parent)

  -- Instrument Id Source: Alphanumeric
  index, instrument_id_source = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_id_source.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Listing Status: Alphanumeric
  index, instrument_listing_status = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_listing_status.dissect(buffer, index, packet, parent)

  -- Reserved 3: BinaryU
  if show.padding then
    index, reserved_3 = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.reserved_3.size
  end

  -- Currency: Alphanumeric
  index, currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency: Alphanumeric
  index, settlement_currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: Alphanumeric
  index, match_algorithm = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.match_algorithm.dissect(buffer, index, packet, parent)

  -- Minimum Size: BinaryU
  index, minimum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.minimum_size.dissect(buffer, index, packet, parent)

  -- Maximum Size: BinaryU
  index, maximum_size = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maximum_size.dissect(buffer, index, packet, parent)

  -- Tick: Price9S
  index, tick = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.tick.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Alphanumeric
  index, unit_of_measure = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Quantity: BinaryU
  index, unit_of_measure_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unit_of_measure_quantity.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9S
  index, settlement_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type Calc Method: Alphanumeric
  index, settlement_price_type_calc_method = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_type_calc_method.dissect(buffer, index, packet, parent)

  -- Total Volume: BinaryU
  index, total_volume = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Quantity: BinaryU
  index, open_interest_quantity = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_quantity.dissect(buffer, index, packet, parent)

  -- High Limit Price: Price9S
  index, high_limit_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: Price9S
  index, low_limit_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.low_limit_price.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation Type: Alphanumeric
  index, trading_collar_variation_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation_type.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation: Price9S
  index, trading_collar_variation = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trading_collar_variation.dissect(buffer, index, packet, parent)

  -- Contract Date: BinaryU
  index, contract_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.contract_date.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Valuation Date: Date
  index, valuation_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.valuation_date.dissect(buffer, index, packet, parent)

  -- First Trade Date: Date
  index, first_trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_trade_date.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Date
  index, last_trade_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_trade_date.dissect(buffer, index, packet, parent)

  -- First Notice Date: Date
  index, first_notice_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_notice_date.dissect(buffer, index, packet, parent)

  -- Last Notice Date: Date
  index, last_notice_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_notice_date.dissect(buffer, index, packet, parent)

  -- First Delivery Date: Date
  index, first_delivery_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.first_delivery_date.dissect(buffer, index, packet, parent)

  -- Last Delivery Date: Date
  index, last_delivery_date = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.last_delivery_date.dissect(buffer, index, packet, parent)

  -- Option Strike Price: Price9S
  index, option_strike_price = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_price.dissect(buffer, index, packet, parent)

  -- Option Strike Currency: Alphanumeric
  index, option_strike_currency = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_strike_currency.dissect(buffer, index, packet, parent)

  -- Option Type: Alphanumeric
  index, option_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_type.dissect(buffer, index, packet, parent)

  -- Option Expiration Type: Alphanumeric
  index, option_expiration_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.option_expiration_type.dissect(buffer, index, packet, parent)

  -- Underlying Future Instrument Id: BinaryU
  index, underlying_future_instrument_id = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.underlying_future_instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Instrument Definition Message
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.simple_instrument_definition_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data = {}

-- Dispatch: Data
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data.dispatch = {
  [1] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.simple_instrument_definition_message.dissect,
  [17] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_message.dissect,
  [2] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.complex_instrument_definition_deprecated_message.dissect,
  [3] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.system_state_message.dissect,
  [4] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_trading_status_notification_message.dissect,
  [5] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.anticipated_opening_price_message.dissect,
  [6] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.settlement_price_update_message.dissect,
  [7] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.open_interest_update_message.dissect,
  [8] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.total_volume_update_message.dissect,
  [9] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.instrument_clear_message.dissect,
  [10] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.add_order_message.dissect,
  [11] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.modify_order_message.dissect,
  [12] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.delete_order_message.dissect,
  [13] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.order_execution_message.dissect,
  [14] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.trade_cancel_message.dissect,
}

-- Dissect: Data
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Refresh Response: One refreshed application message, replayed in response to a refresh request

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response = {}

-- Read runtime size of: Refresh Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  return sesm_packet_length - 2
end

-- Display: Refresh Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.fields = function(buffer, offset, packet, parent, size_of_refresh_response)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 15 values
  index, message_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 15 branches
  index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Refresh Response
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.dissect = function(buffer, offset, packet, parent, size_of_refresh_response)
  local size_of_refresh_response = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.size(buffer, offset)
  local index = offset + size_of_refresh_response

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_response, buffer(offset, 0))
    local current = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.fields(buffer, offset, packet, parent, size_of_refresh_response)
    tree.set_len(parent, size_of_refresh_response)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.fields(buffer, offset, packet, parent, size_of_refresh_response)

    return index
  end
end

-- ***********************************************************************
-- Refresh Request: Firms request a last value refresh of market data and status information

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request = {}

-- Size: Refresh Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.size

-- Display: Refresh Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: 1 Byte Ascii String Enum with 4 values
  index, refresh_message_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.refresh_request, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Payload: Branch

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_payload = {}

-- Dispatch: Refresh Payload
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_payload.dispatch = {
  ["R"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_request.dissect,
  ["r"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_response.dissect,
  ["E"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_refresh.dissect,
}

-- Dissect: Refresh Payload
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_payload.dissect = function(buffer, offset, packet, parent, refresh_type)
  local dissect = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_payload.dispatch[refresh_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: Carries the Last Value Refresh request, response and completion messages
-- of the retransmission interface

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Refresh Type: 1 Byte Ascii String Enum with 3 values
  index, refresh_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_type.dissect(buffer, index, packet, parent)

  -- Refresh Payload: Runtime Type with 3 branches
  index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.refresh_payload.dissect(buffer, index, packet, parent, refresh_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: Gap fill replay of a sequenced packet from the live feed, carrying one
-- application message

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 15 values
  index, message_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 15 branches
  index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Data Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Sesm Payload: Branch

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_payload.dispatch = {
  ["S"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sequenced_data_packet.dissect,
  ["U"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.unsequenced_data_packet.dissect,
  ["L"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_request.dissect,
  ["R"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.login_response.dissect,
  ["C"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.synchronization_complete.dissect,
  ["A"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.retransmission_request.dissect,
  ["X"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.logout_request.dissect,
  ["G"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.goodbye_packet.dissect,
  ["E"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.end_of_session.dissect,
  ["0"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.server_heartbeat.dissect,
  ["1"] = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.client_heartbeat.dissect,
}

-- Dissect: Sesm Payload
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sesm Packet Header

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.size =
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.size + 
  miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 11 values
  index, sesm_packet_type = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sesm Tcp Packet

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 11 branches
  index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: SesM Packet

miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.packet = {}

-- Verify required size of Tcp packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_packet_header.size
end

-- Dissect Packet
miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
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
function omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.init()
end

-- Dissector for Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a
function omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a, buffer(), omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.description, "("..buffer:len().." Bytes)")
  return miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a (Tcp)
local function omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a
  omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a
omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a:register_heuristic("tcp", omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a_tcp_heuristic)

-- Register Miax OnyxFutures DepthOfMarketRetransmission SesM 1.3.a for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_onyxfutures_depthofmarketretransmission_sesm_v1_3_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.3.a
--   Date: Friday, July 31, 2026
--   Specification: ONYX_DoM_Feed_v1.3a.pdf
--   Specification: onyx_tcp_session_mgmt_sesm_v1.0a.pdf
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
