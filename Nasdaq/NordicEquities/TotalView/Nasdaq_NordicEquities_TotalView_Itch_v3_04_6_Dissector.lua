-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NordicEquities TotalView Itch 3.04.6 Protocol
local omi_nasdaq_nordicequities_totalview_itch_v3_04_6 = Proto("Omi.Nasdaq.NordicEquities.TotalView.Itch.v3.04.6", "Nasdaq NordicEquities TotalView Itch 3.04.6")

-- Protocol table
local nasdaq_nordicequities_totalview_itch_v3_04_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NordicEquities TotalView Itch 3.04.6 Fields
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_quantity = ProtoField.new("Add Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.addquantity", ftypes.UINT32, nil, nil, nil, "Lit volume of the aggressive order added to the book")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.aggressing_side = ProtoField.new("Aggressing Side", "nasdaq.nordicequities.totalview.itch.v3.04.6.aggressingside", ftypes.STRING, nil, nil, nil, "Side of the incoming aggressive order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.aod_mic = ProtoField.new("Aod Mic", "nasdaq.nordicequities.totalview.itch.v3.04.6.aodmic", ftypes.STRING, nil, nil, nil, "Venue Mic if an auction on demand order book applies")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.attribution = ProtoField.new("Attribution", "nasdaq.nordicequities.totalview.itch.v3.04.6.attribution", ftypes.STRING, nil, nil, nil, "Market participant identifier of the order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.avd_quantity = ProtoField.new("Avd Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.avdquantity", ftypes.UINT32, nil, nil, nil, "Shares matched in the cross with an auction volume discovery order per side")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.bb_buy_back = ProtoField.new("Bb Buy Back", "nasdaq.nordicequities.totalview.itch.v3.04.6.bbbuyback", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_ask_price = ProtoField.new("Best Ask Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.bestaskprice", ftypes.DOUBLE, nil, nil, nil, "Best ask price, or zero if the book is crossed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_ask_quantity = ProtoField.new("Best Ask Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.bestaskquantity", ftypes.UINT64, nil, nil, nil, "Ask volume at top of book")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_bid_price = ProtoField.new("Best Bid Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.bestbidprice", ftypes.DOUBLE, nil, nil, nil, "Best bid price, or zero if the book is crossed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_bid_quantity = ProtoField.new("Best Bid Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.bestbidquantity", ftypes.UINT64, nil, nil, nil, "Bid volume at top of book")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.br_company_bankruptcy = ProtoField.new("Br Company Bankruptcy", "nasdaq.nordicequities.totalview.itch.v3.04.6.brcompanybankruptcy", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.bs_excluding_comb_bonus_split = ProtoField.new("Bs Excluding Comb Bonus Split", "nasdaq.nordicequities.totalview.itch.v3.04.6.bsexcludingcombbonussplit", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.nordicequities.totalview.itch.v3.04.6.buysellindicator", ftypes.STRING, nil, nil, nil, "The type of order being added")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.canceled_quantity = ProtoField.new("Canceled Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.canceledquantity", ftypes.UINT32, nil, nil, nil, "Number of shares removed from the display size")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ce_capped_by_esma = ProtoField.new("Ce Capped By Esma", "nasdaq.nordicequities.totalview.itch.v3.04.6.cecappedbyesma", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_level = ProtoField.new("Cross Level", "nasdaq.nordicequities.totalview.itch.v3.04.6.crosslevel", ftypes.STRING, nil, nil, nil, "The level the cross is being generated for")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_price = ProtoField.new("Cross Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.crossprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the cross occurred")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nordicequities.totalview.itch.v3.04.6.crosstype", ftypes.STRING, nil, nil, nil, "The cross session the message is generated for")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cs_cent_shares = ProtoField.new("Cs Cent Shares", "nasdaq.nordicequities.totalview.itch.v3.04.6.cscentshares", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.currency = ProtoField.new("Currency", "nasdaq.nordicequities.totalview.itch.v3.04.6.currency", ftypes.STRING, nil, nil, nil, "Currency of the notional amount")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.da_digital_asset = ProtoField.new("Da Digital Asset", "nasdaq.nordicequities.totalview.itch.v3.04.6.dadigitalasset", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.em_exceptional_circumstances_related_to_market_maker = ProtoField.new("Em Exceptional Circumstances Related To Market Maker", "nasdaq.nordicequities.totalview.itch.v3.04.6.emexceptionalcircumstancesrelatedtomarketmaker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.equilibriumprice", ftypes.DOUBLE, nil, nil, nil, "Equilibrium price if the order book is crossed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.event_code = ProtoField.new("Event Code", "nasdaq.nordicequities.totalview.itch.v3.04.6.eventcode", ftypes.STRING, nil, nil, nil, "System event code")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ew_market_wide_exceptional_circumstance = ProtoField.new("Ew Market Wide Exceptional Circumstance", "nasdaq.nordicequities.totalview.itch.v3.04.6.ewmarketwideexceptionalcircumstance", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.executed_quantity = ProtoField.new("Executed Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.executedquantity", ftypes.UINT32, nil, nil, nil, "The number of shares executed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.extension = ProtoField.new("Extension", "nasdaq.nordicequities.totalview.itch.v3.04.6.extension", ftypes.STRING, nil, nil, nil, "Whether the cross has been extended")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.far_price = ProtoField.new("Far Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.farprice", ftypes.DOUBLE, nil, nil, nil, "Highest or lowest price of the match")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.fe_foreign_non_eueea_entity = ProtoField.new("Fe Foreign Non Eueea Entity", "nasdaq.nordicequities.totalview.itch.v3.04.6.feforeignnoneueeaentity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.nordicequities.totalview.itch.v3.04.6.financialproduct", ftypes.UINT8, nil, nil, nil, "Type of financial product")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.fn_first_north_company = ProtoField.new("Fn First North Company", "nasdaq.nordicequities.totalview.itch.v3.04.6.fnfirstnorthcompany", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.hidden_quantity = ProtoField.new("Hidden Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.hiddenquantity", ftypes.UINT32, nil, nil, nil, "Total hidden quantity matched")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nordicequities.totalview.itch.v3.04.6.imbalancedirection", ftypes.STRING, nil, nil, nil, "The market side of the order imbalance")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.imbalance_quantity = ProtoField.new("Imbalance Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.imbalancequantity", ftypes.UINT64, nil, nil, nil, "Shares not paired at the reference price")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.isin = ProtoField.new("Isin", "nasdaq.nordicequities.totalview.itch.v3.04.6.isin", ftypes.STRING, nil, nil, nil, "Isin code identifying security")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.kb_knock_out_buy_back = ProtoField.new("Kb Knock Out Buy Back", "nasdaq.nordicequities.totalview.itch.v3.04.6.kbknockoutbuyback", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.kn_knock_out_buy_back_into_next_trading_day = ProtoField.new("Kn Knock Out Buy Back Into Next Trading Day", "nasdaq.nordicequities.totalview.itch.v3.04.6.knknockoutbuybackintonexttradingday", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.market_segment_id = ProtoField.new("Market Segment Id", "nasdaq.nordicequities.totalview.itch.v3.04.6.marketsegmentid", ftypes.UINT16, nil, nil, nil, "Market segment this order book belongs to")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.match_number = ProtoField.new("Match Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.matchnumber", ftypes.UINT32, nil, nil, nil, "Day unique match number of this execution")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_count = ProtoField.new("Message Count", "nasdaq.nordicequities.totalview.itch.v3.04.6.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_length = ProtoField.new("Message Length", "nasdaq.nordicequities.totalview.itch.v3.04.6.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_type = ProtoField.new("Message Type", "nasdaq.nordicequities.totalview.itch.v3.04.6.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mic = ProtoField.new("Mic", "nasdaq.nordicequities.totalview.itch.v3.04.6.mic", ftypes.STRING, nil, nil, nil, "Venue Mic if a lit order book applies")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid = ProtoField.new("Mpid", "nasdaq.nordicequities.totalview.itch.v3.04.6.mpid", ftypes.STRING, nil, nil, nil, "The Mpid of the order, if public")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid_counterparty = ProtoField.new("Mpid Counterparty", "nasdaq.nordicequities.totalview.itch.v3.04.6.mpidcounterparty", ftypes.STRING, nil, nil, nil, "The Mpid of the counterparty, if public")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid_owner = ProtoField.new("Mpid Owner", "nasdaq.nordicequities.totalview.itch.v3.04.6.mpidowner", ftypes.STRING, nil, nil, nil, "The Mpid of the order, if public")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.multiplier_for_calculating_quantity_in_measurement_unit = ProtoField.new("Multiplier For Calculating Quantity In Measurement Unit", "nasdaq.nordicequities.totalview.itch.v3.04.6.multiplierforcalculatingquantityinmeasurementunit", ftypes.DOUBLE, nil, nil, nil, "Multiplier to calculate quantity in measurement units")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.new_order_reference_number = ProtoField.new("New Order Reference Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.neworderreferencenumber", ftypes.UINT64, nil, nil, nil, "New reference number for this order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.nm_new_market_company = ProtoField.new("Nm New Market Company", "nasdaq.nordicequities.totalview.itch.v3.04.6.nmnewmarketcompany", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.nordic_mid_mic = ProtoField.new("Nordic Mid Mic", "nasdaq.nordicequities.totalview.itch.v3.04.6.nordicmidmic", ftypes.STRING, nil, nil, nil, "Venue Mic if a Nordic At Mid order book applies")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.notation_of_qty = ProtoField.new("Notation Of Qty", "nasdaq.nordicequities.totalview.itch.v3.04.6.notationofqty", ftypes.STRING, nil, nil, nil, "Measurement units the quantity is expressed in")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_1 = ProtoField.new("Note Codes Bit Field 1", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield1", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_2 = ProtoField.new("Note Codes Bit Field 2", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield2", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_3 = ProtoField.new("Note Codes Bit Field 3", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield3", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_4 = ProtoField.new("Note Codes Bit Field 4", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield4", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_5 = ProtoField.new("Note Codes Bit Field 5", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield5", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_6 = ProtoField.new("Note Codes Bit Field 6", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield6", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_7 = ProtoField.new("Note Codes Bit Field 7", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield7", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_8 = ProtoField.new("Note Codes Bit Field 8", "nasdaq.nordicequities.totalview.itch.v3.04.6.notecodesbitfield8", ftypes.STRING, nil, nil, nil, "Note codes, logical Or is used to identify multiple note codes")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.notional_amount = ProtoField.new("Notional Amount", "nasdaq.nordicequities.totalview.itch.v3.04.6.notionalamount", ftypes.DOUBLE, nil, nil, nil, "Notional amount if specified")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.number_of_lit_executions = ProtoField.new("Number Of Lit Executions", "nasdaq.nordicequities.totalview.itch.v3.04.6.numberoflitexecutions", ftypes.UINT16, nil, nil, nil, "Total number of partial lit executions")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.number_of_trades = ProtoField.new("Number Of Trades", "nasdaq.nordicequities.totalview.itch.v3.04.6.numberoftrades", ftypes.UINT32, nil, nil, nil, "Number of trades in the cross")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ob_observation_status = ProtoField.new("Ob Observation Status", "nasdaq.nordicequities.totalview.itch.v3.04.6.obobservationstatus", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book = ProtoField.new("Order Book", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderbook", ftypes.UINT32, nil, nil, nil, "Order book id")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "Unique reference number assigned to the new order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.originalorderreferencenumber", ftypes.UINT64, nil, nil, nil, "Reference number of the order being replaced")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.paired_quantity = ProtoField.new("Paired Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.pairedquantity", ftypes.UINT64, nil, nil, nil, "Shares eligible to match at the reference price")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.participant_id_buyer = ProtoField.new("Participant Id Buyer", "nasdaq.nordicequities.totalview.itch.v3.04.6.participantidbuyer", ftypes.STRING, nil, nil, nil, "The Mpid of the buyer, if public")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.participant_id_seller = ProtoField.new("Participant Id Seller", "nasdaq.nordicequities.totalview.itch.v3.04.6.participantidseller", ftypes.STRING, nil, nil, nil, "The Mpid of the seller, if public")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.pd_price_discrepancy_historical_average_share_classes = ProtoField.new("Pd Price Discrepancy Historical Average Share Classes", "nasdaq.nordicequities.totalview.itch.v3.04.6.pdpricediscrepancyhistoricalaverageshareclasses", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.po_company_subject_to_public_offer = ProtoField.new("Po Company Subject To Public Offer", "nasdaq.nordicequities.totalview.itch.v3.04.6.pocompanysubjecttopublicoffer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.price = ProtoField.new("Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.price", ftypes.DOUBLE, nil, nil, nil, "Display price of the new order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.price_notation = ProtoField.new("Price Notation", "nasdaq.nordicequities.totalview.itch.v3.04.6.pricenotation", ftypes.STRING, nil, nil, nil, "Populated with M if price is monetary value")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.printable = ProtoField.new("Printable", "nasdaq.nordicequities.totalview.itch.v3.04.6.printable", ftypes.STRING, nil, nil, nil, "Whether the execution should be reflected in statistics")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.pure_stream_mic = ProtoField.new("Pure Stream Mic", "nasdaq.nordicequities.totalview.itch.v3.04.6.purestreammic", ftypes.STRING, nil, nil, nil, "Venue Mic if a PureStream order book applies")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.quantity = ProtoField.new("Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.quantity", ftypes.UINT32, nil, nil, nil, "Total number of shares in the order")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reason = ProtoField.new("Reason", "nasdaq.nordicequities.totalview.itch.v3.04.6.reason", ftypes.STRING, nil, nil, nil, "Halt reason code")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_18 = ProtoField.new("Reserved 18", "nasdaq.nordicequities.totalview.itch.v3.04.6.reserved18", ftypes.UINT8, nil, base.DEC, 0xFF)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_23 = ProtoField.new("Reserved 23", "nasdaq.nordicequities.totalview.itch.v3.04.6.reserved23", ftypes.UINT8, nil, base.DEC, 0x06)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_5 = ProtoField.new("Reserved 5", "nasdaq.nordicequities.totalview.itch.v3.04.6.reserved5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_58 = ProtoField.new("Reserved 58", "nasdaq.nordicequities.totalview.itch.v3.04.6.reserved58", ftypes.UINT8, nil, base.DEC, 0xF0)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.rl_removal_from_listing_in_process = ProtoField.new("Rl Removal From Listing In Process", "nasdaq.nordicequities.totalview.itch.v3.04.6.rlremovalfromlistinginprocess", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nordicequities.totalview.itch.v3.04.6.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares representing a round lot")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.rs_reversed_split = ProtoField.new("Rs Reversed Split", "nasdaq.nordicequities.totalview.itch.v3.04.6.rsreversedsplit", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.session = ProtoField.new("Session", "nasdaq.nordicequities.totalview.itch.v3.04.6.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sk_soft_knock = ProtoField.new("Sk Soft Knock", "nasdaq.nordicequities.totalview.itch.v3.04.6.sksoftknock", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sl_other_surveillance_list_reason = ProtoField.new("Sl Other Surveillance List Reason", "nasdaq.nordicequities.totalview.itch.v3.04.6.slothersurveillancelistreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sm_stressed_market = ProtoField.new("Sm Stressed Market", "nasdaq.nordicequities.totalview.itch.v3.04.6.smstressedmarket", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.so_sold_out_buy_back = ProtoField.new("So Sold Out Buy Back", "nasdaq.nordicequities.totalview.itch.v3.04.6.sosoldoutbuyback", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sp_excluding_participating_in_split = ProtoField.new("Sp Excluding Participating In Split", "nasdaq.nordicequities.totalview.itch.v3.04.6.spexcludingparticipatinginsplit", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sr_excluding_comb_split_and_issue_rights = ProtoField.new("Sr Excluding Comb Split And Issue Rights", "nasdaq.nordicequities.totalview.itch.v3.04.6.srexcludingcombsplitandissuerights", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ss_excluding_comb_split_redemption_share = ProtoField.new("Ss Excluding Comb Split Redemption Share", "nasdaq.nordicequities.totalview.itch.v3.04.6.ssexcludingcombsplitredemptionshare", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.stp_cancel_quantity = ProtoField.new("Stp Cancel Quantity", "nasdaq.nordicequities.totalview.itch.v3.04.6.stpcancelquantity", ftypes.UINT32, nil, nil, nil, "Quantity deleted due to self trade prevention")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.su_suspension = ProtoField.new("Su Suspension", "nasdaq.nordicequities.totalview.itch.v3.04.6.sususpension", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.symbol = ProtoField.new("Symbol", "nasdaq.nordicequities.totalview.itch.v3.04.6.symbol", ftypes.STRING, nil, nil, nil, "Human readable name of the security")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.symbol_state = ProtoField.new("Symbol State", "nasdaq.nordicequities.totalview.itch.v3.04.6.symbolstate", ftypes.STRING, nil, nil, nil, "Trading state of the order book")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nordicequities.totalview.itch.v3.04.6.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.to_a_significant_reverse_takeover_pending = ProtoField.new("To A Significant Reverse Takeover Pending", "nasdaq.nordicequities.totalview.itch.v3.04.6.toasignificantreversetakeoverpending", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.trackingnumber", ftypes.UINT16, nil, nil, nil, "Nasdaq Nordic internal tracking number")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.nordicequities.totalview.itch.v3.04.6.tradeprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the order execution occurred")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_type = ProtoField.new("Trade Type", "nasdaq.nordicequities.totalview.itch.v3.04.6.tradetype", ftypes.STRING, nil, nil, nil, "Where a non displayed order has been executed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.nordicequities.totalview.itch.v3.04.6.tradingcurrency", ftypes.STRING)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ud_under_drawing = ProtoField.new("Ud Under Drawing", "nasdaq.nordicequities.totalview.itch.v3.04.6.udunderdrawing", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ul_un_listed = ProtoField.new("Ul Un Listed", "nasdaq.nordicequities.totalview.itch.v3.04.6.ulunlisted", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.un_underlying_not_quoted = ProtoField.new("Un Underlying Not Quoted", "nasdaq.nordicequities.totalview.itch.v3.04.6.ununderlyingnotquoted", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.wi_when_issued = ProtoField.new("Wi When Issued", "nasdaq.nordicequities.totalview.itch.v3.04.6.wiwhenissued", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.xd_excluding_dividend = ProtoField.new("Xd Excluding Dividend", "nasdaq.nordicequities.totalview.itch.v3.04.6.xdexcludingdividend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.xr_excluding_participating_in_rights = ProtoField.new("Xr Excluding Participating In Rights", "nasdaq.nordicequities.totalview.itch.v3.04.6.xrexcludingparticipatinginrights", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)

-- Nasdaq NordicEquities TotalView Itch 3.04.6 Framing
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message = ProtoField.new("Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_header = ProtoField.new("Message Header", "nasdaq.nordicequities.totalview.itch.v3.04.6.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.packet = ProtoField.new("Packet", "nasdaq.nordicequities.totalview.itch.v3.04.6.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nordicequities.totalview.itch.v3.04.6.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NordicEquities TotalView 3.04.6 Application Messages
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_order_message = ProtoField.new("Add Order Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.addordermessage", ftypes.STRING, nil, nil, nil, "An order added to the book without Mpid attribution")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_order_mpid_attribution_message = ProtoField.new("Add Order Mpid Attribution Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.addordermpidattributionmessage", ftypes.STRING, nil, nil, nil, "An order added to the book with Mpid attribution")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.brokentrademessage", ftypes.STRING, nil, nil, nil, "An execution has been broken and cannot be reinstated")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.crosstrademessage", ftypes.STRING, nil, nil, nil, "The cross process has completed for a specific security")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.execution_summary_message = ProtoField.new("Execution Summary Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.executionsummarymessage", ftypes.STRING, nil, nil, nil, "Summary information disseminated before the individual trades")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.moii_message = ProtoField.new("Moii Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.moiimessage", ftypes.STRING, nil, nil, nil, "Auction on demand order imbalance indicator")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.noii_message = ProtoField.new("Noii Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.noiimessage", ftypes.STRING, nil, nil, nil, "Net order imbalance indicator disseminated during a cross auction")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_directory_message = ProtoField.new("Order Book Directory Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Disseminated for all active order books at the start of each trading day")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_flush_message = ProtoField.new("Order Book Flush Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderbookflushmessage", ftypes.STRING, nil, nil, nil, "An order book is flushed and all orders removed")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_trading_action_message = ProtoField.new("Order Book Trading Action Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderbooktradingactionmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a security")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.ordercancelmessage", ftypes.STRING, nil, nil, nil, "An order on the book modified by a partial cancellation")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_delete_message = ProtoField.new("Order Delete Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderdeletemessage", ftypes.STRING, nil, nil, nil, "An order on the book being cancelled in full")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_executed_message = ProtoField.new("Order Executed Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order on the book is executed in whole or in part")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "An order executed at a price different to its display price")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_replace_message = ProtoField.new("Order Replace Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.orderreplacemessage", ftypes.STRING, nil, nil, nil, "An order on the book has been cancel replaced")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.systemeventmessage", ftypes.STRING, nil, nil, nil, "Signals a market or data feed handler event")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.nordicequities.totalview.itch.v3.04.6.trademessage", ftypes.STRING, nil, nil, nil, "Execution details for a match involving non displayable order types")

-- Nasdaq NordicEquities TotalView 3.04.6 Session Messages
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nordicequities.totalview.itch.v3.04.6.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nordicequities.totalview.itch.v3.04.6.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NordicEquities TotalView Itch 3.04.6 Generated Fields
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_index = ProtoField.new("Message Index", "nasdaq.nordicequities.totalview.itch.v3.04.6.messageindex", ftypes.UINT16)
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nordicequities.totalview.itch.v3.04.6.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NordicEquities TotalView Itch 3.04.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NordicEquities TotalView Itch 3.04.6 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NordicEquities TotalView Itch 3.04.6 Show Options
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_headers then
    show.headers = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_structs then
    show.structs = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_indexes then
    show.indexes = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_sequences then
    show.sequences = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.show_sequences
  end
  if nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format ~= omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.timestamp_format then
    nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.prefs.timestamp_format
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
-- Nasdaq NordicEquities TotalView Itch 3.04.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Add Quantity: Lit volume of the aggressive order added to the book

nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity = {}

-- Size: Add Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.size = 4

-- Parse: Add Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.parse = TvbRange.uint

-- Display: Add Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.display = function(value)
  return "Add Quantity: "..value
end

-- Dissect: Add Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressing Side: Side of the incoming aggressive order

nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side = {}

-- Size: Aggressing Side
nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.size = 1

-- Parse: Aggressing Side
nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.parse = TvbRange.string

-- Display: Aggressing Side
nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.display = function(value)
  if value == "B" then
    return "Aggressing Side: Buy (B)"
  end
  if value == "S" then
    return "Aggressing Side: Sell (S)"
  end
  if value == " " then
    return "Aggressing Side: None (<whitespace>)"
  end

  return "Aggressing Side: Unknown("..value..")"
end

-- Dissect: Aggressing Side
nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.aggressing_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aod Mic: Venue Mic if an auction on demand order book applies

nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic = {}

-- Size: Aod Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.size = 4

-- Display: Aod Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.display = function(value)
  return "Aod Mic: "..value
end

-- Dissect: Aod Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.aod_mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attribution: Market participant identifier of the order

nasdaq_nordicequities_totalview_itch_v3_04_6.attribution = {}

-- Size: Attribution
nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.size = 4

-- Display: Attribution
nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Avd Quantity: Shares matched in the cross with an auction volume discovery order per side

nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity = {}

-- Size: Avd Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.size = 4

-- Parse: Avd Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.parse = TvbRange.uint

-- Display: Avd Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.display = function(value)
  return "Avd Quantity: "..value
end

-- Dissect: Avd Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.avd_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Price: Best ask price, or zero if the book is crossed

nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price = {}

-- Size: Best Ask Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.size = 4

-- Parse: Best Ask Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.parse = TvbRange.uint

-- Display: Best Ask Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.display = function(value)
  return "Best Ask Price: "..value
end

-- Translate: Best Ask Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Ask Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Quantity: Ask volume at top of book

nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity = {}

-- Size: Best Ask Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.size = 8

-- Parse: Best Ask Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.parse = TvbRange.uint64

-- Display: Best Ask Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.display = function(value)
  return "Best Ask Quantity: "..value
end

-- Dissect: Best Ask Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_ask_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Best bid price, or zero if the book is crossed

nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price = {}

-- Size: Best Bid Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.size = 4

-- Parse: Best Bid Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.parse = TvbRange.uint

-- Display: Best Bid Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Translate: Best Bid Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Bid Price
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Quantity: Bid volume at top of book

nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity = {}

-- Size: Best Bid Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.size = 8

-- Parse: Best Bid Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.parse = TvbRange.uint64

-- Display: Best Bid Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.display = function(value)
  return "Best Bid Quantity: "..value
end

-- Dissect: Best Bid Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.best_bid_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: The type of order being added

nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy Order (B)",
  ["S"] = "Buy Sell Indicator: Sell Order (S)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity: Number of shares removed from the display size

nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity = {}

-- Size: Canceled Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.size = 4

-- Parse: Canceled Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.parse = TvbRange.uint

-- Display: Canceled Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.display = function(value)
  return "Canceled Quantity: "..value
end

-- Dissect: Canceled Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.canceled_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Level: The level the cross is being generated for

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level = {}

-- Size: Cross Level
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.size = 1

-- Parse: Cross Level
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.parse = TvbRange.string

-- Display: Cross Level
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.labels = {
  ["B"] = "Cross Level: Buy (B)",
  ["S"] = "Cross Level: Sell (S)",
  ["M"] = "Cross Level: Mid (M)",
  ["L"] = "Cross Level: Limit (L)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.labels[value] or "Cross Level: Unknown("..value..")"
end

-- Dissect: Cross Level
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Price: The price at which the cross occurred

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price = {}

-- Size: Cross Price
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.size = 4

-- Parse: Cross Price
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.parse = TvbRange.uint

-- Display: Cross Price
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.display = function(value)
  return "Cross Price: "..value
end

-- Translate: Cross Price
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Cross Price
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The cross session the message is generated for

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type = {}

-- Size: Cross Type
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.labels = {
  ["O"] = "Cross Type: Opening Cross (O)",
  ["I"] = "Cross Type: Scheduled Intraday Cross (I)",
  ["C"] = "Cross Type: Closing Cross (C)",
  ["H"] = "Cross Type: Cross For Halted Securities (H)",
  ["A"] = "Cross Type: Auction On Demand (A)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency of the notional amount

nasdaq_nordicequities_totalview_itch_v3_04_6.currency = {}

-- Size: Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.currency.size = 3

-- Display: Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equilibrium Price: Equilibrium price if the order book is crossed

nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price = {}

-- Size: Equilibrium Price
nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.size = 4

-- Parse: Equilibrium Price
nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.parse = TvbRange.uint

-- Display: Equilibrium Price
nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.display = function(value)
  return "Equilibrium Price: "..value
end

-- Translate: Equilibrium Price
nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Equilibrium Price
nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: System event code

nasdaq_nordicequities_totalview_itch_v3_04_6.event_code = {}

-- Size: Event Code
nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.size = 1

-- Parse: Event Code
nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: The number of shares executed

nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity = {}

-- Size: Executed Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.size = 4

-- Parse: Executed Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extension: Whether the cross has been extended

nasdaq_nordicequities_totalview_itch_v3_04_6.extension = {}

-- Size: Extension
nasdaq_nordicequities_totalview_itch_v3_04_6.extension.size = 1

-- Parse: Extension
nasdaq_nordicequities_totalview_itch_v3_04_6.extension.parse = TvbRange.string

-- Display: Extension
nasdaq_nordicequities_totalview_itch_v3_04_6.extension.labels = {
  ["E"] = "Extension: Cross Extension (E)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.extension.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.extension.labels[value] or "Extension: Unknown("..value..")"
end

-- Dissect: Extension
nasdaq_nordicequities_totalview_itch_v3_04_6.extension.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.extension.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.extension.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.extension.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.extension, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: Highest or lowest price of the match

nasdaq_nordicequities_totalview_itch_v3_04_6.far_price = {}

-- Size: Far Price
nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.size = 4

-- Parse: Far Price
nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.parse = TvbRange.uint

-- Display: Far Price
nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.display = function(value)
  return "Far Price: "..value
end

-- Translate: Far Price
nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Far Price
nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Type of financial product

nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product = {}

-- Size: Financial Product
nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.size = 1

-- Parse: Financial Product
nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.labels = {
  [1] = "Financial Product: Stock (1)",
  [2] = "Financial Product: Equity Warrant (2)",
  [3] = "Financial Product: Equity Right (3)",
  [4] = "Financial Product: Bond (4)",
  [6] = "Financial Product: Lottery Bond Series (6)",
  [7] = "Financial Product: Convertible (7)",
  [8] = "Financial Product: Warrant (8)",
  [11] = "Financial Product: Unit Trust Certificate (11)",
  [12] = "Financial Product: Index Fund Unit (12)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hidden Quantity: Total hidden quantity matched

nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity = {}

-- Size: Hidden Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.size = 4

-- Parse: Hidden Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.parse = TvbRange.uint

-- Display: Hidden Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.display = function(value)
  return "Hidden Quantity: "..value
end

-- Dissect: Hidden Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.hidden_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: The market side of the order imbalance

nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders To Calculate (O)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Quantity: Shares not paired at the reference price

nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity = {}

-- Size: Imbalance Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.size = 8

-- Parse: Imbalance Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.parse = TvbRange.uint64

-- Display: Imbalance Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.display = function(value)
  return "Imbalance Quantity: "..value
end

-- Dissect: Imbalance Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.imbalance_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: Isin code identifying security

nasdaq_nordicequities_totalview_itch_v3_04_6.isin = {}

-- Size: Isin
nasdaq_nordicequities_totalview_itch_v3_04_6.isin.size = 12

-- Display: Isin
nasdaq_nordicequities_totalview_itch_v3_04_6.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_nordicequities_totalview_itch_v3_04_6.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Market segment this order book belongs to

nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id = {}

-- Size: Market Segment Id
nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.size = 2

-- Parse: Market Segment Id
nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.parse = TvbRange.uint

-- Display: Market Segment Id
nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.display = function(value)
  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Day unique match number of this execution

nasdaq_nordicequities_totalview_itch_v3_04_6.match_number = {}

-- Size: Match Number
nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size = 4

-- Parse: Match Number
nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.parse = TvbRange.uint

-- Display: Match Number
nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nordicequities_totalview_itch_v3_04_6.message_count = {}

-- Size: Message Count
nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.size = 2

-- Parse: Message Count
nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nordicequities_totalview_itch_v3_04_6.message_length = {}

-- Size: Message Length
nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.size = 2

-- Parse: Message Length
nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nordicequities_totalview_itch_v3_04_6.message_type = {}

-- Size: Message Type
nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.size = 1

-- Parse: Message Type
nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["H"] = "Message Type: Order Book Trading Action Message (H)",
  ["R"] = "Message Type: Order Book Directory Message (R)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["F"] = "Message Type: Add Order Mpid Attribution Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["Y"] = "Message Type: Order Book Flush Message (Y)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
  ["B"] = "Message Type: Broken Trade Message (B)",
  ["I"] = "Message Type: Noii Message (I)",
  ["J"] = "Message Type: Moii Message (J)",
  ["K"] = "Message Type: Execution Summary Message (K)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: Venue Mic if a lit order book applies

nasdaq_nordicequities_totalview_itch_v3_04_6.mic = {}

-- Size: Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.mic.size = 4

-- Display: Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.mic.display = function(value)
  return "Mic: "..value
end

-- Dissect: Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: The Mpid of the order, if public

nasdaq_nordicequities_totalview_itch_v3_04_6.mpid = {}

-- Size: Mpid
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.size = 4

-- Display: Mpid
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Counterparty: The Mpid of the counterparty, if public

nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty = {}

-- Size: Mpid Counterparty
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.size = 4

-- Display: Mpid Counterparty
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.display = function(value)
  return "Mpid Counterparty: "..value
end

-- Dissect: Mpid Counterparty
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid_counterparty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Owner: The Mpid of the order, if public

nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner = {}

-- Size: Mpid Owner
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.size = 4

-- Display: Mpid Owner
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.display = function(value)
  return "Mpid Owner: "..value
end

-- Dissect: Mpid Owner
nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.mpid_owner, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier For Calculating Quantity In Measurement Unit: Multiplier to calculate quantity in
-- measurement units

nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit = {}

-- Size: Multiplier For Calculating Quantity In Measurement Unit
nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.size = 8

-- Parse: Multiplier For Calculating Quantity In Measurement Unit
nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.parse = TvbRange.uint64

-- Display: Multiplier For Calculating Quantity In Measurement Unit
nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.display = function(value)
  return "Multiplier For Calculating Quantity In Measurement Unit: "..value
end

-- Translate: Multiplier For Calculating Quantity In Measurement Unit
nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Multiplier For Calculating Quantity In Measurement Unit
nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.multiplier_for_calculating_quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Reference Number: New reference number for this order

nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number = {}

-- Size: New Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.size = 8

-- Parse: New Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.parse = TvbRange.uint64

-- Display: New Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.display = function(value)
  return "New Order Reference Number: "..value
end

-- Dissect: New Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.new_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nordic Mid Mic: Venue Mic if a Nordic At Mid order book applies

nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic = {}

-- Size: Nordic Mid Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.size = 4

-- Display: Nordic Mid Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.display = function(value)
  return "Nordic Mid Mic: "..value
end

-- Dissect: Nordic Mid Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.nordic_mid_mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notation Of Qty: Measurement units the quantity is expressed in

nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty = {}

-- Size: Notation Of Qty
nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.size = 4

-- Display: Notation Of Qty
nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.display = function(value)
  return "Notation Of Qty: "..value
end

-- Dissect: Notation Of Qty
nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.notation_of_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Amount: Notional amount if specified

nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount = {}

-- Size: Notional Amount
nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.size = 8

-- Parse: Notional Amount
nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.parse = TvbRange.uint64

-- Display: Notional Amount
nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.display = function(value)
  return "Notional Amount: "..value
end

-- Translate: Notional Amount
nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Notional Amount
nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.notional_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Lit Executions: Total number of partial lit executions

nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions = {}

-- Size: Number Of Lit Executions
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.size = 2

-- Parse: Number Of Lit Executions
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.parse = TvbRange.uint

-- Display: Number Of Lit Executions
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.display = function(value)
  return "Number Of Lit Executions: "..value
end

-- Dissect: Number Of Lit Executions
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.number_of_lit_executions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades: Number of trades in the cross

nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades = {}

-- Size: Number Of Trades
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.size = 4

-- Parse: Number Of Trades
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.parse = TvbRange.uint

-- Display: Number Of Trades
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book: Order book id

nasdaq_nordicequities_totalview_itch_v3_04_6.order_book = {}

-- Size: Order Book
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size = 4

-- Parse: Order Book
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.parse = TvbRange.uint

-- Display: Order Book
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.display = function(value)
  return "Order Book: "..value
end

-- Dissect: Order Book
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: Unique reference number assigned to the new order

nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Reference Number: Reference number of the order being replaced

nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number = {}

-- Size: Original Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.size = 8

-- Parse: Original Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.parse = TvbRange.uint64

-- Display: Original Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.display = function(value)
  return "Original Order Reference Number: "..value
end

-- Dissect: Original Order Reference Number
nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.original_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Quantity: Shares eligible to match at the reference price

nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity = {}

-- Size: Paired Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.size = 8

-- Parse: Paired Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.parse = TvbRange.uint64

-- Display: Paired Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.display = function(value)
  return "Paired Quantity: "..value
end

-- Dissect: Paired Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.paired_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Buyer: The Mpid of the buyer, if public

nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer = {}

-- Size: Participant Id Buyer
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.size = 4

-- Display: Participant Id Buyer
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.display = function(value)
  return "Participant Id Buyer: "..value
end

-- Dissect: Participant Id Buyer
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.participant_id_buyer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Seller: The Mpid of the seller, if public

nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller = {}

-- Size: Participant Id Seller
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.size = 4

-- Display: Participant Id Seller
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.display = function(value)
  return "Participant Id Seller: "..value
end

-- Dissect: Participant Id Seller
nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.participant_id_seller, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Display price of the new order

nasdaq_nordicequities_totalview_itch_v3_04_6.price = {}

-- Size: Price
nasdaq_nordicequities_totalview_itch_v3_04_6.price.size = 4

-- Parse: Price
nasdaq_nordicequities_totalview_itch_v3_04_6.price.parse = TvbRange.uint

-- Display: Price
nasdaq_nordicequities_totalview_itch_v3_04_6.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_nordicequities_totalview_itch_v3_04_6.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_nordicequities_totalview_itch_v3_04_6.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation: Populated with M if price is monetary value

nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation = {}

-- Size: Price Notation
nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.size = 1

-- Parse: Price Notation
nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.parse = TvbRange.string

-- Display: Price Notation
nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.labels = {
  ["M"] = "Price Notation: Monetary Value (M)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.labels[value] or "Price Notation: Unknown("..value..")"
end

-- Dissect: Price Notation
nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Whether the execution should be reflected in statistics

nasdaq_nordicequities_totalview_itch_v3_04_6.printable = {}

-- Size: Printable
nasdaq_nordicequities_totalview_itch_v3_04_6.printable.size = 1

-- Parse: Printable
nasdaq_nordicequities_totalview_itch_v3_04_6.printable.parse = TvbRange.string

-- Display: Printable
nasdaq_nordicequities_totalview_itch_v3_04_6.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.printable.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nasdaq_nordicequities_totalview_itch_v3_04_6.printable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.printable.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.printable.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pure Stream Mic: Venue Mic if a PureStream order book applies

nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic = {}

-- Size: Pure Stream Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.size = 4

-- Display: Pure Stream Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.display = function(value)
  return "Pure Stream Mic: "..value
end

-- Dissect: Pure Stream Mic
nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.pure_stream_mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Total number of shares in the order

nasdaq_nordicequities_totalview_itch_v3_04_6.quantity = {}

-- Size: Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size = 4

-- Parse: Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.parse = TvbRange.uint

-- Display: Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Halt reason code

nasdaq_nordicequities_totalview_itch_v3_04_6.reason = {}

-- Size: Reason
nasdaq_nordicequities_totalview_itch_v3_04_6.reason.size = 4

-- Display: Reason
nasdaq_nordicequities_totalview_itch_v3_04_6.reason.display = function(value)
  if value == "TH" then
    return "Reason: Trading Halt (TH)"
  end
  if value == "RH" then
    return "Reason: Regulatory Halt (RH)"
  end
  if value == "MH" then
    return "Reason: Matching Halt (MH)"
  end
  if value == "TS" then
    return "Reason: Technical Stop (TS)"
  end
  if value == "KO" then
    return "Reason: Trading Halt Knock Out (KO)"
  end
  if value == "VHD" then
    return "Reason: Volatility Halt Dynamic (VHD)"
  end
  if value == "VHS" then
    return "Reason: Volatility Halt Static (VHS)"
  end
  if value == "MMM" then
    return "Reason: Market Maker Missing (MMM)"
  end
  if value == "UNQ" then
    return "Reason: Underlying Not Quoted (UNQ)"
  end
  if value == "RES" then
    return "Reason: Resting Mode (RES)"
  end
  if value == "ET" then
    return "Reason: Early Termination (ET)"
  end
  if value == "" then
    return "Reason: Reason Not Available (<whitespace>)"
  end

  return "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nordicequities_totalview_itch_v3_04_6.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares representing a round lot

nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number = {}

-- Size: Sequence Number
nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nordicequities_totalview_itch_v3_04_6.session = {}

-- Size: Session
nasdaq_nordicequities_totalview_itch_v3_04_6.session.size = 10

-- Display: Session
nasdaq_nordicequities_totalview_itch_v3_04_6.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nordicequities_totalview_itch_v3_04_6.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.session.size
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

  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stp Cancel Quantity: Quantity deleted due to self trade prevention

nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity = {}

-- Size: Stp Cancel Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.size = 4

-- Parse: Stp Cancel Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.parse = TvbRange.uint

-- Display: Stp Cancel Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.display = function(value)
  return "Stp Cancel Quantity: "..value
end

-- Dissect: Stp Cancel Quantity
nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.stp_cancel_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Human readable name of the security

nasdaq_nordicequities_totalview_itch_v3_04_6.symbol = {}

-- Size: Symbol
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.size = 16

-- Display: Symbol
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol State: Trading state of the order book

nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state = {}

-- Size: Symbol State
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.size = 1

-- Parse: Symbol State
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.parse = TvbRange.string

-- Display: Symbol State
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.labels = {
  ["C"] = "Symbol State: Closed (C)",
  ["P"] = "Symbol State: Pre Open (P)",
  ["O"] = "Symbol State: Opening Auction (O)",
  ["T"] = "Symbol State: Continuous Trading (T)",
  ["I"] = "Symbol State: Scheduled Intraday Auction (I)",
  ["L"] = "Symbol State: Closing Auction (L)",
  ["S"] = "Symbol State: Post Trade (S)",
  ["H"] = "Symbol State: Halted (H)",
  ["Q"] = "Symbol State: Auction Period (Q)",
  ["A"] = "Symbol State: Trading At Closing Price (A)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.labels[value] or "Symbol State: Unknown("..value..")"
end

-- Dissect: Symbol State
nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.symbol_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight

nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp = {}

-- Size: Timestamp
nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size = 8

-- Parse: Timestamp
nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Nasdaq Nordic internal tracking number

nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number = {}

-- Size: Tracking Number
nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: The price at which the order execution occurred

nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price = {}

-- Size: Trade Price
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.size = 4

-- Parse: Trade Price
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.parse = TvbRange.uint

-- Display: Trade Price
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.parse(range)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.translate(raw)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Where a non displayed order has been executed

nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type = {}

-- Size: Trade Type
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.size = 1

-- Parse: Trade Type
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.parse = TvbRange.string

-- Display: Trade Type
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.labels = {
  ["B"] = "Trade Type: Main Book (B)",
  ["S"] = "Trade Type: Nordic Mid (S)",
}

nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.display = function(value)
  return nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency = {}

-- Size: Trading Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trading_currency, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NordicEquities TotalView Itch 3.04.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Execution Summary Message: Summary information disseminated before the individual trades

nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message = {}

-- Size: Execution Summary Message
nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.size

-- Display: Execution Summary Message
nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Summary Message
nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Aggressing Side: Alpha
  index, aggressing_side = nasdaq_nordicequities_totalview_itch_v3_04_6.aggressing_side.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Hidden Quantity: Integer
  index, hidden_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.hidden_quantity.dissect(buffer, index, packet, parent)

  -- Stp Cancel Quantity: Integer
  index, stp_cancel_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.stp_cancel_quantity.dissect(buffer, index, packet, parent)

  -- Far Price: Price
  index, far_price = nasdaq_nordicequities_totalview_itch_v3_04_6.far_price.dissect(buffer, index, packet, parent)

  -- Add Quantity: Integer
  index, add_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.add_quantity.dissect(buffer, index, packet, parent)

  -- Number Of Lit Executions: Integer
  index, number_of_lit_executions = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_lit_executions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Summary Message
nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.execution_summary_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Moii Message: Auction on demand order imbalance indicator

nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message = {}

-- Size: Moii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.size

-- Display: Moii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Moii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Paired Quantity: Integer
  index, paired_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price (4)
  index, equilibrium_price = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.dissect(buffer, index, packet, parent)

  -- Cross Level: Alpha
  index, cross_level = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Moii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.moii_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Noii Message: Net order imbalance indicator disseminated during a cross auction

nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message = {}

-- Size: Noii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.size

-- Display: Noii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Noii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Paired Quantity: Integer
  index, paired_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.paired_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity: Integer
  index, imbalance_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_nordicequities_totalview_itch_v3_04_6.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price (4)
  index, equilibrium_price = nasdaq_nordicequities_totalview_itch_v3_04_6.equilibrium_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price (4)
  index, best_bid_price = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Bid Quantity: Integer
  index, best_bid_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.best_bid_quantity.dissect(buffer, index, packet, parent)

  -- Best Ask Price: Price (4)
  index, best_ask_price = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_price.dissect(buffer, index, packet, parent)

  -- Best Ask Quantity: Integer
  index, best_ask_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.best_ask_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Noii Message
nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.noii_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message: An execution has been broken and cannot be reinstated

nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size

-- Display: Broken Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Trade Message: The cross process has completed for a specific security

nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message = {}

-- Size: Cross Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.size

-- Display: Cross Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Cross Price: Price (4)
  index, cross_price = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_type.dissect(buffer, index, packet, parent)

  -- Number Of Trades: Integer
  index, number_of_trades = nasdaq_nordicequities_totalview_itch_v3_04_6.number_of_trades.dissect(buffer, index, packet, parent)

  -- Avd Quantity: Integer
  index, avd_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.avd_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cross_trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Execution details for a match involving non displayable order types

nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message = {}

-- Size: Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.size

-- Display: Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_type.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect(buffer, index, packet, parent)

  -- Trade Price: Price (4)
  index, trade_price = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.dissect(buffer, index, packet, parent)

  -- Participant Id Buyer: Alpha-numeric
  index, participant_id_buyer = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_buyer.dissect(buffer, index, packet, parent)

  -- Participant Id Seller: Alpha-numeric
  index, participant_id_seller = nasdaq_nordicequities_totalview_itch_v3_04_6.participant_id_seller.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replace Message: An order on the book has been cancel replaced

nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message = {}

-- Size: Order Replace Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.price.size

-- Display: Order Replace Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Integer
  index, original_order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Integer
  index, new_order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nordicequities_totalview_itch_v3_04_6.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_replace_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Flush Message: An order book is flushed and all orders removed

nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message = {}

-- Size: Order Book Flush Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size

-- Display: Order Book Flush Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Flush Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Flush Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_flush_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: An order on the book being cancelled in full

nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message = {}

-- Size: Order Delete Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size

-- Display: Order Delete Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_delete_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: An order on the book modified by a partial cancellation

nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.size

-- Display: Order Cancel Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Canceled Quantity: Integer
  index, canceled_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.canceled_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: An order executed at a price different to its display price

nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.printable.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.size

-- Display: Order Executed With Price Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_nordicequities_totalview_itch_v3_04_6.printable.dissect(buffer, index, packet, parent)

  -- Trade Price: Price (4)
  index, trade_price = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_price.dissect(buffer, index, packet, parent)

  -- Mpid Owner: Alpha-numeric
  index, mpid_owner = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_owner.dissect(buffer, index, packet, parent)

  -- Mpid Counterparty: Alpha-numeric
  index, mpid_counterparty = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Sent whenever an order on the book is executed in whole or in part

nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message = {}

-- Size: Order Executed Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.size

-- Display: Order Executed Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_totalview_itch_v3_04_6.match_number.dissect(buffer, index, packet, parent)

  -- Mpid: Alpha-numeric
  index, mpid = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid.dissect(buffer, index, packet, parent)

  -- Mpid Counterparty: Alpha-numeric
  index, mpid_counterparty = nasdaq_nordicequities_totalview_itch_v3_04_6.mpid_counterparty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_executed_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Mpid Attribution Message: An order added to the book with Mpid attribution

nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message = {}

-- Size: Add Order Mpid Attribution Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.price.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.size

-- Display: Add Order Mpid Attribution Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Mpid Attribution Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nordicequities_totalview_itch_v3_04_6.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha-numeric
  index, attribution = nasdaq_nordicequities_totalview_itch_v3_04_6.attribution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Mpid Attribution Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_order_mpid_attribution_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An order added to the book without Mpid attribution

nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message = {}

-- Size: Add Order Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.price.size

-- Display: Add Order Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_totalview_itch_v3_04_6.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nordicequities_totalview_itch_v3_04_6.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_totalview_itch_v3_04_6.quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nordicequities_totalview_itch_v3_04_6.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.add_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Note Codes Bit Field 8: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8 = {}

-- Size: Note Codes Bit Field 8
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.size = 1

-- Parse: Note Codes Bit Field 8
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 8
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.display = function(range, value, packet, parent)
  local flags = {}


  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 8
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.bits = function(range, value, packet, parent)

  -- Reserved 18: 8 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_18, range, value)
end

-- Dissect: Note Codes Bit Field 8
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_8, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 7: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7 = {}

-- Size: Note Codes Bit Field 7
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.size = 1

-- Parse: Note Codes Bit Field 7
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 7
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.display = function(range, value, packet, parent)
  local flags = {}


  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 7
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.bits = function(range, value, packet, parent)

  -- Reserved 18: 8 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_18, range, value)
end

-- Dissect: Note Codes Bit Field 7
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_7, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 6: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6 = {}

-- Size: Note Codes Bit Field 6
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.size = 1

-- Parse: Note Codes Bit Field 6
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 6
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.display = function(range, value, packet, parent)
  local flags = {}


  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 6
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.bits = function(range, value, packet, parent)

  -- Reserved 18: 8 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_18, range, value)
end

-- Dissect: Note Codes Bit Field 6
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_6, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 5: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5 = {}

-- Size: Note Codes Bit Field 5
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.size = 1

-- Parse: Note Codes Bit Field 5
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 5
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Em Exceptional Circumstances Related To Market Maker flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Em Exceptional Circumstances Related To Market Maker"
  end
  -- Is Un Underlying Not Quoted flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Un Underlying Not Quoted"
  end
  -- Is Da Digital Asset flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Da Digital Asset"
  end
  -- Is Kn Knock Out Buy Back Into Next Trading Day flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Kn Knock Out Buy Back Into Next Trading Day"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 5
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.bits = function(range, value, packet, parent)

  -- Em Exceptional Circumstances Related To Market Maker: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.em_exceptional_circumstances_related_to_market_maker, range, value)

  -- Un Underlying Not Quoted: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.un_underlying_not_quoted, range, value)

  -- Da Digital Asset: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.da_digital_asset, range, value)

  -- Kn Knock Out Buy Back Into Next Trading Day: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.kn_knock_out_buy_back_into_next_trading_day, range, value)

  -- Reserved 58: 4 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_58, range, value)
end

-- Dissect: Note Codes Bit Field 5
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_5, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 4: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4 = {}

-- Size: Note Codes Bit Field 4
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.size = 1

-- Parse: Note Codes Bit Field 4
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 4
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bb Buy Back flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Bb Buy Back"
  end
  -- Is Ce Capped By Esma flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ce Capped By Esma"
  end
  -- Is Pd Price Discrepancy Historical Average Share Classes flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Pd Price Discrepancy Historical Average Share Classes"
  end
  -- Is Sm Stressed Market flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Sm Stressed Market"
  end
  -- Is Ew Market Wide Exceptional Circumstance flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Ew Market Wide Exceptional Circumstance"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 4
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.bits = function(range, value, packet, parent)

  -- Bb Buy Back: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.bb_buy_back, range, value)

  -- Reserved 23: 2 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_23, range, value)

  -- Ce Capped By Esma: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ce_capped_by_esma, range, value)

  -- Reserved 5: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.reserved_5, range, value)

  -- Pd Price Discrepancy Historical Average Share Classes: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.pd_price_discrepancy_historical_average_share_classes, range, value)

  -- Sm Stressed Market: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sm_stressed_market, range, value)

  -- Ew Market Wide Exceptional Circumstance: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ew_market_wide_exceptional_circumstance, range, value)
end

-- Dissect: Note Codes Bit Field 4
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_4, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 3: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3 = {}

-- Size: Note Codes Bit Field 3
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.size = 1

-- Parse: Note Codes Bit Field 3
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 3
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Ss Excluding Comb Split Redemption Share flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Ss Excluding Comb Split Redemption Share"
  end
  -- Is Fn First North Company flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Fn First North Company"
  end
  -- Is Ob Observation Status flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Ob Observation Status"
  end
  -- Is Xd Excluding Dividend flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Xd Excluding Dividend"
  end
  -- Is Fe Foreign Non Eueea Entity flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Fe Foreign Non Eueea Entity"
  end
  -- Is So Sold Out Buy Back flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "So Sold Out Buy Back"
  end
  -- Is Sk Soft Knock flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Sk Soft Knock"
  end
  -- Is Kb Knock Out Buy Back flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Kb Knock Out Buy Back"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 3
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.bits = function(range, value, packet, parent)

  -- Ss Excluding Comb Split Redemption Share: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ss_excluding_comb_split_redemption_share, range, value)

  -- Fn First North Company: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.fn_first_north_company, range, value)

  -- Ob Observation Status: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ob_observation_status, range, value)

  -- Xd Excluding Dividend: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.xd_excluding_dividend, range, value)

  -- Fe Foreign Non Eueea Entity: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.fe_foreign_non_eueea_entity, range, value)

  -- So Sold Out Buy Back: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.so_sold_out_buy_back, range, value)

  -- Sk Soft Knock: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sk_soft_knock, range, value)

  -- Kb Knock Out Buy Back: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.kb_knock_out_buy_back, range, value)
end

-- Dissect: Note Codes Bit Field 3
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_3, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 2: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2 = {}

-- Size: Note Codes Bit Field 2
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.size = 1

-- Parse: Note Codes Bit Field 2
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 2
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Br Company Bankruptcy flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Br Company Bankruptcy"
  end
  -- Is Su Suspension flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Su Suspension"
  end
  -- Is Rl Removal From Listing In Process flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Rl Removal From Listing In Process"
  end
  -- Is Sl Other Surveillance List Reason flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Sl Other Surveillance List Reason"
  end
  -- Is To A Significant Reverse Takeover Pending flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "To A Significant Reverse Takeover Pending"
  end
  -- Is Cs Cent Shares flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Cs Cent Shares"
  end
  -- Is Rs Reversed Split flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Rs Reversed Split"
  end
  -- Is Bs Excluding Comb Bonus Split flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Bs Excluding Comb Bonus Split"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 2
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.bits = function(range, value, packet, parent)

  -- Br Company Bankruptcy: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.br_company_bankruptcy, range, value)

  -- Su Suspension: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.su_suspension, range, value)

  -- Rl Removal From Listing In Process: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.rl_removal_from_listing_in_process, range, value)

  -- Sl Other Surveillance List Reason: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sl_other_surveillance_list_reason, range, value)

  -- To A Significant Reverse Takeover Pending: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.to_a_significant_reverse_takeover_pending, range, value)

  -- Cs Cent Shares: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.cs_cent_shares, range, value)

  -- Rs Reversed Split: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.rs_reversed_split, range, value)

  -- Bs Excluding Comb Bonus Split: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.bs_excluding_comb_bonus_split, range, value)
end

-- Dissect: Note Codes Bit Field 2
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_2, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Note Codes Bit Field 1: Note codes, logical Or is used to identify multiple note codes

nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1 = {}

-- Size: Note Codes Bit Field 1
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.size = 1

-- Parse: Note Codes Bit Field 1
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.parse = TvbRange.le_uint

-- Display: Note Codes Bit Field 1
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Nm New Market Company flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Nm New Market Company"
  end
  -- Is Xr Excluding Participating In Rights flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Xr Excluding Participating In Rights"
  end
  -- Is Sp Excluding Participating In Split flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Sp Excluding Participating In Split"
  end
  -- Is Po Company Subject To Public Offer flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Po Company Subject To Public Offer"
  end
  -- Is Ud Under Drawing flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Ud Under Drawing"
  end
  -- Is Sr Excluding Comb Split And Issue Rights flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Sr Excluding Comb Split And Issue Rights"
  end
  -- Is Ul Un Listed flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Ul Un Listed"
  end
  -- Is Wi When Issued flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Wi When Issued"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Note Codes Bit Field 1
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.bits = function(range, value, packet, parent)

  -- Nm New Market Company: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.nm_new_market_company, range, value)

  -- Xr Excluding Participating In Rights: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.xr_excluding_participating_in_rights, range, value)

  -- Sp Excluding Participating In Split: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sp_excluding_participating_in_split, range, value)

  -- Po Company Subject To Public Offer: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.po_company_subject_to_public_offer, range, value)

  -- Ud Under Drawing: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ud_under_drawing, range, value)

  -- Sr Excluding Comb Split And Issue Rights: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.sr_excluding_comb_split_and_issue_rights, range, value)

  -- Ul Un Listed: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.ul_un_listed, range, value)

  -- Wi When Issued: 1 Bit
  tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.wi_when_issued, range, value)
end

-- Dissect: Note Codes Bit Field 1
nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.parse(range)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.note_codes_bit_field_1, range, display)

  if show.structs then
    nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Book Directory Message: Disseminated for all active order books at the start of each
-- trading day

nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message = {}

-- Size: Order Book Directory Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.isin.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.mic.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.currency.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.size

-- Display: Order Book Directory Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha-numeric
  index, symbol = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol.dissect(buffer, index, packet, parent)

  -- Isin: Alpha-numeric
  index, isin = nasdaq_nordicequities_totalview_itch_v3_04_6.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Integer
  index, financial_product = nasdaq_nordicequities_totalview_itch_v3_04_6.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nordicequities_totalview_itch_v3_04_6.trading_currency.dissect(buffer, index, packet, parent)

  -- Mic: Alpha
  index, mic = nasdaq_nordicequities_totalview_itch_v3_04_6.mic.dissect(buffer, index, packet, parent)

  -- Market Segment Id: Integer
  index, market_segment_id = nasdaq_nordicequities_totalview_itch_v3_04_6.market_segment_id.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 1: Struct of 8 fields
  index, note_codes_bit_field_1 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_1.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 2: Struct of 8 fields
  index, note_codes_bit_field_2 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_2.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 3: Struct of 8 fields
  index, note_codes_bit_field_3 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_3.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 4: Struct of 7 fields
  index, note_codes_bit_field_4 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_4.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 5: Struct of 5 fields
  index, note_codes_bit_field_5 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_5.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 6: Struct of 1 fields
  index, note_codes_bit_field_6 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_6.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 7: Struct of 1 fields
  index, note_codes_bit_field_7 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_7.dissect(buffer, index, packet, parent)

  -- Note Codes Bit Field 8: Struct of 1 fields
  index, note_codes_bit_field_8 = nasdaq_nordicequities_totalview_itch_v3_04_6.note_codes_bit_field_8.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nordicequities_totalview_itch_v3_04_6.round_lot_size.dissect(buffer, index, packet, parent)

  -- Nordic Mid Mic: Alpha
  index, nordic_mid_mic = nasdaq_nordicequities_totalview_itch_v3_04_6.nordic_mid_mic.dissect(buffer, index, packet, parent)

  -- Aod Mic: Alpha
  index, aod_mic = nasdaq_nordicequities_totalview_itch_v3_04_6.aod_mic.dissect(buffer, index, packet, parent)

  -- Notation Of Qty: Alpha
  index, notation_of_qty = nasdaq_nordicequities_totalview_itch_v3_04_6.notation_of_qty.dissect(buffer, index, packet, parent)

  -- Notional Amount: Price(5)
  index, notional_amount = nasdaq_nordicequities_totalview_itch_v3_04_6.notional_amount.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = nasdaq_nordicequities_totalview_itch_v3_04_6.currency.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = nasdaq_nordicequities_totalview_itch_v3_04_6.price_notation.dissect(buffer, index, packet, parent)

  -- Multiplier For Calculating Quantity In Measurement Unit: Price(6)
  index, multiplier_for_calculating_quantity_in_measurement_unit = nasdaq_nordicequities_totalview_itch_v3_04_6.multiplier_for_calculating_quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Pure Stream Mic: Alpha
  index, pure_stream_mic = nasdaq_nordicequities_totalview_itch_v3_04_6.pure_stream_mic.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Directory Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_directory_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Trading Action Message: Indicates the current trading status of a security

nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message = {}

-- Size: Order Book Trading Action Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.extension.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.reason.size

-- Display: Order Book Trading Action Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Trading Action Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book.dissect(buffer, index, packet, parent)

  -- Symbol State: Alpha-numeric
  index, symbol_state = nasdaq_nordicequities_totalview_itch_v3_04_6.symbol_state.dissect(buffer, index, packet, parent)

  -- Extension: Alpha
  index, extension = nasdaq_nordicequities_totalview_itch_v3_04_6.extension.dissect(buffer, index, packet, parent)

  -- Reason: Alpha-numeric
  index, reason = nasdaq_nordicequities_totalview_itch_v3_04_6.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Trading Action Message
nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.order_book_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Signals a market or data feed handler event

nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message = {}

-- Size: System Event Message
nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.size

-- Display: System Event Message
nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_totalview_itch_v3_04_6.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_totalview_itch_v3_04_6.tracking_number.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha-numeric
  index, event_code = nasdaq_nordicequities_totalview_itch_v3_04_6.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nordicequities_totalview_itch_v3_04_6.payload = {}

-- Dispatch: Payload
nasdaq_nordicequities_totalview_itch_v3_04_6.payload.dispatch = {
  ["S"] = nasdaq_nordicequities_totalview_itch_v3_04_6.system_event_message.dissect,
  ["H"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_trading_action_message.dissect,
  ["R"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_directory_message.dissect,
  ["A"] = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_message.dissect,
  ["F"] = nasdaq_nordicequities_totalview_itch_v3_04_6.add_order_mpid_attribution_message.dissect,
  ["E"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_message.dissect,
  ["C"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_executed_with_price_message.dissect,
  ["X"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_cancel_message.dissect,
  ["D"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_delete_message.dissect,
  ["Y"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_book_flush_message.dissect,
  ["U"] = nasdaq_nordicequities_totalview_itch_v3_04_6.order_replace_message.dissect,
  ["P"] = nasdaq_nordicequities_totalview_itch_v3_04_6.trade_message.dissect,
  ["Q"] = nasdaq_nordicequities_totalview_itch_v3_04_6.cross_trade_message.dissect,
  ["B"] = nasdaq_nordicequities_totalview_itch_v3_04_6.broken_trade_message.dissect,
  ["I"] = nasdaq_nordicequities_totalview_itch_v3_04_6.noii_message.dissect,
  ["J"] = nasdaq_nordicequities_totalview_itch_v3_04_6.moii_message.dissect,
  ["K"] = nasdaq_nordicequities_totalview_itch_v3_04_6.execution_summary_message.dissect,
}

-- Dissect: Payload
nasdaq_nordicequities_totalview_itch_v3_04_6.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nordicequities_totalview_itch_v3_04_6.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nordicequities_totalview_itch_v3_04_6.message_header = {}

-- Size: Message Header
nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.size

-- Display: Message Header
nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nordicequities_totalview_itch_v3_04_6.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 17 values
  index, message_type = nasdaq_nordicequities_totalview_itch_v3_04_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nordicequities_totalview_itch_v3_04_6.message = {}

-- Read runtime size of: Message
nasdaq_nordicequities_totalview_itch_v3_04_6.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nordicequities_totalview_itch_v3_04_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nordicequities_totalview_itch_v3_04_6.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nordicequities_totalview_itch_v3_04_6.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message_sequence_number, UInt64.new(nasdaq_nordicequities_totalview_itch_v3_04_6.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nordicequities_totalview_itch_v3_04_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 17 branches
  index = nasdaq_nordicequities_totalview_itch_v3_04_6.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nordicequities_totalview_itch_v3_04_6.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nordicequities_totalview_itch_v3_04_6.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.message, buffer(offset, 0))
    local current = nasdaq_nordicequities_totalview_itch_v3_04_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicequities_totalview_itch_v3_04_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nordicequities_totalview_itch_v3_04_6.end_of_session = {}

-- Display: End Of Session
nasdaq_nordicequities_totalview_itch_v3_04_6.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nordicequities_totalview_itch_v3_04_6.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nordicequities_totalview_itch_v3_04_6.heartbeat = {}

-- Display: Heartbeat
nasdaq_nordicequities_totalview_itch_v3_04_6.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nordicequities_totalview_itch_v3_04_6.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_totalview_itch_v3_04_6.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nordicequities_totalview_itch_v3_04_6.messages = {}

-- Dispatch: Messages
nasdaq_nordicequities_totalview_itch_v3_04_6.messages.dispatch = {
  [0] = nasdaq_nordicequities_totalview_itch_v3_04_6.heartbeat.dissect,
  [65535] = nasdaq_nordicequities_totalview_itch_v3_04_6.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nordicequities_totalview_itch_v3_04_6.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nordicequities_totalview_itch_v3_04_6.messages.dispatch[message_count]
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
    offset = nasdaq_nordicequities_totalview_itch_v3_04_6.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header = {}

-- Size: Packet Header
nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.size =
  nasdaq_nordicequities_totalview_itch_v3_04_6.session.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.size + 
  nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.size

-- Display: Packet Header
nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nordicequities_totalview_itch_v3_04_6.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nordicequities_totalview_itch_v3_04_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nordicequities_totalview_itch_v3_04_6.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nordicequities_totalview_itch_v3_04_6.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nordicequities_totalview_itch_v3_04_6.packet = {}

-- Verify required size of Udp packet
nasdaq_nordicequities_totalview_itch_v3_04_6.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.size
end

-- Dissect Packet
nasdaq_nordicequities_totalview_itch_v3_04_6.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nordicequities_totalview_itch_v3_04_6.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nordicequities_totalview_itch_v3_04_6.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nordicequities_totalview_itch_v3_04_6.init()
end

-- Dissector for Nasdaq NordicEquities TotalView Itch 3.04.6
function omi_nasdaq_nordicequities_totalview_itch_v3_04_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nordicequities_totalview_itch_v3_04_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nordicequities_totalview_itch_v3_04_6, buffer(), omi_nasdaq_nordicequities_totalview_itch_v3_04_6.description, "("..buffer:len().." Bytes)")
  return nasdaq_nordicequities_totalview_itch_v3_04_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NordicEquities TotalView Itch 3.04.6 (Udp)
local function omi_nasdaq_nordicequities_totalview_itch_v3_04_6_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicequities_totalview_itch_v3_04_6.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicequities_totalview_itch_v3_04_6
  omi_nasdaq_nordicequities_totalview_itch_v3_04_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NordicEquities TotalView Itch 3.04.6
omi_nasdaq_nordicequities_totalview_itch_v3_04_6:register_heuristic("udp", omi_nasdaq_nordicequities_totalview_itch_v3_04_6_udp_heuristic)

-- Register Nasdaq NordicEquities TotalView Itch 3.04.6 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nordicequities_totalview_itch_v3_04_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.04.6
--   Date: Tuesday, June 2, 2026
--   Specification: Nordic-Equity-TotalView-ITCH 3.04.6.pdf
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
