-----------------------------------------------------------------------
-- Euronext Optiq DropCopyGateway Sbe v6.70 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Euronext
--   Version: 6.70
--   Publication: Monday, September 28, 2026
--   Model: Euronext.Optiq.DropCopyGateway.Sbe.v6.70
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

-- Euronext Optiq DropCopyGateway Sbe 6.70 Protocol
local omi_euronext_optiq_dropcopygateway_sbe_v6_70 = Proto("Omi.Euronext.Optiq.DropCopyGateway.Sbe.v6.70", "Euronext Optiq DropCopyGateway Sbe 6.70")

-- Protocol table
local euronext_optiq_dropcopygateway_sbe_v6_70 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Euronext Optiq DropCopyGateway Sbe 6.70 Fields
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.access_flag = ProtoField.new("Access Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.accessflag", ftypes.UINT8, nil, nil, nil, "accessFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_number = ProtoField.new("Account Number", "euronext.optiq.dropcopygateway.sbe.v6.70.accountnumber", ftypes.STRING, nil, nil, nil, "accountNumber")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type = ProtoField.new("Account Type", "euronext.optiq.dropcopygateway.sbe.v6.70.accounttype", ftypes.UINT8, nil, nil, nil, "accountType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_cross = ProtoField.new("Account Type Cross", "euronext.optiq.dropcopygateway.sbe.v6.70.accounttypecross", ftypes.UINT8, nil, nil, nil, "accountTypeCross")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_internal = ProtoField.new("Account Type Internal", "euronext.optiq.dropcopygateway.sbe.v6.70.accounttypeinternal", ftypes.UINT8, nil, nil, nil, "accountTypeInternal")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_internal_optional = ProtoField.new("Account Type Internal Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.accounttypeinternaloptional", ftypes.UINT8, nil, nil, nil, "accountTypeInternal")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_optional = ProtoField.new("Account Type Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.accounttypeoptional", ftypes.UINT8, nil, nil, nil, "accountType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_phase = ProtoField.new("Ack Phase", "euronext.optiq.dropcopygateway.sbe.v6.70.ackphase", ftypes.UINT8, nil, nil, nil, "ackPhase")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_qualifiers = ProtoField.new("Ack Qualifiers", "euronext.optiq.dropcopygateway.sbe.v6.70.ackqualifiers", ftypes.STRING, nil, nil, nil, "AckQualifiers_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_type = ProtoField.new("Ack Type", "euronext.optiq.dropcopygateway.sbe.v6.70.acktype", ftypes.UINT8, nil, nil, nil, "ackType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.afq_indicator = ProtoField.new("Afq Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.afqindicator", ftypes.UINT8, nil, nil, nil, "aFQIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.afq_reason = ProtoField.new("Afq Reason", "euronext.optiq.dropcopygateway.sbe.v6.70.afqreason", ftypes.UINT8, nil, nil, nil, "aFQReason")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.aggressive_order = ProtoField.new("Aggressive Order", "euronext.optiq.dropcopygateway.sbe.v6.70.aggressiveorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "AggressiveOrder")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_error_code = ProtoField.new("Bid Error Code", "euronext.optiq.dropcopygateway.sbe.v6.70.biderrorcode", ftypes.UINT16, nil, nil, nil, "bidErrorCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_leaves_quantity = ProtoField.new("Bid Leaves Quantity", "euronext.optiq.dropcopygateway.sbe.v6.70.bidleavesquantity", ftypes.UINT64, nil, nil, nil, "bidLeavesQuantity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_oe_session_id = ProtoField.new("Bid Oe Session Id", "euronext.optiq.dropcopygateway.sbe.v6.70.bidoesessionid", ftypes.UINT64, nil, nil, nil, "bidOESessionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_order_id = ProtoField.new("Bid Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.bidorderid", ftypes.UINT64, nil, nil, nil, "bidOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_previous_px = ProtoField.new("Bid Previous Px", "euronext.optiq.dropcopygateway.sbe.v6.70.bidpreviouspx", ftypes.INT64, nil, nil, nil, "bidPreviousPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_previous_size = ProtoField.new("Bid Previous Size", "euronext.optiq.dropcopygateway.sbe.v6.70.bidprevioussize", ftypes.UINT64, nil, nil, nil, "bidPreviousSize")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_px = ProtoField.new("Bid Px", "euronext.optiq.dropcopygateway.sbe.v6.70.bidpx", ftypes.INT64, nil, nil, nil, "bidPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_quote_priority = ProtoField.new("Bid Quote Priority", "euronext.optiq.dropcopygateway.sbe.v6.70.bidquotepriority", ftypes.UINT64, nil, nil, nil, "bidQuotePriority")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_size = ProtoField.new("Bid Size", "euronext.optiq.dropcopygateway.sbe.v6.70.bidsize", ftypes.UINT64, nil, nil, nil, "bidSize")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.block_length = ProtoField.new("Block Length", "euronext.optiq.dropcopygateway.sbe.v6.70.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.block_length_short = ProtoField.new("Block Length Short", "euronext.optiq.dropcopygateway.sbe.v6.70.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_utc = ProtoField.new("Book In", "euronext.optiq.dropcopygateway.sbe.v6.70.bookin.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bookIn")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in = ProtoField.new("Book In", "euronext.optiq.dropcopygateway.sbe.v6.70.bookin", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bookIn")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_optional_utc = ProtoField.new("Book In Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.bookinoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bookIn")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_optional = ProtoField.new("Book In Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.bookinoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bookIn")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_time_utc = ProtoField.new("Book In Time", "euronext.optiq.dropcopygateway.sbe.v6.70.bookintime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bookINTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_time = ProtoField.new("Book In Time", "euronext.optiq.dropcopygateway.sbe.v6.70.bookintime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bookINTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_utc = ProtoField.new("Book Out Time", "euronext.optiq.dropcopygateway.sbe.v6.70.bookouttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bookOUTTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time = ProtoField.new("Book Out Time", "euronext.optiq.dropcopygateway.sbe.v6.70.bookouttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bookOUTTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_optional_utc = ProtoField.new("Book Out Time Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.bookouttimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bookOUTTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_optional = ProtoField.new("Book Out Time Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.bookouttimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bookOUTTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_state = ProtoField.new("Book State", "euronext.optiq.dropcopygateway.sbe.v6.70.bookstate", ftypes.UINT8, nil, nil, nil, "bookState")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.breached_collar_price = ProtoField.new("Breached Collar Price", "euronext.optiq.dropcopygateway.sbe.v6.70.breachedcollarprice", ftypes.INT64, nil, nil, nil, "breachedCollarPrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.buy_revision_flag = ProtoField.new("Buy Revision Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.buyrevisionflag", ftypes.UINT8, nil, nil, nil, "buyRevisionFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.call_bbo_only = ProtoField.new("Call Bbo Only", "euronext.optiq.dropcopygateway.sbe.v6.70.callbboonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "CallBBOOnly")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.change_type = ProtoField.new("Change Type", "euronext.optiq.dropcopygateway.sbe.v6.70.changetype", ftypes.UINT8, nil, nil, nil, "changeType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clear_book_origin = ProtoField.new("Clear Book Origin", "euronext.optiq.dropcopygateway.sbe.v6.70.clearbookorigin", ftypes.UINT8, nil, nil, nil, "clearBookOrigin")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_account = ProtoField.new("Clearing Account", "euronext.optiq.dropcopygateway.sbe.v6.70.clearingaccount", ftypes.STRING, nil, nil, nil, "clearingAccount")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_firm_id = ProtoField.new("Clearing Firm Id", "euronext.optiq.dropcopygateway.sbe.v6.70.clearingfirmid", ftypes.STRING, nil, nil, nil, "clearingFirmID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_firm_id_optional = ProtoField.new("Clearing Firm Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.clearingfirmidoptional", ftypes.STRING, nil, nil, nil, "clearingFirmID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_instruction = ProtoField.new("Clearing Instruction", "euronext.optiq.dropcopygateway.sbe.v6.70.clearinginstruction", ftypes.UINT16, nil, nil, nil, "clearingInstruction")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_instruction_optional = ProtoField.new("Clearing Instruction Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.clearinginstructionoptional", ftypes.UINT16, nil, nil, nil, "clearingInstruction")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_id = ProtoField.new("Client Id", "euronext.optiq.dropcopygateway.sbe.v6.70.clientid", ftypes.STRING, nil, nil, nil, "clientID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_order_id = ProtoField.new("Client Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.clientorderid", ftypes.INT64, nil, nil, nil, "clientOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_order_id_optional = ProtoField.new("Client Order Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.clientorderidoptional", ftypes.INT64, nil, nil, nil, "clientOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.collar_rej_type = ProtoField.new("Collar Rej Type", "euronext.optiq.dropcopygateway.sbe.v6.70.collarrejtype", ftypes.UINT8, nil, nil, nil, "collarRejType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.commodity_derivative_indicator = ProtoField.new("Commodity Derivative Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.commodityderivativeindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "CommodityDerivativeIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.conditional_order = ProtoField.new("Conditional Order", "euronext.optiq.dropcopygateway.sbe.v6.70.conditionalorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "ConditionalOrder")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.consume_time_utc = ProtoField.new("Consume Time", "euronext.optiq.dropcopygateway.sbe.v6.70.consumetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "consumeTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.consume_time = ProtoField.new("Consume Time", "euronext.optiq.dropcopygateway.sbe.v6.70.consumetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "consumeTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.contract_symbol_index = ProtoField.new("Contract Symbol Index", "euronext.optiq.dropcopygateway.sbe.v6.70.contractsymbolindex", ftypes.UINT32, nil, nil, nil, "contractSymbolIndex")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.counterpart_firm_id = ProtoField.new("Counterpart Firm Id", "euronext.optiq.dropcopygateway.sbe.v6.70.counterpartfirmid", ftypes.STRING, nil, nil, nil, "counterpartFirmID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.counterparty_reason_type = ProtoField.new("Counterparty Reason Type", "euronext.optiq.dropcopygateway.sbe.v6.70.counterpartyreasontype", ftypes.UINT8, nil, nil, nil, "counterpartyReasonType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.cross_order_indicator = ProtoField.new("Cross Order Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.crossorderindicator", ftypes.UINT8, nil, nil, nil, "crossOrderIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.cross_order_indicator_optional = ProtoField.new("Cross Order Indicator Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.crossorderindicatoroptional", ftypes.UINT8, nil, nil, nil, "crossOrderIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_group = ProtoField.new("D C Quote Message Bid Quoterep Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagebidquoterepgroup", ftypes.STRING, nil, nil, nil, "BidQuoterep")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_groups = ProtoField.new("D C Quote Message Bid Quoterep Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagebidquoterepgroups", ftypes.STRING, nil, nil, nil, "BidQuoterep Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_group = ProtoField.new("D C Quote Message Clearing Dataset Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageclearingdatasetgroup", ftypes.STRING, nil, nil, nil, "ClearingDataset")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_groups = ProtoField.new("D C Quote Message Clearing Dataset Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageclearingdatasetgroups", ftypes.STRING, nil, nil, nil, "ClearingDataset Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_group = ProtoField.new("D C Quote Message Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagemodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_groups = ProtoField.new("D C Quote Message Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagemodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_group = ProtoField.new("D C Quote Message Non Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagenonmodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_groups = ProtoField.new("D C Quote Message Non Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagenonmodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_group = ProtoField.new("D C Quote Message Offer Quoterep Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageofferquoterepgroup", ftypes.STRING, nil, nil, nil, "OfferQuoterep")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_groups = ProtoField.new("D C Quote Message Offer Quoterep Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageofferquoterepgroups", ftypes.STRING, nil, nil, nil, "OfferQuoterep Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_group = ProtoField.new("D C Quote Request Message Non Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagenonmodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_groups = ProtoField.new("D C Quote Request Message Non Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagenonmodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_group = ProtoField.new("D C Quote Request Message Rf Q Optional Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagerfqoptionalfieldsgroup", ftypes.STRING, nil, nil, nil, "RFQOptionalFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_groups = ProtoField.new("D C Quote Request Message Rf Q Optional Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagerfqoptionalfieldsgroups", ftypes.STRING, nil, nil, nil, "RFQOptionalFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_group = ProtoField.new("D C Quote Request Message Short Codes Details Non Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessageshortcodesdetailsnonmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_groups = ProtoField.new("D C Quote Request Message Short Codes Details Non Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessageshortcodesdetailsnonmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_group = ProtoField.new("D C Short Order Reject Message Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessagemodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_groups = ProtoField.new("D C Short Order Reject Message Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessagemodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_group = ProtoField.new("D C Short Order Reject Message Short Codes Details Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessageshortcodesdetailsmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_groups = ProtoField.new("D C Short Order Reject Message Short Codes Details Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessageshortcodesdetailsmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_group = ProtoField.new("D C Short Trade Declaration Message Short Trade Declarations Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradedeclarationmessageshorttradedeclarationsgroup", ftypes.STRING, nil, nil, nil, "ShortTradeDeclarations")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_groups = ProtoField.new("D C Short Trade Declaration Message Short Trade Declarations Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradedeclarationmessageshorttradedeclarationsgroups", ftypes.STRING, nil, nil, nil, "ShortTradeDeclarations Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_group = ProtoField.new("D C Static Collars Message Static Collarsrep Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dcstaticcollarsmessagestaticcollarsrepgroup", ftypes.STRING, nil, nil, nil, "StaticCollarsrep")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_groups = ProtoField.new("D C Static Collars Message Static Collarsrep Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dcstaticcollarsmessagestaticcollarsrepgroups", ftypes.STRING, nil, nil, nil, "StaticCollarsrep Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_group = ProtoField.new("D C Trade Message Matched Declarations Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematcheddeclarationsgroup", ftypes.STRING, nil, nil, nil, "MatchedDeclarations")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_groups = ProtoField.new("D C Trade Message Matched Declarations Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematcheddeclarationsgroups", ftypes.STRING, nil, nil, nil, "MatchedDeclarations Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_group = ProtoField.new("D C Trade Message Matched Orders Group", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematchedordersgroup", ftypes.STRING, nil, nil, nil, "MatchedOrders")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_groups = ProtoField.new("D C Trade Message Matched Orders Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematchedordersgroups", ftypes.STRING, nil, nil, nil, "MatchedOrders Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_execution_instruction = ProtoField.new("Dark Execution Instruction", "euronext.optiq.dropcopygateway.sbe.v6.70.darkexecutioninstruction", ftypes.STRING, nil, nil, nil, "DarkExecutionInstruction_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_indicator = ProtoField.new("Dark Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.darkindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "DarkIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_passive_order_indicator = ProtoField.new("Dark Passive Order Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.darkpassiveorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "DarkPassiveOrderIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_stp_indicator = ProtoField.new("Dark Stp Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.darkstpindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "DarkSTPIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dea_indicator = ProtoField.new("Dea Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.deaindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "DEAIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_event_type = ProtoField.new("Declaration Event Type", "euronext.optiq.dropcopygateway.sbe.v6.70.declarationeventtype", ftypes.UINT8, nil, nil, nil, "declarationEventType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_id = ProtoField.new("Declaration Id", "euronext.optiq.dropcopygateway.sbe.v6.70.declarationid", ftypes.UINT64, nil, nil, nil, "declarationID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_kill_reason = ProtoField.new("Declaration Kill Reason", "euronext.optiq.dropcopygateway.sbe.v6.70.declarationkillreason", ftypes.UINT8, nil, nil, nil, "declarationKillReason")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_status = ProtoField.new("Declaration Status", "euronext.optiq.dropcopygateway.sbe.v6.70.declarationstatus", ftypes.UINT8, nil, nil, nil, "declarationStatus")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferral_indicator = ProtoField.new("Deferral Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.deferralindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "DeferralIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferred_publication = ProtoField.new("Deferred Publication", "euronext.optiq.dropcopygateway.sbe.v6.70.deferredpublication", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "DeferredPublication")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferred_trade_indicator = ProtoField.new("Deferred Trade Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.deferredtradeindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "DeferredTradeIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.desk_id = ProtoField.new("Desk Id", "euronext.optiq.dropcopygateway.sbe.v6.70.deskid", ftypes.STRING, nil, nil, nil, "deskID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disabled_cancel_on_disconnect_indicator = ProtoField.new("Disabled Cancel On Disconnect Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.disabledcancelondisconnectindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "DisabledCancelOnDisconnectIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disclosed_qty = ProtoField.new("Disclosed Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.disclosedqty", ftypes.UINT64, nil, nil, nil, "disclosedQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disclosed_quantity_randomization = ProtoField.new("Disclosed Quantity Randomization", "euronext.optiq.dropcopygateway.sbe.v6.70.disclosedquantityrandomization", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "DisclosedQuantityRandomization")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.displayed_order_interaction = ProtoField.new("Displayed Order Interaction", "euronext.optiq.dropcopygateway.sbe.v6.70.displayedorderinteraction", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "DisplayedOrderInteraction")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.displayed_qty = ProtoField.new("Displayed Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.displayedqty", ftypes.UINT64, nil, nil, nil, "displayedQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.emm = ProtoField.new("Emm", "euronext.optiq.dropcopygateway.sbe.v6.70.emm", ftypes.UINT8)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.end_client = ProtoField.new("End Client", "euronext.optiq.dropcopygateway.sbe.v6.70.endclient", ftypes.STRING, nil, nil, nil, "endClient")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.entering_counterparty = ProtoField.new("Entering Counterparty", "euronext.optiq.dropcopygateway.sbe.v6.70.enteringcounterparty", ftypes.STRING, nil, nil, nil, "enteringCounterparty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.error_code = ProtoField.new("Error Code", "euronext.optiq.dropcopygateway.sbe.v6.70.errorcode", ftypes.UINT16, nil, nil, nil, "errorCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.error_code_optional = ProtoField.new("Error Code Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.errorcodeoptional", ftypes.UINT16, nil, nil, nil, "errorCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.escb_membership = ProtoField.new("Escb Membership", "euronext.optiq.dropcopygateway.sbe.v6.70.escbmembership", ftypes.UINT8, nil, nil, nil, "eSCBMembership")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.evaluated_price = ProtoField.new("Evaluated Price", "euronext.optiq.dropcopygateway.sbe.v6.70.evaluatedprice", ftypes.INT64, nil, nil, nil, "evaluatedPrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_client_id_short_code = ProtoField.new("Event Client Id Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.eventclientidshortcode", ftypes.INT32, nil, nil, nil, "eventClientIDShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_exec_w_firm_short_code = ProtoField.new("Event Exec W Firm Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.eventexecwfirmshortcode", ftypes.INT32, nil, nil, nil, "eventExecWFirmShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_id = ProtoField.new("Event Id", "euronext.optiq.dropcopygateway.sbe.v6.70.eventid", ftypes.UINT64, nil, nil, nil, "eventId")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_investor_id = ProtoField.new("Event Investor Id", "euronext.optiq.dropcopygateway.sbe.v6.70.eventinvestorid", ftypes.STRING, nil, nil, nil, "eventInvestorID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_short_code_type = ProtoField.new("Event Short Code Type", "euronext.optiq.dropcopygateway.sbe.v6.70.eventshortcodetype", ftypes.UINT8, nil, nil, nil, "eventShortCodeType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_time_utc = ProtoField.new("Event Time", "euronext.optiq.dropcopygateway.sbe.v6.70.eventtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "eventTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_time = ProtoField.new("Event Time", "euronext.optiq.dropcopygateway.sbe.v6.70.eventtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "eventTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.exceptional_market_conditions = ProtoField.new("Exceptional Market Conditions", "euronext.optiq.dropcopygateway.sbe.v6.70.exceptionalmarketconditions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "ExceptionalMarketConditions")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.exec_phase = ProtoField.new("Exec Phase", "euronext.optiq.dropcopygateway.sbe.v6.70.execphase", ftypes.UINT8, nil, nil, nil, "execPhase")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.executed_upon_entry_flag = ProtoField.new("Executed Upon Entry Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.executeduponentryflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "ExecutedUponEntryFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_algo_indicator = ProtoField.new("Execution Algo Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.executionalgoindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "ExecutionAlgoIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_id = ProtoField.new("Execution Id", "euronext.optiq.dropcopygateway.sbe.v6.70.executionid", ftypes.UINT32, nil, nil, nil, "executionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_id_optional = ProtoField.new("Execution Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.executionidoptional", ftypes.UINT32, nil, nil, nil, "executionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_instruction = ProtoField.new("Execution Instruction", "euronext.optiq.dropcopygateway.sbe.v6.70.executioninstruction", ftypes.STRING, nil, nil, nil, "ExecutionInstruction_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_instruction_optional = ProtoField.new("Execution Instruction Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.executioninstructionoptional", ftypes.STRING, nil, nil, nil, "ExecutionInstruction_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_phase = ProtoField.new("Execution Phase", "euronext.optiq.dropcopygateway.sbe.v6.70.executionphase", ftypes.UINT8, nil, nil, nil, "executionPhase")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_phase_optional = ProtoField.new("Execution Phase Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.executionphaseoptional", ftypes.UINT8, nil, nil, nil, "executionPhase")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_prevention_across_all_firms = ProtoField.new("Execution Prevention Across All Firms", "euronext.optiq.dropcopygateway.sbe.v6.70.executionpreventionacrossallfirms", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "ExecutionPreventionAcrossAllFirms")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_upon_entry_flag_enabled = ProtoField.new("Execution Upon Entry Flag Enabled", "euronext.optiq.dropcopygateway.sbe.v6.70.executionuponentryflagenabled", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "ExecutionUponEntryFlagEnabled")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.expiration_delay = ProtoField.new("Expiration Delay", "euronext.optiq.dropcopygateway.sbe.v6.70.expirationdelay", ftypes.UINT16, nil, nil, nil, "expirationDelay")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.field_actively_used = ProtoField.new("Field Actively Used", "euronext.optiq.dropcopygateway.sbe.v6.70.fieldactivelyused", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "FieldActivelyUsed")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.final_execution_id = ProtoField.new("Final Execution Id", "euronext.optiq.dropcopygateway.sbe.v6.70.finalexecutionid", ftypes.UINT32, nil, nil, nil, "finalExecutionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.final_symbol_index = ProtoField.new("Final Symbol Index", "euronext.optiq.dropcopygateway.sbe.v6.70.finalsymbolindex", ftypes.UINT32, nil, nil, nil, "finalSymbolIndex")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.firm_id = ProtoField.new("Firm Id", "euronext.optiq.dropcopygateway.sbe.v6.70.firmid", ftypes.STRING, nil, nil, nil, "firmID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.firm_id_publication = ProtoField.new("Firm Id Publication", "euronext.optiq.dropcopygateway.sbe.v6.70.firmidpublication", ftypes.UINT8, nil, nil, nil, "firmIDPublication")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.first_trade_price = ProtoField.new("First Trade Price", "euronext.optiq.dropcopygateway.sbe.v6.70.firsttradeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "FirstTradePrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frame = ProtoField.new("Frame", "euronext.optiq.dropcopygateway.sbe.v6.70.frame", ftypes.UINT16, nil, nil, nil, "Total bytes of packet including this header")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.free_text = ProtoField.new("Free Text", "euronext.optiq.dropcopygateway.sbe.v6.70.freetext", ftypes.STRING, nil, nil, nil, "freeText")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frmaramplp = ProtoField.new("Frmaramplp", "euronext.optiq.dropcopygateway.sbe.v6.70.frmaramplp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "euronext.optiq.dropcopygateway.sbe.v6.70.groupsizeencoding", ftypes.STRING, nil, nil, nil, "groupSizeEncoding")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.guarantee_flag = ProtoField.new("Guarantee Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.guaranteeflag", ftypes.UINT8, nil, nil, nil, "guaranteeFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.guarantee_flag_optional = ProtoField.new("Guarantee Flag Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.guaranteeflagoptional", ftypes.UINT8, nil, nil, nil, "guaranteeFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.imbalance_qty = ProtoField.new("Imbalance Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.imbalanceqty", ftypes.UINT64, nil, nil, nil, "imbalanceQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.imbalance_qty_side = ProtoField.new("Imbalance Qty Side", "euronext.optiq.dropcopygateway.sbe.v6.70.imbalanceqtyside", ftypes.UINT8, nil, nil, nil, "imbalanceQtySide")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.indicative_auction_price = ProtoField.new("Indicative Auction Price", "euronext.optiq.dropcopygateway.sbe.v6.70.indicativeauctionprice", ftypes.INT64, nil, nil, nil, "indicativeAuctionPrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.indicative_auction_volume = ProtoField.new("Indicative Auction Volume", "euronext.optiq.dropcopygateway.sbe.v6.70.indicativeauctionvolume", ftypes.UINT64, nil, nil, nil, "indicativeAuctionVolume")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.instrument_order_entry_qualifier = ProtoField.new("Instrument Order Entry Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.instrumentorderentryqualifier", ftypes.UINT8, nil, nil, nil, "instrumentOrderEntryQualifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.instrument_state = ProtoField.new("Instrument State", "euronext.optiq.dropcopygateway.sbe.v6.70.instrumentstate", ftypes.UINT8, nil, nil, nil, "instrumentState")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.internal_1 = ProtoField.new("Internal 1", "euronext.optiq.dropcopygateway.sbe.v6.70.internal1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Internal1")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.internal_2 = ProtoField.new("Internal 2", "euronext.optiq.dropcopygateway.sbe.v6.70.internal2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Internal2")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.investment_algo_indicator = ProtoField.new("Investment Algo Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.investmentalgoindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "InvestmentAlgoIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.investor_id = ProtoField.new("Investor Id", "euronext.optiq.dropcopygateway.sbe.v6.70.investorid", ftypes.STRING, nil, nil, nil, "investorID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.kill_reason = ProtoField.new("Kill Reason", "euronext.optiq.dropcopygateway.sbe.v6.70.killreason", ftypes.UINT16, nil, nil, nil, "killReason")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_shares = ProtoField.new("Last Shares", "euronext.optiq.dropcopygateway.sbe.v6.70.lastshares", ftypes.UINT64, nil, nil, nil, "lastShares")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_shares_optional = ProtoField.new("Last Shares Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.lastsharesoptional", ftypes.UINT64, nil, nil, nil, "lastShares")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_traded_px = ProtoField.new("Last Traded Px", "euronext.optiq.dropcopygateway.sbe.v6.70.lasttradedpx", ftypes.INT64, nil, nil, nil, "lastTradedPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_traded_px_optional = ProtoField.new("Last Traded Px Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.lasttradedpxoptional", ftypes.INT64, nil, nil, nil, "lastTradedPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leaves_qty = ProtoField.new("Leaves Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.leavesqty", ftypes.UINT64, nil, nil, nil, "leavesQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_1 = ProtoField.new("Leg 1", "euronext.optiq.dropcopygateway.sbe.v6.70.leg1", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Leg1")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_2 = ProtoField.new("Leg 2", "euronext.optiq.dropcopygateway.sbe.v6.70.leg2", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Leg2")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_3 = ProtoField.new("Leg 3", "euronext.optiq.dropcopygateway.sbe.v6.70.leg3", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Leg3")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_4 = ProtoField.new("Leg 4", "euronext.optiq.dropcopygateway.sbe.v6.70.leg4", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Leg4")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_5 = ProtoField.new("Leg 5", "euronext.optiq.dropcopygateway.sbe.v6.70.leg5", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Leg5")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_6 = ProtoField.new("Leg 6", "euronext.optiq.dropcopygateway.sbe.v6.70.leg6", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Leg6")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_7 = ProtoField.new("Leg 7", "euronext.optiq.dropcopygateway.sbe.v6.70.leg7", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Leg7")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_8 = ProtoField.new("Leg 8", "euronext.optiq.dropcopygateway.sbe.v6.70.leg8", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Leg8")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_9 = ProtoField.new("Leg 9", "euronext.optiq.dropcopygateway.sbe.v6.70.leg9", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Leg9")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "euronext.optiq.dropcopygateway.sbe.v6.70.leginstrumentid", ftypes.UINT32, nil, nil, nil, "legInstrumentID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_last_px = ProtoField.new("Leg Last Px", "euronext.optiq.dropcopygateway.sbe.v6.70.leglastpx", ftypes.INT64, nil, nil, nil, "legLastPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_last_qty = ProtoField.new("Leg Last Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.leglastqty", ftypes.UINT64, nil, nil, nil, "legLastQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_side = ProtoField.new("Leg Side", "euronext.optiq.dropcopygateway.sbe.v6.70.legside", ftypes.UINT8, nil, nil, nil, "legSide")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.limit_matching_price = ProtoField.new("Limit Matching Price", "euronext.optiq.dropcopygateway.sbe.v6.70.limitmatchingprice", ftypes.INT64, nil, nil, nil, "limitMatchingPrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lis_transaction_id = ProtoField.new("Lis Transaction Id", "euronext.optiq.dropcopygateway.sbe.v6.70.listransactionid", ftypes.UINT32, nil, nil, nil, "lISTransactionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.logical_access_id = ProtoField.new("Logical Access Id", "euronext.optiq.dropcopygateway.sbe.v6.70.logicalaccessid", ftypes.UINT32, nil, nil, nil, "logicalAccessID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.logical_access_id_optional = ProtoField.new("Logical Access Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.logicalaccessidoptional", ftypes.UINT32, nil, nil, nil, "logicalAccessID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_client_id = ProtoField.new("Long Client Id", "euronext.optiq.dropcopygateway.sbe.v6.70.longclientid", ftypes.STRING, nil, nil, nil, "longClientID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_group = ProtoField.new("Long Order Additional Infos Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderadditionalinfosgroup", ftypes.STRING, nil, nil, nil, "AdditionalInfos")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_groups = ProtoField.new("Long Order Additional Infos Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderadditionalinfosgroups", ftypes.STRING, nil, nil, nil, "AdditionalInfos Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_group = ProtoField.new("Long Order Clearing Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderclearingfieldsgroup", ftypes.STRING, nil, nil, nil, "ClearingFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_groups = ProtoField.new("Long Order Clearing Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderclearingfieldsgroups", ftypes.STRING, nil, nil, nil, "ClearingFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_group = ProtoField.new("Long Order Commercial Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordercommercialfieldsgroup", ftypes.STRING, nil, nil, nil, "CommercialFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_groups = ProtoField.new("Long Order Commercial Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordercommercialfieldsgroups", ftypes.STRING, nil, nil, nil, "CommercialFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_group = ProtoField.new("Long Order Extended Clearing Account Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderextendedclearingaccountgroup", ftypes.STRING, nil, nil, nil, "ExtendedClearingAccount")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_groups = ProtoField.new("Long Order Extended Clearing Account Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderextendedclearingaccountgroups", ftypes.STRING, nil, nil, nil, "ExtendedClearingAccount Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_group = ProtoField.new("Long Order Free Text Section Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderfreetextsectiongroup", ftypes.STRING, nil, nil, nil, "FreeTextSection")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_groups = ProtoField.new("Long Order Free Text Section Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderfreetextsectiongroups", ftypes.STRING, nil, nil, nil, "FreeTextSection Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_group = ProtoField.new("Long Order Modifiable Commercial Investor Field Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiablecommercialinvestorfieldgroup", ftypes.STRING, nil, nil, nil, "ModifiableCommercialInvestorField")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_groups = ProtoField.new("Long Order Modifiable Commercial Investor Field Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiablecommercialinvestorfieldgroups", ftypes.STRING, nil, nil, nil, "ModifiableCommercialInvestorField Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_group = ProtoField.new("Long Order Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_groups = ProtoField.new("Long Order Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "ModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_group = ProtoField.new("Long Order Non Modifiable Commercial Investor Field Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiablecommercialinvestorfieldgroup", ftypes.STRING, nil, nil, nil, "NonModifiableCommercialInvestorField")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_groups = ProtoField.new("Long Order Non Modifiable Commercial Investor Field Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiablecommercialinvestorfieldgroups", ftypes.STRING, nil, nil, nil, "NonModifiableCommercialInvestorField Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_group = ProtoField.new("Long Order Non Modifiable Opt Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableoptfieldsgroup", ftypes.STRING, nil, nil, nil, "NonModifiableOptFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_groups = ProtoField.new("Long Order Non Modifiable Opt Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableoptfieldsgroups", ftypes.STRING, nil, nil, nil, "NonModifiableOptFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_group = ProtoField.new("Long Order Non Modifiable Short Codes Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableshortcodesgroup", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_groups = ProtoField.new("Long Order Non Modifiable Short Codes Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableshortcodesgroups", ftypes.STRING, nil, nil, nil, "NonModifiableShortCodes Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_group = ProtoField.new("Long Order Optional Fields Derivatives Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsderivativesgroup", ftypes.STRING, nil, nil, nil, "OptionalFieldsDerivatives")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_groups = ProtoField.new("Long Order Optional Fields Derivatives Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsderivativesgroups", ftypes.STRING, nil, nil, nil, "OptionalFieldsDerivatives Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_group = ProtoField.new("Long Order Optional Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsgroup", ftypes.STRING, nil, nil, nil, "OptionalFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_groups = ProtoField.new("Long Order Optional Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsgroups", ftypes.STRING, nil, nil, nil, "OptionalFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_group = ProtoField.new("Long Order Short Codes Details Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_groups = ProtoField.new("Long Order Short Codes Details Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_group = ProtoField.new("Long Order Short Codes Details Non Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsnonmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_groups = ProtoField.new("Long Order Short Codes Details Non Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsnonmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_group = ProtoField.new("Long Order Strategy Fields Group", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderstrategyfieldsgroup", ftypes.STRING, nil, nil, nil, "StrategyFields")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_groups = ProtoField.new("Long Order Strategy Fields Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderstrategyfieldsgroups", ftypes.STRING, nil, nil, nil, "StrategyFields Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lp_role = ProtoField.new("Lp Role", "euronext.optiq.dropcopygateway.sbe.v6.70.lprole", ftypes.UINT8, nil, nil, nil, "lPRole")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lp_role_optional = ProtoField.new("Lp Role Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.lproleoptional", ftypes.UINT8, nil, nil, nil, "lPRole")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.margin_trading_flag = ProtoField.new("Margin Trading Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.margintradingflag", ftypes.UINT8, nil, nil, nil, "marginTradingFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.market_phase_flag = ProtoField.new("Market Phase Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.marketphaseflag", ftypes.UINT8, nil, nil, nil, "marketPhaseFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_price_notation = ProtoField.new("Message Price Notation", "euronext.optiq.dropcopygateway.sbe.v6.70.messagepricenotation", ftypes.UINT8, nil, nil, nil, "messagePriceNotation")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_sending_time_utc = ProtoField.new("Message Sending Time", "euronext.optiq.dropcopygateway.sbe.v6.70.messagesendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "messageSendingTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_sending_time = ProtoField.new("Message Sending Time", "euronext.optiq.dropcopygateway.sbe.v6.70.messagesendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "messageSendingTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.mi_fid_indicators = ProtoField.new("Mi Fid Indicators", "euronext.optiq.dropcopygateway.sbe.v6.70.mifidindicators", ftypes.STRING, nil, nil, nil, "MiFIDIndicators_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.mi_fid_indicators_optional = ProtoField.new("Mi Fid Indicators Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.mifidindicatorsoptional", ftypes.STRING, nil, nil, nil, "MiFIDIndicators_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.min_order_qty = ProtoField.new("Min Order Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.minorderqty", ftypes.UINT64, nil, nil, nil, "minOrderQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_number_of_l_ps = ProtoField.new("Minimum Number Of L Ps", "euronext.optiq.dropcopygateway.sbe.v6.70.minimumnumberoflps", ftypes.UINT8, nil, nil, nil, "minimumNumberOfLPs")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_order_quantity = ProtoField.new("Minimum Order Quantity", "euronext.optiq.dropcopygateway.sbe.v6.70.minimumorderquantity", ftypes.UINT64, nil, nil, nil, "minimumOrderQuantity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_quantity_type = ProtoField.new("Minimum Quantity Type", "euronext.optiq.dropcopygateway.sbe.v6.70.minimumquantitytype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "MinimumQuantityType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "euronext.optiq.dropcopygateway.sbe.v6.70.msgseqnum", ftypes.UINT32, nil, nil, nil, "msgSeqNum")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_bps = ProtoField.new("Nav Trade Expressed In Bps", "euronext.optiq.dropcopygateway.sbe.v6.70.navtradeexpressedinbps", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "NAVTradeExpressedInBps")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_price_currency = ProtoField.new("Nav Trade Expressed In Price Currency", "euronext.optiq.dropcopygateway.sbe.v6.70.navtradeexpressedinpricecurrency", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "NAVTradeExpressedInPriceCurrency")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.no_qualifier = ProtoField.new("No Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.noqualifier", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "NoQualifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.num_in_group = ProtoField.new("Num In Group", "euronext.optiq.dropcopygateway.sbe.v6.70.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_partition_id = ProtoField.new("Oe Partition Id", "euronext.optiq.dropcopygateway.sbe.v6.70.oepartitionid", ftypes.UINT16, nil, nil, nil, "oEPartitionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_partition_id_optional = ProtoField.new("Oe Partition Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oepartitionidoptional", ftypes.UINT16, nil, nil, nil, "oEPartitionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_session_id = ProtoField.new("Oe Session Id", "euronext.optiq.dropcopygateway.sbe.v6.70.oesessionid", ftypes.UINT64, nil, nil, nil, "oESessionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_session_id_optional = ProtoField.new("Oe Session Id Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oesessionidoptional", ftypes.UINT64, nil, nil, nil, "oESessionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_utc = ProtoField.new("Oegin From Member", "euronext.optiq.dropcopygateway.sbe.v6.70.oeginfrommember.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "oEGINFromMember")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member = ProtoField.new("Oegin From Member", "euronext.optiq.dropcopygateway.sbe.v6.70.oeginfrommember", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "oEGINFromMember")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_optional_utc = ProtoField.new("Oegin From Member Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oeginfrommemberoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "oEGINFromMember")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_optional = ProtoField.new("Oegin From Member Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oeginfrommemberoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "oEGINFromMember")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_utc = ProtoField.new("Oegout Time To Me", "euronext.optiq.dropcopygateway.sbe.v6.70.oegouttimetome.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "oEGOUTTimeToME")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me = ProtoField.new("Oegout Time To Me", "euronext.optiq.dropcopygateway.sbe.v6.70.oegouttimetome", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "oEGOUTTimeToME")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_optional_utc = ProtoField.new("Oegout Time To Me Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oegouttimetomeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "oEGOUTTimeToME")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_optional = ProtoField.new("Oegout Time To Me Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.oegouttimetomeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "oEGOUTTimeToME")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_error_code = ProtoField.new("Offer Error Code", "euronext.optiq.dropcopygateway.sbe.v6.70.offererrorcode", ftypes.UINT16, nil, nil, nil, "offerErrorCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_leaves_quantity = ProtoField.new("Offer Leaves Quantity", "euronext.optiq.dropcopygateway.sbe.v6.70.offerleavesquantity", ftypes.UINT64, nil, nil, nil, "offerLeavesQuantity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_oe_session_id = ProtoField.new("Offer Oe Session Id", "euronext.optiq.dropcopygateway.sbe.v6.70.offeroesessionid", ftypes.UINT64, nil, nil, nil, "offerOESessionID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_order_id = ProtoField.new("Offer Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.offerorderid", ftypes.UINT64, nil, nil, nil, "offerOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_previous_px = ProtoField.new("Offer Previous Px", "euronext.optiq.dropcopygateway.sbe.v6.70.offerpreviouspx", ftypes.INT64, nil, nil, nil, "offerPreviousPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_previous_size = ProtoField.new("Offer Previous Size", "euronext.optiq.dropcopygateway.sbe.v6.70.offerprevioussize", ftypes.UINT64, nil, nil, nil, "offerPreviousSize")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_px = ProtoField.new("Offer Px", "euronext.optiq.dropcopygateway.sbe.v6.70.offerpx", ftypes.INT64, nil, nil, nil, "offerPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_quote_priority = ProtoField.new("Offer Quote Priority", "euronext.optiq.dropcopygateway.sbe.v6.70.offerquotepriority", ftypes.UINT64, nil, nil, nil, "offerQuotePriority")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_size = ProtoField.new("Offer Size", "euronext.optiq.dropcopygateway.sbe.v6.70.offersize", ftypes.UINT64, nil, nil, nil, "offerSize")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.open_close = ProtoField.new("Open Close", "euronext.optiq.dropcopygateway.sbe.v6.70.openclose", ftypes.STRING, nil, nil, nil, "OpenClose_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.operation_type = ProtoField.new("Operation Type", "euronext.optiq.dropcopygateway.sbe.v6.70.operationtype", ftypes.UINT8, nil, nil, nil, "operationType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_entry_qualifier = ProtoField.new("Order Entry Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.orderentryqualifier", ftypes.UINT8, nil, nil, nil, "orderEntryQualifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_event_type = ProtoField.new("Order Event Type", "euronext.optiq.dropcopygateway.sbe.v6.70.ordereventtype", ftypes.UINT8, nil, nil, nil, "orderEventType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_expiration_date = ProtoField.new("Order Expiration Date", "euronext.optiq.dropcopygateway.sbe.v6.70.orderexpirationdate", ftypes.UINT16, nil, nil, nil, "orderExpirationDate")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_expiration_time = ProtoField.new("Order Expiration Time", "euronext.optiq.dropcopygateway.sbe.v6.70.orderexpirationtime", ftypes.UINT32, nil, nil, nil, "orderExpirationTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_id = ProtoField.new("Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.orderid", ftypes.UINT64, nil, nil, nil, "orderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_priority = ProtoField.new("Order Priority", "euronext.optiq.dropcopygateway.sbe.v6.70.orderpriority", ftypes.UINT64, nil, nil, nil, "orderPriority")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_px = ProtoField.new("Order Px", "euronext.optiq.dropcopygateway.sbe.v6.70.orderpx", ftypes.INT64, nil, nil, nil, "orderPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_qty = ProtoField.new("Order Qty", "euronext.optiq.dropcopygateway.sbe.v6.70.orderqty", ftypes.UINT64, nil, nil, nil, "orderQty")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_qualifiers_extension = ProtoField.new("Order Qualifiers Extension", "euronext.optiq.dropcopygateway.sbe.v6.70.orderqualifiersextension", ftypes.STRING, nil, nil, nil, "OrderQualifiersExtension_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_side = ProtoField.new("Order Side", "euronext.optiq.dropcopygateway.sbe.v6.70.orderside", ftypes.UINT8, nil, nil, nil, "orderSide")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_side_optional = ProtoField.new("Order Side Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.ordersideoptional", ftypes.UINT8, nil, nil, nil, "orderSide")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_sweep_reason = ProtoField.new("Order Sweep Reason", "euronext.optiq.dropcopygateway.sbe.v6.70.ordersweepreason", ftypes.UINT8, nil, nil, nil, "orderSweepReason")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_tolerable_price = ProtoField.new("Order Tolerable Price", "euronext.optiq.dropcopygateway.sbe.v6.70.ordertolerableprice", ftypes.INT64, nil, nil, nil, "orderTolerablePrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_type = ProtoField.new("Order Type", "euronext.optiq.dropcopygateway.sbe.v6.70.ordertype", ftypes.UINT8, nil, nil, nil, "orderType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.orig_client_order_id = ProtoField.new("Orig Client Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.origclientorderid", ftypes.INT64, nil, nil, nil, "origClientOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_client_id_short_code = ProtoField.new("Original Client Id Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.originalclientidshortcode", ftypes.INT32, nil, nil, nil, "originalClientIDShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_exec_w_firm_short_code = ProtoField.new("Original Exec W Firm Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.originalexecwfirmshortcode", ftypes.INT32, nil, nil, nil, "originalExecWFirmShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_invest_decis_w_firm_short_code = ProtoField.new("Original Invest Decis W Firm Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.originalinvestdeciswfirmshortcode", ftypes.INT32, nil, nil, nil, "originalInvestDecisWFirmShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_investor_id = ProtoField.new("Original Investor Id", "euronext.optiq.dropcopygateway.sbe.v6.70.originalinvestorid", ftypes.STRING, nil, nil, nil, "originalInvestorID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_non_exec_broker_short_code = ProtoField.new("Original Non Exec Broker Short Code", "euronext.optiq.dropcopygateway.sbe.v6.70.originalnonexecbrokershortcode", ftypes.INT32, nil, nil, nil, "originalNonExecBrokerShortCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_short_code_type = ProtoField.new("Original Short Code Type", "euronext.optiq.dropcopygateway.sbe.v6.70.originalshortcodetype", ftypes.UINT8, nil, nil, nil, "originalShortCodeType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_exec_id = ProtoField.new("Parent Exec Id", "euronext.optiq.dropcopygateway.sbe.v6.70.parentexecid", ftypes.UINT32, nil, nil, nil, "parentExecID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_symbol_index = ProtoField.new("Parent Symbol Index", "euronext.optiq.dropcopygateway.sbe.v6.70.parentsymbolindex", ftypes.UINT32, nil, nil, nil, "parentSymbolIndex")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_trade_unique_identifier = ProtoField.new("Parent Trade Unique Identifier", "euronext.optiq.dropcopygateway.sbe.v6.70.parenttradeuniqueidentifier", ftypes.STRING, nil, nil, nil, "parentTradeUniqueIdentifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.passive_order = ProtoField.new("Passive Order", "euronext.optiq.dropcopygateway.sbe.v6.70.passiveorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "PassiveOrder")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.peg_offset = ProtoField.new("Peg Offset", "euronext.optiq.dropcopygateway.sbe.v6.70.pegoffset", ftypes.INT8, nil, nil, nil, "pegOffset")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_id = ProtoField.new("Phase Id", "euronext.optiq.dropcopygateway.sbe.v6.70.phaseid", ftypes.UINT8, nil, nil, nil, "phaseId")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_qualifier = ProtoField.new("Phase Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.phasequalifier", ftypes.STRING, nil, nil, nil, "PhaseQualifier_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_time = ProtoField.new("Phase Time", "euronext.optiq.dropcopygateway.sbe.v6.70.phasetime", ftypes.UINT64, nil, nil, nil, "phaseTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.plp_queued = ProtoField.new("Plp Queued", "euronext.optiq.dropcopygateway.sbe.v6.70.plpqueued", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "PLPQueued")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price = ProtoField.new("Price", "euronext.optiq.dropcopygateway.sbe.v6.70.price", ftypes.INT64)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_improvement_only = ProtoField.new("Price Improvement Only", "euronext.optiq.dropcopygateway.sbe.v6.70.priceimprovementonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "PriceImprovementOnly")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_limit_style = ProtoField.new("Price Limit Style", "euronext.optiq.dropcopygateway.sbe.v6.70.pricelimitstyle", ftypes.UINT8, nil, nil, nil, "priceLimitStyle")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_limits = ProtoField.new("Price Limits", "euronext.optiq.dropcopygateway.sbe.v6.70.pricelimits", ftypes.UINT8, nil, nil, nil, "priceLimits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_optional = ProtoField.new("Price Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.priceoptional", ftypes.INT64, nil, nil, nil, "price")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_type = ProtoField.new("Price Type", "euronext.optiq.dropcopygateway.sbe.v6.70.pricetype", ftypes.UINT8, nil, nil, nil, "priceType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.principal_code = ProtoField.new("Principal Code", "euronext.optiq.dropcopygateway.sbe.v6.70.principalcode", ftypes.STRING, nil, nil, nil, "principalCode")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.produce_time_utc = ProtoField.new("Produce Time", "euronext.optiq.dropcopygateway.sbe.v6.70.producetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "produceTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.produce_time = ProtoField.new("Produce Time", "euronext.optiq.dropcopygateway.sbe.v6.70.producetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "produceTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.publication_time_utc = ProtoField.new("Publication Time", "euronext.optiq.dropcopygateway.sbe.v6.70.publicationtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "publicationTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.publication_time = ProtoField.new("Publication Time", "euronext.optiq.dropcopygateway.sbe.v6.70.publicationtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "publicationTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quantity = ProtoField.new("Quantity", "euronext.optiq.dropcopygateway.sbe.v6.70.quantity", ftypes.UINT64)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quantity_optional = ProtoField.new("Quantity Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.quantityoptional", ftypes.UINT64, nil, nil, nil, "quantity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.queue_indicator = ProtoField.new("Queue Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.queueindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "QueueIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quote_indicator = ProtoField.new("Quote Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.quoteindicator", ftypes.UINT8, nil, nil, nil, "quoteIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quote_spread_multiplier = ProtoField.new("Quote Spread Multiplier", "euronext.optiq.dropcopygateway.sbe.v6.70.quotespreadmultiplier", ftypes.UINT8, nil, nil, nil, "quoteSpreadMultiplier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quoting_period = ProtoField.new("Quoting Period", "euronext.optiq.dropcopygateway.sbe.v6.70.quotingperiod", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "QuotingPeriod")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.random_uncrossing = ProtoField.new("Random Uncrossing", "euronext.optiq.dropcopygateway.sbe.v6.70.randomuncrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "RandomUncrossing")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejected_message = ProtoField.new("Rejected Message", "euronext.optiq.dropcopygateway.sbe.v6.70.rejectedmessage", ftypes.UINT8, nil, nil, nil, "rejectedMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejected_message_id = ProtoField.new("Rejected Message Id", "euronext.optiq.dropcopygateway.sbe.v6.70.rejectedmessageid", ftypes.UINT16, nil, nil, nil, "rejectedMessageID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejection_origin = ProtoField.new("Rejection Origin", "euronext.optiq.dropcopygateway.sbe.v6.70.rejectionorigin", ftypes.UINT8, nil, nil, nil, "rejectionOrigin")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.request_with_client_order_id = ProtoField.new("Request With Client Order Id", "euronext.optiq.dropcopygateway.sbe.v6.70.requestwithclientorderid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "RequestWithClientOrderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_11_to_16 = ProtoField.new("Reserved 11 To 16", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved11to16", ftypes.UINT16, nil, base.DEC, 0xFC00, "6 reserved bits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_12_to_16 = ProtoField.new("Reserved 12 To 16", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved12to16", ftypes.UINT16, nil, base.DEC, 0xF800, "5 reserved bits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_2_to_16 = ProtoField.new("Reserved 2 To 16", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved2to16", ftypes.UINT16, nil, base.DEC, 0xFFFE, "15 reserved bits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_6_to_8 = ProtoField.new("Reserved 6 To 8", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved6to8", ftypes.UINT8, nil, base.DEC, 0xE0, "3 reserved bits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_7_to_8 = ProtoField.new("Reserved 7 To 8", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved7to8", ftypes.UINT8, nil, base.DEC, 0xC0, "2 reserved bits")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_8 = ProtoField.new("Reserved 8", "euronext.optiq.dropcopygateway.sbe.v6.70.reserved8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "1 reserved bit")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfe_answer = ProtoField.new("Rfe Answer", "euronext.optiq.dropcopygateway.sbe.v6.70.rfeanswer", ftypes.UINT8, nil, nil, nil, "rFEAnswer")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfe_answer_optional = ProtoField.new("Rfe Answer Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.rfeansweroptional", ftypes.UINT8, nil, nil, nil, "rFEAnswer")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_answer = ProtoField.new("Rfq Answer", "euronext.optiq.dropcopygateway.sbe.v6.70.rfqanswer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "RFQAnswer")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_confirmation = ProtoField.new("Rfq Confirmation", "euronext.optiq.dropcopygateway.sbe.v6.70.rfqconfirmation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "RFQConfirmation")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_status = ProtoField.new("Rfq Status", "euronext.optiq.dropcopygateway.sbe.v6.70.rfqstatus", ftypes.UINT8, nil, nil, nil, "rFQStatus")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_type = ProtoField.new("Rfq Type", "euronext.optiq.dropcopygateway.sbe.v6.70.rfqtype", ftypes.UINT8, nil, nil, nil, "rFQType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event = ProtoField.new("Scheduled Event", "euronext.optiq.dropcopygateway.sbe.v6.70.scheduledevent", ftypes.UINT8, nil, nil, nil, "scheduledEvent")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event_time_utc = ProtoField.new("Scheduled Event Time", "euronext.optiq.dropcopygateway.sbe.v6.70.scheduledeventtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "scheduledEventTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event_time = ProtoField.new("Scheduled Event Time", "euronext.optiq.dropcopygateway.sbe.v6.70.scheduledeventtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "scheduledEventTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.schema_id = ProtoField.new("Schema Id", "euronext.optiq.dropcopygateway.sbe.v6.70.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sell_revision_flag = ProtoField.new("Sell Revision Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.sellrevisionflag", ftypes.UINT8, nil, nil, nil, "sellRevisionFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sender_location_id = ProtoField.new("Sender Location Id", "euronext.optiq.dropcopygateway.sbe.v6.70.senderlocationid", ftypes.STRING, nil, nil, nil, "senderLocationID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sequence_time_utc = ProtoField.new("Sequence Time", "euronext.optiq.dropcopygateway.sbe.v6.70.sequencetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "sequenceTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sequence_time = ProtoField.new("Sequence Time", "euronext.optiq.dropcopygateway.sbe.v6.70.sequencetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "sequenceTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session = ProtoField.new("Session", "euronext.optiq.dropcopygateway.sbe.v6.70.session", ftypes.UINT8)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_1 = ProtoField.new("Session 1", "euronext.optiq.dropcopygateway.sbe.v6.70.session1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Session1")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_2 = ProtoField.new("Session 2", "euronext.optiq.dropcopygateway.sbe.v6.70.session2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Session2")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_3 = ProtoField.new("Session 3", "euronext.optiq.dropcopygateway.sbe.v6.70.session3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Session3")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_4 = ProtoField.new("Session 4", "euronext.optiq.dropcopygateway.sbe.v6.70.session4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Session4")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_optional = ProtoField.new("Session Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.sessionoptional", ftypes.UINT8, nil, nil, nil, "session")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_flag = ProtoField.new("Settlement Flag", "euronext.optiq.dropcopygateway.sbe.v6.70.settlementflag", ftypes.UINT8, nil, nil, nil, "settlementFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_flag_optional = ProtoField.new("Settlement Flag Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.settlementflagoptional", ftypes.UINT8, nil, nil, nil, "settlementFlag")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_period = ProtoField.new("Settlement Period", "euronext.optiq.dropcopygateway.sbe.v6.70.settlementperiod", ftypes.UINT8, nil, nil, nil, "settlementPeriod")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_period_optional = ProtoField.new("Settlement Period Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.settlementperiodoptional", ftypes.UINT8, nil, nil, nil, "settlementPeriod")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.short_code_role = ProtoField.new("Short Code Role", "euronext.optiq.dropcopygateway.sbe.v6.70.shortcoderole", ftypes.UINT8, nil, nil, nil, "shortCodeRole")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.short_code_role_qualifier = ProtoField.new("Short Code Role Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.shortcoderolequalifier", ftypes.UINT8, nil, nil, nil, "shortCodeRoleQualifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.side = ProtoField.new("Side", "euronext.optiq.dropcopygateway.sbe.v6.70.side", ftypes.UINT8)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.status_reason = ProtoField.new("Status Reason", "euronext.optiq.dropcopygateway.sbe.v6.70.statusreason", ftypes.UINT8, nil, nil, nil, "statusReason")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_px = ProtoField.new("Stop Px", "euronext.optiq.dropcopygateway.sbe.v6.70.stoppx", ftypes.INT64, nil, nil, nil, "stopPx")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_queue_priority = ProtoField.new("Stop Queue Priority", "euronext.optiq.dropcopygateway.sbe.v6.70.stopqueuepriority", ftypes.UINT64, nil, nil, nil, "stopQueuePriority")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_triggered_time_in_force = ProtoField.new("Stop Triggered Time In Force", "euronext.optiq.dropcopygateway.sbe.v6.70.stoptriggeredtimeinforce", ftypes.UINT8, nil, nil, nil, "stopTriggeredTimeInForce")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_both_orders = ProtoField.new("Stp Both Orders", "euronext.optiq.dropcopygateway.sbe.v6.70.stpbothorders", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "STPBothOrders")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_incoming_order = ProtoField.new("Stp Incoming Order", "euronext.optiq.dropcopygateway.sbe.v6.70.stpincomingorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "STPIncomingOrder")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_resting_order = ProtoField.new("Stp Resting Order", "euronext.optiq.dropcopygateway.sbe.v6.70.stprestingorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "STPRestingOrder")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stpid = ProtoField.new("Stpid", "euronext.optiq.dropcopygateway.sbe.v6.70.stpid", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stressed_market_conditions = ProtoField.new("Stressed Market Conditions", "euronext.optiq.dropcopygateway.sbe.v6.70.stressedmarketconditions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "StressedMarketConditions")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.suspended = ProtoField.new("Suspended", "euronext.optiq.dropcopygateway.sbe.v6.70.suspended", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sweep_order_indicator = ProtoField.new("Sweep Order Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.sweeporderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "SweepOrderIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.symbol_index = ProtoField.new("Symbol Index", "euronext.optiq.dropcopygateway.sbe.v6.70.symbolindex", ftypes.UINT32, nil, nil, nil, "symbolIndex")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.technical_origin = ProtoField.new("Technical Origin", "euronext.optiq.dropcopygateway.sbe.v6.70.technicalorigin", ftypes.UINT8, nil, nil, nil, "technicalOrigin")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.template_id = ProtoField.new("Template Id", "euronext.optiq.dropcopygateway.sbe.v6.70.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.time_in_force = ProtoField.new("Time In Force", "euronext.optiq.dropcopygateway.sbe.v6.70.timeinforce", ftypes.UINT8, nil, nil, nil, "timeInForce")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.time_in_force_optional = ProtoField.new("Time In Force Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.timeinforceoptional", ftypes.UINT8, nil, nil, nil, "timeInForce")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_group = ProtoField.new("Trade Bust Notification Short Codes Details Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_groups = ProtoField.new("Trade Bust Notification Short Codes Details Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_group = ProtoField.new("Trade Bust Notification Short Codes Details Non Modifiable Group", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsnonmodifiablegroup", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_groups = ProtoField.new("Trade Bust Notification Short Codes Details Non Modifiable Groups", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsnonmodifiablegroups", ftypes.STRING, nil, nil, nil, "ShortCodesDetailsNonModifiable Block")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_creation_by_market_operations = ProtoField.new("Trade Creation By Market Operations", "euronext.optiq.dropcopygateway.sbe.v6.70.tradecreationbymarketoperations", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "TradeCreationByMarketOperations")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_qualifier = ProtoField.new("Trade Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.tradequalifier", ftypes.STRING, nil, nil, nil, "TradeQualifier_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_qualifier_optional = ProtoField.new("Trade Qualifier Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.tradequalifieroptional", ftypes.STRING, nil, nil, nil, "TradeQualifier_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_time_utc = ProtoField.new("Trade Time", "euronext.optiq.dropcopygateway.sbe.v6.70.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "tradeTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_time = ProtoField.new("Trade Time", "euronext.optiq.dropcopygateway.sbe.v6.70.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "tradeTime")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_type = ProtoField.new("Trade Type", "euronext.optiq.dropcopygateway.sbe.v6.70.tradetype", ftypes.UINT8, nil, nil, nil, "tradeType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_unique_identifier = ProtoField.new("Trade Unique Identifier", "euronext.optiq.dropcopygateway.sbe.v6.70.tradeuniqueidentifier", ftypes.STRING, nil, nil, nil, "tradeUniqueIdentifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trader_id = ProtoField.new("Trader Id", "euronext.optiq.dropcopygateway.sbe.v6.70.traderid", ftypes.STRING, nil, nil, nil, "traderID")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_at_last = ProtoField.new("Trading At Last", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingatlast", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "TradingAtLast")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_capacity = ProtoField.new("Trading Capacity", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingcapacity", ftypes.UINT8, nil, nil, nil, "tradingCapacity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_capacity_optional = ProtoField.new("Trading Capacity Optional", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingcapacityoptional", ftypes.UINT8, nil, nil, nil, "tradingCapacity")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_group_order_entry_qualifier = ProtoField.new("Trading Group Order Entry Qualifier", "euronext.optiq.dropcopygateway.sbe.v6.70.tradinggrouporderentryqualifier", ftypes.UINT8, nil, nil, nil, "tradingGroupOrderEntryQualifier")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_group_state = ProtoField.new("Trading Group State", "euronext.optiq.dropcopygateway.sbe.v6.70.tradinggroupstate", ftypes.UINT8, nil, nil, nil, "tradingGroupState")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_period = ProtoField.new("Trading Period", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingperiod", ftypes.UINT8, nil, nil, nil, "tradingPeriod")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_session = ProtoField.new("Trading Session", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingsession", ftypes.STRING, nil, nil, nil, "TradingSessionValidity_set bit set")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_side = ProtoField.new("Trading Side", "euronext.optiq.dropcopygateway.sbe.v6.70.tradingside", ftypes.UINT8, nil, nil, nil, "tradingSide")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.transaction_price_type = ProtoField.new("Transaction Price Type", "euronext.optiq.dropcopygateway.sbe.v6.70.transactionpricetype", ftypes.UINT8, nil, nil, nil, "transactionPriceType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.transparency_indicator = ProtoField.new("Transparency Indicator", "euronext.optiq.dropcopygateway.sbe.v6.70.transparencyindicator", ftypes.UINT8, nil, nil, nil, "transparencyIndicator")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.uncrossing_trade = ProtoField.new("Uncrossing Trade", "euronext.optiq.dropcopygateway.sbe.v6.70.uncrossingtrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "UncrossingTrade")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.undisclosed_iceberg_type = ProtoField.new("Undisclosed Iceberg Type", "euronext.optiq.dropcopygateway.sbe.v6.70.undisclosedicebergtype", ftypes.UINT8, nil, nil, nil, "undisclosedIcebergType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.undisclosed_price = ProtoField.new("Undisclosed Price", "euronext.optiq.dropcopygateway.sbe.v6.70.undisclosedprice", ftypes.INT64, nil, nil, nil, "undisclosedPrice")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.unused_bit_1 = ProtoField.new("Unused Bit 1", "euronext.optiq.dropcopygateway.sbe.v6.70.unusedbit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "1 unused bit")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.update_type = ProtoField.new("Update Type", "euronext.optiq.dropcopygateway.sbe.v6.70.updatetype", ftypes.UINT8, nil, nil, nil, "updateType")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.use_of_cross_partition = ProtoField.new("Use Of Cross Partition", "euronext.optiq.dropcopygateway.sbe.v6.70.useofcrosspartition", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "UseOfCrossPartition")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.version = ProtoField.new("Version", "euronext.optiq.dropcopygateway.sbe.v6.70.version", ftypes.UINT16, nil, nil, nil, "Schema version")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.wholesale_allowed = ProtoField.new("Wholesale Allowed", "euronext.optiq.dropcopygateway.sbe.v6.70.wholesaleallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "WholesaleAllowed")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.wholesale_trade_type = ProtoField.new("Wholesale Trade Type", "euronext.optiq.dropcopygateway.sbe.v6.70.wholesaletradetype", ftypes.UINT8, nil, nil, nil, "wholesaleTradeType")

-- Euronext Optiq DropCopyGateway Sbe 6.70 Framing
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frame_header = ProtoField.new("Frame Header", "euronext.optiq.dropcopygateway.sbe.v6.70.frameheader", ftypes.STRING, nil, nil, nil, "Optiq length prefix, read before the message it frames")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message = ProtoField.new("Message", "euronext.optiq.dropcopygateway.sbe.v6.70.message", ftypes.STRING, nil, nil, nil, "Optiq Tcp Message")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_header = ProtoField.new("Message Header", "euronext.optiq.dropcopygateway.sbe.v6.70.messageheader", ftypes.STRING, nil, nil, nil, "Optiq Sbe message header — message identifiers and length of message root")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.packet = ProtoField.new("Packet", "euronext.optiq.dropcopygateway.sbe.v6.70.packet", ftypes.STRING, nil, nil, nil, "Optiq Tcp Packet")

-- Euronext Optiq DropCopyGateway 6.70 Application Messages
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_clear_book_message = ProtoField.new("Dc Clear Book Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcclearbookmessage", ftypes.STRING, nil, nil, nil, "DCClearBookMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_declaration_new_message = ProtoField.new("Dc Declaration New Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcdeclarationnewmessage", ftypes.STRING, nil, nil, nil, "DCDeclarationNewMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_market_status_change_message = ProtoField.new("Dc Market Status Change Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcmarketstatuschangemessage", ftypes.STRING, nil, nil, nil, "DCMarketStatusChangeMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_price_update_message = ProtoField.new("Dc Price Update Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcpriceupdatemessage", ftypes.STRING, nil, nil, nil, "DCPriceUpdateMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_quote_message = ProtoField.new("Dc Quote Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessage", ftypes.STRING, nil, nil, nil, "DCQuoteMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_quote_request_message = ProtoField.new("Dc Quote Request Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessage", ftypes.STRING, nil, nil, nil, "DCQuoteRequestMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_cancel_message = ProtoField.new("Dc Short Declaration Cancel Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortdeclarationcancelmessage", ftypes.STRING, nil, nil, nil, "DCShortDeclarationCancelMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_fill_message = ProtoField.new("Dc Short Declaration Fill Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortdeclarationfillmessage", ftypes.STRING, nil, nil, nil, "DCShortDeclarationFillMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_reject_message = ProtoField.new("Dc Short Declaration Reject Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortdeclarationrejectmessage", ftypes.STRING, nil, nil, nil, "DCShortDeclarationRejectMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_order_reject_message = ProtoField.new("Dc Short Order Reject Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessage", ftypes.STRING, nil, nil, nil, "DCShortOrderRejectMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_cancellation_message = ProtoField.new("Dc Short Trade Cancellation Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradecancellationmessage", ftypes.STRING, nil, nil, nil, "DCShortTradeCancellationMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_declaration_cancellation_message = ProtoField.new("Dc Short Trade Declaration Cancellation Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradedeclarationcancellationmessage", ftypes.STRING, nil, nil, nil, "DCShortTradeDeclarationCancellationMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_declaration_message = ProtoField.new("Dc Short Trade Declaration Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradedeclarationmessage", ftypes.STRING, nil, nil, nil, "DCShortTradeDeclarationMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_static_collars_message = ProtoField.new("Dc Static Collars Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcstaticcollarsmessage", ftypes.STRING, nil, nil, nil, "DCStaticCollarsMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_trade_bust_declaration_message = ProtoField.new("Dc Trade Bust Declaration Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dctradebustdeclarationmessage", ftypes.STRING, nil, nil, nil, "DCTradeBustDeclarationMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_trade_message = ProtoField.new("Dc Trade Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessage", ftypes.STRING, nil, nil, nil, "DCTradeMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dcafqrfe_message = ProtoField.new("Dcafqrfe Message", "euronext.optiq.dropcopygateway.sbe.v6.70.dcafqrfemessage", ftypes.STRING, nil, nil, nil, "DCAFQRFEMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_message = ProtoField.new("Long Order Message", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermessage", ftypes.STRING, nil, nil, nil, "DCLongOrderMessage")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_message = ProtoField.new("Trade Bust Notification Message", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationmessage", ftypes.STRING, nil, nil, nil, "DCTradeBustNotificationMessage")

-- Euronext Optiq DropCopyGateway Sbe 6.70 Generated Fields
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_group_index = ProtoField.new("D C Quote Message Bid Quoterep Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagebidquoterepgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_group_index = ProtoField.new("D C Quote Message Clearing Dataset Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageclearingdatasetgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_group_index = ProtoField.new("D C Quote Message Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagemodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_group_index = ProtoField.new("D C Quote Message Non Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessagenonmodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_group_index = ProtoField.new("D C Quote Message Offer Quoterep Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquotemessageofferquoterepgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_group_index = ProtoField.new("D C Quote Request Message Non Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagenonmodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_group_index = ProtoField.new("D C Quote Request Message Rf Q Optional Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessagerfqoptionalfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_group_index = ProtoField.new("D C Quote Request Message Short Codes Details Non Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcquoterequestmessageshortcodesdetailsnonmodifiablegroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_group_index = ProtoField.new("D C Short Order Reject Message Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessagemodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_group_index = ProtoField.new("D C Short Order Reject Message Short Codes Details Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshortorderrejectmessageshortcodesdetailsmodifiablegroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_group_index = ProtoField.new("D C Short Trade Declaration Message Short Trade Declarations Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcshorttradedeclarationmessageshorttradedeclarationsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_group_index = ProtoField.new("D C Static Collars Message Static Collarsrep Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dcstaticcollarsmessagestaticcollarsrepgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_group_index = ProtoField.new("D C Trade Message Matched Declarations Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematcheddeclarationsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_group_index = ProtoField.new("D C Trade Message Matched Orders Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.dctrademessagematchedordersgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_group_index = ProtoField.new("Long Order Additional Infos Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderadditionalinfosgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_group_index = ProtoField.new("Long Order Clearing Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderclearingfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_group_index = ProtoField.new("Long Order Commercial Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordercommercialfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_group_index = ProtoField.new("Long Order Extended Clearing Account Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderextendedclearingaccountgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_group_index = ProtoField.new("Long Order Free Text Section Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderfreetextsectiongroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_group_index = ProtoField.new("Long Order Modifiable Commercial Investor Field Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiablecommercialinvestorfieldgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_group_index = ProtoField.new("Long Order Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordermodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_group_index = ProtoField.new("Long Order Non Modifiable Commercial Investor Field Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiablecommercialinvestorfieldgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_group_index = ProtoField.new("Long Order Non Modifiable Opt Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableoptfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_group_index = ProtoField.new("Long Order Non Modifiable Short Codes Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordernonmodifiableshortcodesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_group_index = ProtoField.new("Long Order Optional Fields Derivatives Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsderivativesgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_group_index = ProtoField.new("Long Order Optional Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderoptionalfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_group_index = ProtoField.new("Long Order Short Codes Details Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsmodifiablegroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_group_index = ProtoField.new("Long Order Short Codes Details Non Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longordershortcodesdetailsnonmodifiablegroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_group_index = ProtoField.new("Long Order Strategy Fields Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.longorderstrategyfieldsgroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_group_index = ProtoField.new("Trade Bust Notification Short Codes Details Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsmodifiablegroupindex", ftypes.UINT16)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_group_index = ProtoField.new("Trade Bust Notification Short Codes Details Non Modifiable Group Index", "euronext.optiq.dropcopygateway.sbe.v6.70.tradebustnotificationshortcodesdetailsnonmodifiablegroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.undecoded = ProtoExpert.new("euronext.optiq.dropcopygateway.sbe.v6.70.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.trailing_bytes = ProtoExpert.new("euronext.optiq.dropcopygateway.sbe.v6.70.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.frame_too_small = ProtoExpert.new("euronext.optiq.dropcopygateway.sbe.v6.70.frametoosmall", "Frame too small to reach the end of its Frame Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Euronext Optiq DropCopyGateway Sbe 6.70 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Euronext Optiq DropCopyGateway Sbe 6.70 Element Dissection Options
show.structs = true
show.repeating_groups = true
show.headers = true
show.application_messages = true
show.indexes = true

-- Register Euronext Optiq DropCopyGateway Sbe 6.70 Show Options
omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_application_messages then
    show.application_messages = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_application_messages
  end
  if show.headers ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_headers then
    show.headers = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_headers
  end
  if show.repeating_groups ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_repeating_groups then
    show.repeating_groups = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_repeating_groups
  end
  if show.structs ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_structs then
    show.structs = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_structs
  end
  if show.indexes ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_indexes then
    show.indexes = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.show_indexes
  end
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format ~= omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.timestamp_format then
    euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format = omi_euronext_optiq_dropcopygateway_sbe_v6_70.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Euronext Optiq DropCopyGateway Sbe 6.70 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Access Flag

euronext_optiq_dropcopygateway_sbe_v6_70.access_flag = {}

-- Size: Access Flag
euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.size = 1

-- Parse: Access Flag
euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.parse = TvbRange.uint

-- Display: Access Flag
euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Access Flag: No Value"
  end

  return "Access Flag: "..value
end

-- Dissect: Access Flag
euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.access_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Number

euronext_optiq_dropcopygateway_sbe_v6_70.account_number = {}

-- Size: Account Number
euronext_optiq_dropcopygateway_sbe_v6_70.account_number.size = 12

-- Display: Account Number
euronext_optiq_dropcopygateway_sbe_v6_70.account_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Number: No Value"
  end

  return "Account Number: "..value
end

-- Dissect: Account Number
euronext_optiq_dropcopygateway_sbe_v6_70.account_number.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_number.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account Number: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type

euronext_optiq_dropcopygateway_sbe_v6_70.account_type = {}

-- Size: Account Type
euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size = 1

-- Parse: Account Type
euronext_optiq_dropcopygateway_sbe_v6_70.account_type.parse = TvbRange.uint

-- Display: Account Type
euronext_optiq_dropcopygateway_sbe_v6_70.account_type.labels = {
  [1] = "Account Type: Client (1)",
  [2] = "Account Type: House (2)",
  [4] = "Account Type: Ro (4)",
  [5] = "Account Type: Assigned Broker (5)",
  [6] = "Account Type: Liquidity Provider (6)",
  [7] = "Account Type: Related Party (7)",
  [8] = "Account Type: Structured Product Market Maker (8)",
  [14] = "Account Type: Omega Client (14)",
  [15] = "Account Type: Ceres Client (15)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.account_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type Cross

euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross = {}

-- Size: Account Type Cross
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.size = 1

-- Parse: Account Type Cross
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.parse = TvbRange.uint

-- Display: Account Type Cross
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.display = function(value)
  if value == 1 then
    return "Account Type Cross: Client (1)"
  end
  if value == 2 then
    return "Account Type Cross: House (2)"
  end
  if value == 4 then
    return "Account Type Cross: Ro (4)"
  end
  if value == 5 then
    return "Account Type Cross: Assigned Broker (5)"
  end
  if value == 6 then
    return "Account Type Cross: Liquidity Provider (6)"
  end
  if value == 7 then
    return "Account Type Cross: Related Party (7)"
  end
  if value == 8 then
    return "Account Type Cross: Structured Product Market Maker (8)"
  end
  if value == 9 then
    return "Account Type Cross: Managed Client (9)"
  end
  if value == 10 then
    return "Account Type Cross: Foreign (10)"
  end
  if value == 11 then
    return "Account Type Cross: Managed Foreign (11)"
  end
  if value == 12 then
    return "Account Type Cross: Liquidity Contract (12)"
  end
  if value == 13 then
    return "Account Type Cross: Undertakingfor Collective Investment (13)"
  end
  if value == 14 then
    return "Account Type Cross: Omega Client (14)"
  end
  if value == 15 then
    return "Account Type Cross: Ceres Client (15)"
  end
  if value == 255 then
    return "Account Type Cross: No Value"
  end

  return "Account Type Cross: Unknown("..value..")"
end

-- Dissect: Account Type Cross
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_cross, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type Internal

euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal = {}

-- Size: Account Type Internal
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.size = 1

-- Parse: Account Type Internal
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.parse = TvbRange.uint

-- Display: Account Type Internal
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.labels = {
  [1] = "Account Type Internal: Client (1)",
  [2] = "Account Type Internal: House (2)",
  [3] = "Account Type Internal: Retail Liquidity Provider (3)",
  [4] = "Account Type Internal: Ro (4)",
  [5] = "Account Type Internal: Assigned Broker (5)",
  [6] = "Account Type Internal: Liquidity Provider (6)",
  [7] = "Account Type Internal: Related Party (7)",
  [8] = "Account Type Internal: Structured Product Market Maker (8)",
  [9] = "Account Type Internal: Managed Client (9)",
  [10] = "Account Type Internal: Foreign (10)",
  [11] = "Account Type Internal: Managed Foreign (11)",
  [12] = "Account Type Internal: Liquidity Contract (12)",
  [13] = "Account Type Internal: Undertakingfor Collective Investment (13)",
  [14] = "Account Type Internal: Omega Client (14)",
  [15] = "Account Type Internal: Ceres Client (15)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.labels[value] or "Account Type Internal: Unknown("..value..")"
end

-- Dissect: Account Type Internal
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_internal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type Internal Optional: accountTypeInternal

euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional = {}

-- Size: Account Type Internal Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.size = 1

-- Parse: Account Type Internal Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.parse = TvbRange.uint

-- Display: Account Type Internal Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.display = function(value)
  if value == 1 then
    return "Account Type Internal Optional: Client (1)"
  end
  if value == 2 then
    return "Account Type Internal Optional: House (2)"
  end
  if value == 3 then
    return "Account Type Internal Optional: Retail Liquidity Provider (3)"
  end
  if value == 4 then
    return "Account Type Internal Optional: Ro (4)"
  end
  if value == 5 then
    return "Account Type Internal Optional: Assigned Broker (5)"
  end
  if value == 6 then
    return "Account Type Internal Optional: Liquidity Provider (6)"
  end
  if value == 7 then
    return "Account Type Internal Optional: Related Party (7)"
  end
  if value == 8 then
    return "Account Type Internal Optional: Structured Product Market Maker (8)"
  end
  if value == 9 then
    return "Account Type Internal Optional: Managed Client (9)"
  end
  if value == 10 then
    return "Account Type Internal Optional: Foreign (10)"
  end
  if value == 11 then
    return "Account Type Internal Optional: Managed Foreign (11)"
  end
  if value == 12 then
    return "Account Type Internal Optional: Liquidity Contract (12)"
  end
  if value == 13 then
    return "Account Type Internal Optional: Undertakingfor Collective Investment (13)"
  end
  if value == 14 then
    return "Account Type Internal Optional: Omega Client (14)"
  end
  if value == 15 then
    return "Account Type Internal Optional: Ceres Client (15)"
  end
  if value == 255 then
    return "Account Type Internal Optional: No Value"
  end

  return "Account Type Internal Optional: Unknown("..value..")"
end

-- Dissect: Account Type Internal Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_internal_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type Optional: accountType

euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional = {}

-- Size: Account Type Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.size = 1

-- Parse: Account Type Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.parse = TvbRange.uint

-- Display: Account Type Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.display = function(value)
  if value == 1 then
    return "Account Type Optional: Client (1)"
  end
  if value == 2 then
    return "Account Type Optional: House (2)"
  end
  if value == 4 then
    return "Account Type Optional: Ro (4)"
  end
  if value == 5 then
    return "Account Type Optional: Assigned Broker (5)"
  end
  if value == 6 then
    return "Account Type Optional: Liquidity Provider (6)"
  end
  if value == 7 then
    return "Account Type Optional: Related Party (7)"
  end
  if value == 8 then
    return "Account Type Optional: Structured Product Market Maker (8)"
  end
  if value == 14 then
    return "Account Type Optional: Omega Client (14)"
  end
  if value == 15 then
    return "Account Type Optional: Ceres Client (15)"
  end
  if value == 255 then
    return "Account Type Optional: No Value"
  end

  return "Account Type Optional: Unknown("..value..")"
end

-- Dissect: Account Type Optional
euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.account_type_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ack Phase

euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase = {}

-- Size: Ack Phase
euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.size = 1

-- Parse: Ack Phase
euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.parse = TvbRange.uint

-- Display: Ack Phase
euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.display = function(value)
  if value == 1 then
    return "Ack Phase: Continuous Trading Phase (1)"
  end
  if value == 2 then
    return "Ack Phase: Call Phase (2)"
  end
  if value == 3 then
    return "Ack Phase: Halt Phase (3)"
  end
  if value == 4 then
    return "Ack Phase: Closed Phase (4)"
  end
  if value == 5 then
    return "Ack Phase: Trading At Last Phase (5)"
  end
  if value == 6 then
    return "Ack Phase: Reserved (6)"
  end
  if value == 7 then
    return "Ack Phase: Suspended (7)"
  end
  if value == 8 then
    return "Ack Phase: Random Uncrossing Phase (8)"
  end
  if value == 9 then
    return "Ack Phase: Uncrossing Phase (9)"
  end
  if value == 255 then
    return "Ack Phase: No Value"
  end

  return "Ack Phase: Unknown("..value..")"
end

-- Dissect: Ack Phase
euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_phase, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ack Type

euronext_optiq_dropcopygateway_sbe_v6_70.ack_type = {}

-- Size: Ack Type
euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.size = 1

-- Parse: Ack Type
euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.parse = TvbRange.uint

-- Display: Ack Type
euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.display = function(value)
  if value == 0 then
    return "Ack Type: New Order Ack (0)"
  end
  if value == 1 then
    return "Ack Type: Replace Ack (1)"
  end
  if value == 2 then
    return "Ack Type: Order Creation By Market Operations (2)"
  end
  if value == 3 then
    return "Ack Type: Stop Triggered Ack (3)"
  end
  if value == 4 then
    return "Ack Type: Collar Confirmation Ack (4)"
  end
  if value == 5 then
    return "Ack Type: Refilled Iceberg Ack (5)"
  end
  if value == 6 then
    return "Ack Type: Mtl Second Ack (6)"
  end
  if value == 7 then
    return "Ack Type: Knock In By Issuer Kibi Ack (7)"
  end
  if value == 8 then
    return "Ack Type: Knock Out By Issuer Kobi Ack (8)"
  end
  if value == 9 then
    return "Ack Type: Payment After Knock Out Pako Ack (9)"
  end
  if value == 10 then
    return "Ack Type: Price Input Ack (10)"
  end
  if value == 11 then
    return "Ack Type: Rfq Ack (11)"
  end
  if value == 12 then
    return "Ack Type: Bid Only Ack (12)"
  end
  if value == 13 then
    return "Ack Type: Offer Only Ack (13)"
  end
  if value == 14 then
    return "Ack Type: Iceberg Transformedto Limit (14)"
  end
  if value == 15 then
    return "Ack Type: Ownership Request Ack (15)"
  end
  if value == 16 then
    return "Ack Type: Vfuvfc Triggered Ack (16)"
  end
  if value == 17 then
    return "Ack Type: Open Order Request Ack (17)"
  end
  if value == 18 then
    return "Ack Type: Reload Ack (18)"
  end
  if value == 21 then
    return "Ack Type: Rfie Ack (21)"
  end
  if value == 22 then
    return "Ack Type: Cross Order Ack (22)"
  end
  if value == 23 then
    return "Ack Type: Move Darkto Co Bas Limit (23)"
  end
  if value == 24 then
    return "Ack Type: Move Darkto Co Bas Market (24)"
  end
  if value == 25 then
    return "Ack Type: Parkedduetoendof Session (25)"
  end
  if value == 26 then
    return "Ack Type: Auto Rfq Confirmation Ack (26)"
  end
  if value == 27 then
    return "Ack Type: Avd Triggered Ack (27)"
  end
  if value == 255 then
    return "Ack Type: No Value"
  end

  return "Ack Type: Unknown("..value..")"
end

-- Dissect: Ack Type
euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Afq Indicator

euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator = {}

-- Size: Afq Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.size = 1

-- Parse: Afq Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.parse = TvbRange.uint

-- Display: Afq Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.display = function(value)
  return "Afq Indicator: "..value
end

-- Dissect: Afq Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.afq_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Afq Reason

euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason = {}

-- Size: Afq Reason
euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.size = 1

-- Parse: Afq Reason
euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.parse = TvbRange.uint

-- Display: Afq Reason
euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.display = function(value)
  if value == 1 then
    return "Afq Reason: Quotecancelledbythe Liquidity Provider (1)"
  end
  if value == 2 then
    return "Afq Reason: Quotecancelledby Market Control (2)"
  end
  if value == 3 then
    return "Afq Reason: Noquote Mminutesbeforeanuncrossing (3)"
  end
  if value == 4 then
    return "Afq Reason: Noquote Ssecondsbeforeanuncrossing (4)"
  end
  if value == 5 then
    return "Afq Reason: Quotecompletelymatched (5)"
  end
  if value == 255 then
    return "Afq Reason: No Value"
  end

  return "Afq Reason: Unknown("..value..")"
end

-- Dissect: Afq Reason
euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.afq_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Error Code

euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code = {}

-- Size: Bid Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.size = 2

-- Parse: Bid Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.parse = TvbRange.le_uint

-- Display: Bid Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Bid Error Code: No Value"
  end

  return "Bid Error Code: "..value
end

-- Dissect: Bid Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Leaves Quantity

euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity = {}

-- Size: Bid Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.size = 8

-- Parse: Bid Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.parse = TvbRange.le_uint64

-- Display: Bid Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Leaves Quantity: No Value"
  end

  return "Bid Leaves Quantity: "..value
end

-- Dissect: Bid Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_leaves_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Oe Session Id

euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id = {}

-- Size: Bid Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.size = 8

-- Parse: Bid Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.parse = TvbRange.le_uint64

-- Display: Bid Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Oe Session Id: No Value"
  end

  return "Bid Oe Session Id: "..value
end

-- Dissect: Bid Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_oe_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Order Id

euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id = {}

-- Size: Bid Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.size = 8

-- Parse: Bid Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.parse = TvbRange.le_uint64

-- Display: Bid Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Order Id: No Value"
  end

  return "Bid Order Id: "..value
end

-- Dissect: Bid Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Previous Px

euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px = {}

-- Size: Bid Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.size = 8

-- Parse: Bid Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.parse = TvbRange.le_int64

-- Display: Bid Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Bid Previous Px: No Value"
  end

  return "Bid Previous Px: "..value
end

-- Dissect: Bid Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_previous_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Previous Size

euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size = {}

-- Size: Bid Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.size = 8

-- Parse: Bid Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.parse = TvbRange.le_uint64

-- Display: Bid Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Previous Size: No Value"
  end

  return "Bid Previous Size: "..value
end

-- Dissect: Bid Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_previous_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Px

euronext_optiq_dropcopygateway_sbe_v6_70.bid_px = {}

-- Size: Bid Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.size = 8

-- Parse: Bid Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.parse = TvbRange.le_int64

-- Display: Bid Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Bid Px: No Value"
  end

  return "Bid Px: "..value
end

-- Dissect: Bid Px
euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Quote Priority

euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority = {}

-- Size: Bid Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.size = 8

-- Parse: Bid Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.parse = TvbRange.le_uint64

-- Display: Bid Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Quote Priority: No Value"
  end

  return "Bid Quote Priority: "..value
end

-- Dissect: Bid Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_quote_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size

euronext_optiq_dropcopygateway_sbe_v6_70.bid_size = {}

-- Size: Bid Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.size = 8

-- Parse: Bid Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.parse = TvbRange.le_uint64

-- Display: Bid Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Bid Size: No Value"
  end

  return "Bid Size: "..value
end

-- Dissect: Bid Size
euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

euronext_optiq_dropcopygateway_sbe_v6_70.block_length = {}

-- Size: Block Length
euronext_optiq_dropcopygateway_sbe_v6_70.block_length.size = 2

-- Parse: Block Length
euronext_optiq_dropcopygateway_sbe_v6_70.block_length.parse = TvbRange.le_uint

-- Display: Block Length
euronext_optiq_dropcopygateway_sbe_v6_70.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
euronext_optiq_dropcopygateway_sbe_v6_70.block_length.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.block_length.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.block_length.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length Short: blockLength

euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short = {}

-- Size: Block Length Short
euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.size = 1

-- Parse: Block Length Short
euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.block_length_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book In

euronext_optiq_dropcopygateway_sbe_v6_70.book_in = {}

-- Size: Book In
euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size = 8

-- Parse: Book In
euronext_optiq_dropcopygateway_sbe_v6_70.book_in.parse = TvbRange.le_uint64

-- Dissect: Book In
euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book In Optional: bookIn

euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional = {}

-- Size: Book In Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.size = 8

-- Parse: Book In Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.parse = TvbRange.le_uint64

-- Dissect: Book In Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_optional
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_optional_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Book In Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book In Time

euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time = {}

-- Size: Book In Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.size = 8

-- Parse: Book In Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.parse = TvbRange.le_uint64

-- Dissect: Book In Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_in_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Out Time

euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time = {}

-- Size: Book Out Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size = 8

-- Parse: Book Out Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.parse = TvbRange.le_uint64

-- Dissect: Book Out Time
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Out Time Optional: bookOUTTime

euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional = {}

-- Size: Book Out Time Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.size = 8

-- Parse: Book Out Time Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.parse = TvbRange.le_uint64

-- Dissect: Book Out Time Optional
euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_optional
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_out_time_optional_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Book Out Time Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book State

euronext_optiq_dropcopygateway_sbe_v6_70.book_state = {}

-- Size: Book State
euronext_optiq_dropcopygateway_sbe_v6_70.book_state.size = 1

-- Parse: Book State
euronext_optiq_dropcopygateway_sbe_v6_70.book_state.parse = TvbRange.uint

-- Display: Book State
euronext_optiq_dropcopygateway_sbe_v6_70.book_state.labels = {
  [1] = "Book State: Inaccessible (1)",
  [2] = "Book State: Closed (2)",
  [3] = "Book State: Call (3)",
  [4] = "Book State: Uncrossing (4)",
  [5] = "Book State: Continuous (5)",
  [6] = "Book State: Halted (6)",
  [7] = "Book State: Continuous Uncrossing (7)",
  [8] = "Book State: Suspended (8)",
  [9] = "Book State: Reserved (9)",
  [10] = "Book State: Random Uncrossing Period (10)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.book_state.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.book_state.labels[value] or "Book State: Unknown("..value..")"
end

-- Dissect: Book State
euronext_optiq_dropcopygateway_sbe_v6_70.book_state.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.book_state.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.book_state.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.book_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.book_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Breached Collar Price

euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price = {}

-- Size: Breached Collar Price
euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.size = 8

-- Parse: Breached Collar Price
euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.parse = TvbRange.le_int64

-- Display: Breached Collar Price
euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Breached Collar Price: No Value"
  end

  return "Breached Collar Price: "..value
end

-- Dissect: Breached Collar Price
euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.breached_collar_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Revision Flag

euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag = {}

-- Size: Buy Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.size = 1

-- Parse: Buy Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.parse = TvbRange.uint

-- Display: Buy Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.display = function(value)
  if value == 0 then
    return "Buy Revision Flag: New (0)"
  end
  if value == 1 then
    return "Buy Revision Flag: Replacement (1)"
  end
  if value == 2 then
    return "Buy Revision Flag: Cancellation (2)"
  end
  if value == 255 then
    return "Buy Revision Flag: No Value"
  end

  return "Buy Revision Flag: Unknown("..value..")"
end

-- Dissect: Buy Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.buy_revision_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Change Type

euronext_optiq_dropcopygateway_sbe_v6_70.change_type = {}

-- Size: Change Type
euronext_optiq_dropcopygateway_sbe_v6_70.change_type.size = 1

-- Parse: Change Type
euronext_optiq_dropcopygateway_sbe_v6_70.change_type.parse = TvbRange.uint

-- Display: Change Type
euronext_optiq_dropcopygateway_sbe_v6_70.change_type.labels = {
  [0] = "Change Type: Status Changes (0)",
  [1] = "Change Type: Scheduled Event Notification (1)",
  [2] = "Change Type: Status Changeand Scheduled Event Notification (2)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.change_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.change_type.labels[value] or "Change Type: Unknown("..value..")"
end

-- Dissect: Change Type
euronext_optiq_dropcopygateway_sbe_v6_70.change_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.change_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.change_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.change_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.change_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clear Book Origin

euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin = {}

-- Size: Clear Book Origin
euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.size = 1

-- Parse: Clear Book Origin
euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.parse = TvbRange.uint

-- Display: Clear Book Origin
euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.display = function(value)
  if value == 0 then
    return "Clear Book Origin: Failover (0)"
  end
  if value == 1 then
    return "Clear Book Origin: Cold Restart (1)"
  end
  if value == 255 then
    return "Clear Book Origin: No Value"
  end

  return "Clear Book Origin: Unknown("..value..")"
end

-- Dissect: Clear Book Origin
euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clear_book_origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account = {}

-- Size: Clearing Account
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size = 16

-- Display: Clearing Account
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Id

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id = {}

-- Size: Clearing Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.size = 8

-- Display: Clearing Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm Id: No Value"
  end

  return "Clearing Firm Id: "..value
end

-- Dissect: Clearing Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Id Optional: clearingFirmID

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional = {}

-- Size: Clearing Firm Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size = 8

-- Display: Clearing Firm Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm Id Optional: No Value"
  end

  return "Clearing Firm Id Optional: "..value
end

-- Dissect: Clearing Firm Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm Id Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_firm_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Instruction

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction = {}

-- Size: Clearing Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.size = 2

-- Parse: Clearing Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.parse = TvbRange.le_uint

-- Display: Clearing Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.labels = {
  [0] = "Clearing Instruction: Processnormallyformerly Systematicposting (0)",
  [8] = "Clearing Instruction: Manualmode (8)",
  [9] = "Clearing Instruction: Automaticpostingmode (9)",
  [10] = "Clearing Instruction: Automaticgiveupmode (10)",
  [4008] = "Clearing Instruction: Automaticandaccountauthorization (4008)",
  [4009] = "Clearing Instruction: Manualandaccountauthorization (4009)",
  [4010] = "Clearing Instruction: Giveuptosinglefirm (4010)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.labels[value] or "Clearing Instruction: Unknown("..value..")"
end

-- Dissect: Clearing Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Instruction Optional: clearingInstruction

euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional = {}

-- Size: Clearing Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.size = 2

-- Parse: Clearing Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.parse = TvbRange.le_uint

-- Display: Clearing Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.display = function(value)
  if value == 0 then
    return "Clearing Instruction Optional: Processnormallyformerly Systematicposting (0)"
  end
  if value == 8 then
    return "Clearing Instruction Optional: Manualmode (8)"
  end
  if value == 9 then
    return "Clearing Instruction Optional: Automaticpostingmode (9)"
  end
  if value == 10 then
    return "Clearing Instruction Optional: Automaticgiveupmode (10)"
  end
  if value == 4008 then
    return "Clearing Instruction Optional: Automaticandaccountauthorization (4008)"
  end
  if value == 4009 then
    return "Clearing Instruction Optional: Manualandaccountauthorization (4009)"
  end
  if value == 4010 then
    return "Clearing Instruction Optional: Giveuptosinglefirm (4010)"
  end
  if value == 65535 then
    return "Clearing Instruction Optional: No Value"
  end

  return "Clearing Instruction Optional: Unknown("..value..")"
end

-- Dissect: Clearing Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.clearing_instruction_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id

euronext_optiq_dropcopygateway_sbe_v6_70.client_id = {}

-- Size: Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_id.size = 8

-- Display: Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id: No Value"
  end

  return "Client Id: "..value
end

-- Dissect: Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.client_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.client_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Client Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id

euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id = {}

-- Size: Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size = 8

-- Parse: Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.parse = TvbRange.le_int64

-- Display: Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id Optional: clientOrderID

euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional = {}

-- Size: Client Order Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.size = 8

-- Parse: Client Order Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.parse = TvbRange.le_int64

-- Display: Client Order Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Client Order Id Optional: No Value"
  end

  return "Client Order Id Optional: "..value
end

-- Dissect: Client Order Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.client_order_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Collar Rej Type

euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type = {}

-- Size: Collar Rej Type
euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.size = 1

-- Parse: Collar Rej Type
euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.parse = TvbRange.uint

-- Display: Collar Rej Type
euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.display = function(value)
  if value == 1 then
    return "Collar Rej Type: Lowdynamiccollar (1)"
  end
  if value == 2 then
    return "Collar Rej Type: Highdynamiccollar (2)"
  end
  if value == 3 then
    return "Collar Rej Type: Lowstaticcollar (3)"
  end
  if value == 4 then
    return "Collar Rej Type: Highstaticcollar (4)"
  end
  if value == 255 then
    return "Collar Rej Type: No Value"
  end

  return "Collar Rej Type: Unknown("..value..")"
end

-- Dissect: Collar Rej Type
euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.collar_rej_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Consume Time

euronext_optiq_dropcopygateway_sbe_v6_70.consume_time = {}

-- Size: Consume Time
euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size = 8

-- Parse: Consume Time
euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.parse = TvbRange.le_uint64

-- Dissect: Consume Time
euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.consume_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.consume_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Symbol Index

euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index = {}

-- Size: Contract Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.size = 4

-- Parse: Contract Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.parse = TvbRange.le_uint

-- Display: Contract Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Contract Symbol Index: No Value"
  end

  return "Contract Symbol Index: "..value
end

-- Dissect: Contract Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.contract_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counterpart Firm Id

euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id = {}

-- Size: Counterpart Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.size = 8

-- Display: Counterpart Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Counterpart Firm Id: No Value"
  end

  return "Counterpart Firm Id: "..value
end

-- Dissect: Counterpart Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Counterpart Firm Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.counterpart_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counterparty Reason Type

euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type = {}

-- Size: Counterparty Reason Type
euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.size = 1

-- Parse: Counterparty Reason Type
euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.parse = TvbRange.uint

-- Display: Counterparty Reason Type
euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.display = function(value)
  if value == 1 then
    return "Counterparty Reason Type: Internal Matching Service (1)"
  end
  if value == 2 then
    return "Counterparty Reason Type: Internal Clearing Service (2)"
  end
  if value == 3 then
    return "Counterparty Reason Type: Primary Market Modelandnotbroadcasttothe Clearing House (3)"
  end
  if value == 4 then
    return "Counterparty Reason Type: Public Auctions Market Vpu (4)"
  end
  if value == 5 then
    return "Counterparty Reason Type: Nonclearableinstrument (5)"
  end
  if value == 6 then
    return "Counterparty Reason Type: Firm Id Publication Rfq (6)"
  end
  if value == 7 then
    return "Counterparty Reason Type: Bilateral Settlement (7)"
  end
  if value == 255 then
    return "Counterparty Reason Type: No Value"
  end

  return "Counterparty Reason Type: Unknown("..value..")"
end

-- Dissect: Counterparty Reason Type
euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.counterparty_reason_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Order Indicator

euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator = {}

-- Size: Cross Order Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size = 1

-- Parse: Cross Order Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.parse = TvbRange.uint

-- Display: Cross Order Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.display = function(value)
  return "Cross Order Indicator: "..value
end

-- Dissect: Cross Order Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.cross_order_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Order Indicator Optional: crossOrderIndicator

euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional = {}

-- Size: Cross Order Indicator Optional
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.size = 1

-- Parse: Cross Order Indicator Optional
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.parse = TvbRange.uint

-- Display: Cross Order Indicator Optional
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Cross Order Indicator Optional: No Value"
  end

  return "Cross Order Indicator Optional: "..value
end

-- Dissect: Cross Order Indicator Optional
euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.cross_order_indicator_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declaration Event Type

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type = {}

-- Size: Declaration Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size = 1

-- Parse: Declaration Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.parse = TvbRange.uint

-- Display: Declaration Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.labels = {
  [1] = "Declaration Event Type: New (1)",
  [2] = "Declaration Event Type: Confirmed (2)",
  [3] = "Declaration Event Type: Canceled (3)",
  [4] = "Declaration Event Type: Matched (4)",
  [5] = "Declaration Event Type: Rejected (5)",
  [6] = "Declaration Event Type: Refused (6)",
  [7] = "Declaration Event Type: Expired (7)",
  [8] = "Declaration Event Type: Eliminatedbythe System (8)",
  [9] = "Declaration Event Type: Declaration Createdby Mo (9)",
  [10] = "Declaration Event Type: Cancelled Upon Cs Drequest (10)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.labels[value] or "Declaration Event Type: Unknown("..value..")"
end

-- Dissect: Declaration Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_event_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declaration Id

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id = {}

-- Size: Declaration Id
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size = 8

-- Parse: Declaration Id
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.parse = TvbRange.le_uint64

-- Display: Declaration Id
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.display = function(value)
  return "Declaration Id: "..value
end

-- Dissect: Declaration Id
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declaration Kill Reason

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason = {}

-- Size: Declaration Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.size = 1

-- Parse: Declaration Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.parse = TvbRange.uint

-- Display: Declaration Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.labels = {
  [1] = "Declaration Kill Reason: Canceledby Entering Firm (1)",
  [2] = "Declaration Kill Reason: Refusedby Counterpart (2)",
  [3] = "Declaration Kill Reason: Canceledby Mo (3)",
  [4] = "Declaration Kill Reason: Expired (4)",
  [5] = "Declaration Kill Reason: Eliminatedbythe System (5)",
  [6] = "Declaration Kill Reason: Cancelled Upon Cs Drequest (6)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.labels[value] or "Declaration Kill Reason: Unknown("..value..")"
end

-- Dissect: Declaration Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_kill_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declaration Status

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status = {}

-- Size: Declaration Status
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.size = 1

-- Parse: Declaration Status
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.parse = TvbRange.uint

-- Display: Declaration Status
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.labels = {
  [1] = "Declaration Status: New Waitingfor Counterparty Confirmation (1)",
  [2] = "Declaration Status: Confirmedby Counterparty (2)",
  [3] = "Declaration Status: Refusedby Counterparty (3)",
  [4] = "Declaration Status: Pending Cancellation (4)",
  [5] = "Declaration Status: Cancelled (5)",
  [6] = "Declaration Status: Time Out (6)",
  [7] = "Declaration Status: Filled (7)",
  [8] = "Declaration Status: Restated (8)",
  [9] = "Declaration Status: Expirationofapendingdeclaration (9)",
  [10] = "Declaration Status: Eliminationofapendingdeclaration (10)",
  [11] = "Declaration Status: Eliminationofaprematcheddeclarationfollowinga Ce (11)",
  [12] = "Declaration Status: Eliminationofaprematcheddeclarationby Moc (12)",
  [13] = "Declaration Status: Pre Matched (13)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.labels[value] or "Declaration Status: Unknown("..value..")"
end

-- Dissect: Declaration Status
euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.declaration_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Desk Id

euronext_optiq_dropcopygateway_sbe_v6_70.desk_id = {}

-- Size: Desk Id
euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.size = 11

-- Display: Desk Id
euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Desk Id: No Value"
  end

  return "Desk Id: "..value
end

-- Dissect: Desk Id
euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Desk Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.desk_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Qty

euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty = {}

-- Size: Disclosed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.size = 8

-- Parse: Disclosed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.parse = TvbRange.le_uint64

-- Display: Disclosed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Disclosed Qty: No Value"
  end

  return "Disclosed Qty: "..value
end

-- Dissect: Disclosed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disclosed_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Displayed Qty

euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty = {}

-- Size: Displayed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.size = 8

-- Parse: Displayed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.parse = TvbRange.le_uint64

-- Display: Displayed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Displayed Qty: No Value"
  end

  return "Displayed Qty: "..value
end

-- Dissect: Displayed Qty
euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.displayed_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Emm

euronext_optiq_dropcopygateway_sbe_v6_70.emm = {}

-- Size: Emm
euronext_optiq_dropcopygateway_sbe_v6_70.emm.size = 1

-- Parse: Emm
euronext_optiq_dropcopygateway_sbe_v6_70.emm.parse = TvbRange.uint

-- Display: Emm
euronext_optiq_dropcopygateway_sbe_v6_70.emm.labels = {
  [1] = "Emm: Cashand Derivative Central Order Book (1)",
  [2] = "Emm: Nav Trading Facility (2)",
  [4] = "Emm: Derivatives Wholesales (4)",
  [5] = "Emm: Cash On Exchange Offbook (5)",
  [6] = "Emm: Euronextoffexchangetradereports (6)",
  [7] = "Emm: Derivatives On Exchange Offbook (7)",
  [8] = "Emm: Etfmtfnav Central Order Book (8)",
  [9] = "Emm: Listednottraded (9)",
  [14] = "Emm: Quote Advertisement (14)",
  [15] = "Emm: Delta Neutral Contingency Leg (15)",
  [17] = "Emm: Ers (17)",
  [99] = "Emm: Not Applicable (99)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.emm.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.emm.labels[value] or "Emm: Unknown("..value..")"
end

-- Dissect: Emm
euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.emm.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.emm.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.emm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.emm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Client

euronext_optiq_dropcopygateway_sbe_v6_70.end_client = {}

-- Size: End Client
euronext_optiq_dropcopygateway_sbe_v6_70.end_client.size = 11

-- Display: End Client
euronext_optiq_dropcopygateway_sbe_v6_70.end_client.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "End Client: No Value"
  end

  return "End Client: "..value
end

-- Dissect: End Client
euronext_optiq_dropcopygateway_sbe_v6_70.end_client.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.end_client.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.end_client.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "End Client: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.end_client, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Entering Counterparty

euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty = {}

-- Size: Entering Counterparty
euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.size = 8

-- Display: Entering Counterparty
euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Entering Counterparty: No Value"
  end

  return "Entering Counterparty: "..value
end

-- Dissect: Entering Counterparty
euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Entering Counterparty: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.entering_counterparty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code

euronext_optiq_dropcopygateway_sbe_v6_70.error_code = {}

-- Size: Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.error_code.size = 2

-- Parse: Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.error_code.parse = TvbRange.le_uint

-- Display: Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.error_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.error_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.error_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code Optional: errorCode

euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional = {}

-- Size: Error Code Optional
euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.size = 2

-- Parse: Error Code Optional
euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.parse = TvbRange.le_uint

-- Display: Error Code Optional
euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Error Code Optional: No Value"
  end

  return "Error Code Optional: "..value
end

-- Dissect: Error Code Optional
euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.error_code_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Escb Membership

euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership = {}

-- Size: Escb Membership
euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.size = 1

-- Parse: Escb Membership
euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.parse = TvbRange.uint

-- Display: Escb Membership
euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Escb Membership: No Value"
  end

  return "Escb Membership: "..value
end

-- Dissect: Escb Membership
euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.escb_membership, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Evaluated Price

euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price = {}

-- Size: Evaluated Price
euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.size = 8

-- Parse: Evaluated Price
euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.parse = TvbRange.le_int64

-- Display: Evaluated Price
euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Evaluated Price: No Value"
  end

  return "Evaluated Price: "..value
end

-- Dissect: Evaluated Price
euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.evaluated_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Client Id Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code = {}

-- Size: Event Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size = 4

-- Parse: Event Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.parse = TvbRange.le_int

-- Display: Event Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Event Client Id Short Code: No Value"
  end

  return "Event Client Id Short Code: "..value
end

-- Dissect: Event Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_client_id_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Exec W Firm Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code = {}

-- Size: Event Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size = 4

-- Parse: Event Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.parse = TvbRange.le_int

-- Display: Event Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Event Exec W Firm Short Code: No Value"
  end

  return "Event Exec W Firm Short Code: "..value
end

-- Dissect: Event Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_exec_w_firm_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Id

euronext_optiq_dropcopygateway_sbe_v6_70.event_id = {}

-- Size: Event Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size = 8

-- Parse: Event Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_id.parse = TvbRange.le_uint64

-- Display: Event Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_id.display = function(value)
  return "Event Id: "..value
end

-- Dissect: Event Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Investor Id

euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id = {}

-- Size: Event Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.size = 16

-- Display: Event Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Event Investor Id: No Value"
  end

  return "Event Investor Id: "..value
end

-- Dissect: Event Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Investor Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_investor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Short Code Type

euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type = {}

-- Size: Event Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.size = 1

-- Parse: Event Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.parse = TvbRange.uint

-- Display: Event Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.display = function(value)
  if value == 1 then
    return "Event Short Code Type: Event Ewfsc (1)"
  end
  if value == 2 then
    return "Event Short Code Type: Event Cisc (2)"
  end
  if value == 255 then
    return "Event Short Code Type: No Value"
  end

  return "Event Short Code Type: Unknown("..value..")"
end

-- Dissect: Event Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_short_code_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Time

euronext_optiq_dropcopygateway_sbe_v6_70.event_time = {}

-- Size: Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.event_time.size = 8

-- Parse: Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.event_time.parse = TvbRange.le_uint64

-- Dissect: Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.event_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.event_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.event_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.event_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Phase

euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase = {}

-- Size: Exec Phase
euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.size = 1

-- Parse: Exec Phase
euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.parse = TvbRange.uint

-- Display: Exec Phase
euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.display = function(value)
  if value == 1 then
    return "Exec Phase: Continuous Trading Phase (1)"
  end
  if value == 2 then
    return "Exec Phase: Uncrossing Phase (2)"
  end
  if value == 3 then
    return "Exec Phase: Trading At Last Phase (3)"
  end
  if value == 4 then
    return "Exec Phase: Continuous Uncrossing Phase (4)"
  end
  if value == 5 then
    return "Exec Phase: Ipo (5)"
  end
  if value == 255 then
    return "Exec Phase: No Value"
  end

  return "Exec Phase: Unknown("..value..")"
end

-- Dissect: Exec Phase
euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.exec_phase, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id

euronext_optiq_dropcopygateway_sbe_v6_70.execution_id = {}

-- Size: Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size = 4

-- Parse: Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.parse = TvbRange.le_uint

-- Display: Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id Optional: executionID

euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional = {}

-- Size: Execution Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.size = 4

-- Parse: Execution Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.parse = TvbRange.le_uint

-- Display: Execution Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Execution Id Optional: No Value"
  end

  return "Execution Id Optional: "..value
end

-- Dissect: Execution Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Phase

euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase = {}

-- Size: Execution Phase
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.size = 1

-- Parse: Execution Phase
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.parse = TvbRange.uint

-- Display: Execution Phase
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.labels = {
  [1] = "Execution Phase: Continuous Trading Phase (1)",
  [2] = "Execution Phase: Uncrossing Phase (2)",
  [3] = "Execution Phase: Trading At Last Phase (3)",
  [4] = "Execution Phase: Continuous Uncrossing Phase (4)",
  [5] = "Execution Phase: Ipo (5)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.labels[value] or "Execution Phase: Unknown("..value..")"
end

-- Dissect: Execution Phase
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_phase, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Phase Optional: executionPhase

euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional = {}

-- Size: Execution Phase Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.size = 1

-- Parse: Execution Phase Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.parse = TvbRange.uint

-- Display: Execution Phase Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.display = function(value)
  if value == 1 then
    return "Execution Phase Optional: Continuous Trading Phase (1)"
  end
  if value == 2 then
    return "Execution Phase Optional: Uncrossing Phase (2)"
  end
  if value == 3 then
    return "Execution Phase Optional: Trading At Last Phase (3)"
  end
  if value == 4 then
    return "Execution Phase Optional: Continuous Uncrossing Phase (4)"
  end
  if value == 5 then
    return "Execution Phase Optional: Ipo (5)"
  end
  if value == 255 then
    return "Execution Phase Optional: No Value"
  end

  return "Execution Phase Optional: Unknown("..value..")"
end

-- Dissect: Execution Phase Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_phase_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Delay

euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay = {}

-- Size: Expiration Delay
euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.size = 2

-- Parse: Expiration Delay
euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.parse = TvbRange.le_uint

-- Display: Expiration Delay
euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Expiration Delay: No Value"
  end

  return "Expiration Delay: "..value
end

-- Dissect: Expiration Delay
euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.expiration_delay, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final Execution Id

euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id = {}

-- Size: Final Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.size = 4

-- Parse: Final Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.parse = TvbRange.le_uint

-- Display: Final Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Final Execution Id: No Value"
  end

  return "Final Execution Id: "..value
end

-- Dissect: Final Execution Id
euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.final_execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final Symbol Index

euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index = {}

-- Size: Final Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.size = 4

-- Parse: Final Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.parse = TvbRange.le_uint

-- Display: Final Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Final Symbol Index: No Value"
  end

  return "Final Symbol Index: "..value
end

-- Dissect: Final Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.final_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id

euronext_optiq_dropcopygateway_sbe_v6_70.firm_id = {}

-- Size: Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size = 8

-- Display: Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Id: No Value"
  end

  return "Firm Id: "..value
end

-- Dissect: Firm Id
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id Publication

euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication = {}

-- Size: Firm Id Publication
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.size = 1

-- Parse: Firm Id Publication
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.parse = TvbRange.uint

-- Display: Firm Id Publication
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.display = function(value)
  return "Firm Id Publication: "..value
end

-- Dissect: Firm Id Publication
euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.firm_id_publication, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frame: Total bytes of packet including this header

euronext_optiq_dropcopygateway_sbe_v6_70.frame = {}

-- Size: Frame
euronext_optiq_dropcopygateway_sbe_v6_70.frame.size = 2

-- Parse: Frame
euronext_optiq_dropcopygateway_sbe_v6_70.frame.parse = TvbRange.le_uint

-- Display: Frame
euronext_optiq_dropcopygateway_sbe_v6_70.frame.display = function(value)
  return "Frame: "..value
end

-- Dissect: Frame
euronext_optiq_dropcopygateway_sbe_v6_70.frame.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.frame.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.frame.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.frame.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frame, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Free Text

euronext_optiq_dropcopygateway_sbe_v6_70.free_text = {}

-- Size: Free Text
euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size = 18

-- Display: Free Text
euronext_optiq_dropcopygateway_sbe_v6_70.free_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text: No Value"
  end

  return "Free Text: "..value
end

-- Dissect: Free Text
euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.free_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Guarantee Flag

euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag = {}

-- Size: Guarantee Flag
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.size = 1

-- Parse: Guarantee Flag
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.parse = TvbRange.uint

-- Display: Guarantee Flag
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.labels = {
  [1] = "Guarantee Flag: Clearedbutnot Guaranteed (1)",
  [2] = "Guarantee Flag: Clearedand Guaranteed (2)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.labels[value] or "Guarantee Flag: Unknown("..value..")"
end

-- Dissect: Guarantee Flag
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.guarantee_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Guarantee Flag Optional: guaranteeFlag

euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional = {}

-- Size: Guarantee Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.size = 1

-- Parse: Guarantee Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.parse = TvbRange.uint

-- Display: Guarantee Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.display = function(value)
  if value == 1 then
    return "Guarantee Flag Optional: Clearedbutnot Guaranteed (1)"
  end
  if value == 2 then
    return "Guarantee Flag Optional: Clearedand Guaranteed (2)"
  end
  if value == 255 then
    return "Guarantee Flag Optional: No Value"
  end

  return "Guarantee Flag Optional: Unknown("..value..")"
end

-- Dissect: Guarantee Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.guarantee_flag_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Qty

euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty = {}

-- Size: Imbalance Qty
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.size = 8

-- Parse: Imbalance Qty
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.parse = TvbRange.le_uint64

-- Display: Imbalance Qty
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Imbalance Qty: No Value"
  end

  return "Imbalance Qty: "..value
end

-- Dissect: Imbalance Qty
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Qty Side

euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side = {}

-- Size: Imbalance Qty Side
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.size = 1

-- Parse: Imbalance Qty Side
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.parse = TvbRange.uint

-- Display: Imbalance Qty Side
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.display = function(value)
  if value == 0 then
    return "Imbalance Qty Side: Noimbalance (0)"
  end
  if value == 1 then
    return "Imbalance Qty Side: Buy (1)"
  end
  if value == 2 then
    return "Imbalance Qty Side: Sell (2)"
  end
  if value == 255 then
    return "Imbalance Qty Side: No Value"
  end

  return "Imbalance Qty Side: Unknown("..value..")"
end

-- Dissect: Imbalance Qty Side
euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.imbalance_qty_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Auction Price

euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price = {}

-- Size: Indicative Auction Price
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.size = 8

-- Parse: Indicative Auction Price
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.parse = TvbRange.le_int64

-- Display: Indicative Auction Price
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Indicative Auction Price: No Value"
  end

  return "Indicative Auction Price: "..value
end

-- Dissect: Indicative Auction Price
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.indicative_auction_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Auction Volume

euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume = {}

-- Size: Indicative Auction Volume
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.size = 8

-- Parse: Indicative Auction Volume
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.parse = TvbRange.le_uint64

-- Display: Indicative Auction Volume
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Indicative Auction Volume: No Value"
  end

  return "Indicative Auction Volume: "..value
end

-- Dissect: Indicative Auction Volume
euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.indicative_auction_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Order Entry Qualifier

euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier = {}

-- Size: Instrument Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.size = 1

-- Parse: Instrument Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.parse = TvbRange.uint

-- Display: Instrument Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.display = function(value)
  if value == 0 then
    return "Instrument Order Entry Qualifier: Order Entry Cancel Modify Disabled (0)"
  end
  if value == 1 then
    return "Instrument Order Entry Qualifier: Order Entry Cancel Modify Enabled (1)"
  end
  if value == 2 then
    return "Instrument Order Entry Qualifier: Canceland Modify Only (2)"
  end
  if value == 3 then
    return "Instrument Order Entry Qualifier: Cancel Only (3)"
  end
  if value == 255 then
    return "Instrument Order Entry Qualifier: No Value"
  end

  return "Instrument Order Entry Qualifier: Unknown("..value..")"
end

-- Dissect: Instrument Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.instrument_order_entry_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument State

euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state = {}

-- Size: Instrument State
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.size = 1

-- Parse: Instrument State
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.parse = TvbRange.uint

-- Display: Instrument State
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.labels = {
  [1] = "Instrument State: Scheduled (1)",
  [2] = "Instrument State: Suspendeddueto Underlying (2)",
  [3] = "Instrument State: Suspended Kobi (3)",
  [4] = "Instrument State: Suspended Kobe (4)",
  [5] = "Instrument State: Suspended New Listing (5)",
  [6] = "Instrument State: Suspendedby Mo (6)",
  [7] = "Instrument State: Suspended Technical (7)",
  [8] = "Instrument State: Reserved Dynamic Collars (8)",
  [9] = "Instrument State: Reserved Static Collars (9)",
  [10] = "Instrument State: Reserved Waiting For Lp (10)",
  [11] = "Instrument State: Reserved Lp Limit (11)",
  [12] = "Instrument State: Instrument Deletion (12)",
  [13] = "Instrument State: Suspended Waitingfor Bbo (13)",
  [14] = "Instrument State: Suspended Waitingfor Tradable State (14)",
  [15] = "Instrument State: Random Uncrossing Period (15)",
  [16] = "Instrument State: Expired (16)",
  [17] = "Instrument State: Uncrossing (17)",
  [18] = "Instrument State: Reserveddueto Leg (18)",
  [19] = "Instrument State: Suspendeddueto Leg (19)",
  [20] = "Instrument State: Reserved Waitingfor Valid Assigned Broker Price (20)",
  [21] = "Instrument State: Reserved Future Limit Interruption Protection (21)",
  [22] = "Instrument State: Suspended Waiting For Market Operations (22)",
  [23] = "Instrument State: Trading Ended (23)",
  [24] = "Instrument State: Reserved Waitingfor Assigned Broker (24)",
  [25] = "Instrument State: Reserved Waiting Numberof Securitiesis Fulfilled (25)",
  [26] = "Instrument State: Suspendeddueto Failover (26)",
  [27] = "Instrument State: Closeddueto Restricted Session (27)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.labels[value] or "Instrument State: Unknown("..value..")"
end

-- Dissect: Instrument State
euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.instrument_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investor Id

euronext_optiq_dropcopygateway_sbe_v6_70.investor_id = {}

-- Size: Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size = 16

-- Display: Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Investor Id: No Value"
  end

  return "Investor Id: "..value
end

-- Dissect: Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Investor Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.investor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kill Reason

euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason = {}

-- Size: Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.size = 2

-- Parse: Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.parse = TvbRange.le_uint

-- Display: Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.display = function(value)
  if value == 1 then
    return "Kill Reason: Order Cancelledby Client (1)"
  end
  if value == 2 then
    return "Kill Reason: Order Expired (2)"
  end
  if value == 3 then
    return "Kill Reason: Order Cancelledby Market Operations (3)"
  end
  if value == 4 then
    return "Kill Reason: Order Eliminateddueto Corporate Event (4)"
  end
  if value == 5 then
    return "Kill Reason: Doneforday (5)"
  end
  if value == 6 then
    return "Kill Reason: Cancelled Mt Linanempty Order Book (6)"
  end
  if value == 7 then
    return "Kill Reason: Cancelledby Stp (7)"
  end
  if value == 8 then
    return "Kill Reason: Remainingquantitykilled Ioc (8)"
  end
  if value == 9 then
    return "Kill Reason: Beginningof Pako Period (9)"
  end
  if value == 11 then
    return "Kill Reason: Order Cancelleddueto Cancel On Disconnect Mechanism (11)"
  end
  if value == 12 then
    return "Kill Reason: Rf Qexpired (12)"
  end
  if value == 13 then
    return "Kill Reason: Rf Qpartiallyorfullymatchedwithothercounterparts (13)"
  end
  if value == 14 then
    return "Kill Reason: Rf Qcancelledbytheissuer (14)"
  end
  if value == 15 then
    return "Kill Reason: Rfq Notmatchedduetoissuerordersfeatures (15)"
  end
  if value == 16 then
    return "Kill Reason: Quotecancelleddueto Knock Out (16)"
  end
  if value == 17 then
    return "Kill Reason: Ordercancelledduetoa Killcommand (17)"
  end
  if value == 18 then
    return "Kill Reason: Ordercancelleddueto Static Collars (18)"
  end
  if value == 19 then
    return "Kill Reason: Lp Ordercancelleddueto Rf Qexpiration (19)"
  end
  if value == 20 then
    return "Kill Reason: Lp Ordercancelleddueto Rf Qcancellation (20)"
  end
  if value == 21 then
    return "Kill Reason: Rfq Remainingquantitykilled (21)"
  end
  if value == 22 then
    return "Kill Reason: Lp Ordercancelleddueto Rf Qconfirmation (22)"
  end
  if value == 23 then
    return "Kill Reason: Ordercancelleddueto Market Maker Protection (23)"
  end
  if value == 24 then
    return "Kill Reason: Ordercancelledbyclearingriskmanager (24)"
  end
  if value == 25 then
    return "Kill Reason: Ordercancelledbymemberriskmanager (25)"
  end
  if value == 26 then
    return "Kill Reason: Ordercancelleddueto Trade Price Validation (26)"
  end
  if value == 30 then
    return "Kill Reason: Conditional Ordercancelleddueto Potential Matching (30)"
  end
  if value == 31 then
    return "Kill Reason: Order Cancelledduetobreachof Ownership Limit (31)"
  end
  if value == 32 then
    return "Kill Reason: Order Cancelledduetobreachof Credit Limit (32)"
  end
  if value == 33 then
    return "Kill Reason: Order Cancelledupon Cs Drequest (33)"
  end
  if value == 34 then
    return "Kill Reason: Order Cancelledduetobreachof Short Selling Limit (34)"
  end
  if value == 35 then
    return "Kill Reason: Order Cancelleddueto Instrumentnotbeing Eligiblefor Margin (35)"
  end
  if value == 36 then
    return "Kill Reason: Order Cancelledduetoapotentialtradeoutside Fs Plimits (36)"
  end
  if value == 37 then
    return "Kill Reason: Remaining Rfc Quantity Cancelled (37)"
  end
  if value == 38 then
    return "Kill Reason: Order Cancelledduetoanincorrect Reactor Response (38)"
  end
  if value == 39 then
    return "Kill Reason: Order Cancelleddueto Instrumentnot Eligiblefor Short Selling (39)"
  end
  if value == 40 then
    return "Kill Reason: Order Cancelledduetobreachof Short Sell Price Check (40)"
  end
  if value == 41 then
    return "Kill Reason: Ordercancelleddueto Order Price Control Collarbreach (41)"
  end
  if value == 42 then
    return "Kill Reason: Ordercancelleddueto Execution Prevention Across All Firms (42)"
  end
  if value == 43 then
    return "Kill Reason: Cancelleddueto Breachof Me Psetbyaclearingriskmanager (43)"
  end
  if value == 44 then
    return "Kill Reason: Cancelleddueto Breachof Me Psetbyamemberriskmanager (44)"
  end
  if value == 45 then
    return "Kill Reason: Auto Rf Qfullymatchedwithothercounterparts (45)"
  end
  if value == 46 then
    return "Kill Reason: Order Cancelledduetoincompatibilitywith Uncrossing Price (46)"
  end
  if value == 47 then
    return "Kill Reason: Order Cancelleddueto Remaining Non Allocated Quantity (47)"
  end
  if value == 48 then
    return "Kill Reason: Order Cancelledby Market Operationsdueto Csd Unavailability (48)"
  end
  if value == 65535 then
    return "Kill Reason: No Value"
  end

  return "Kill Reason: Unknown("..value..")"
end

-- Dissect: Kill Reason
euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.kill_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares

euronext_optiq_dropcopygateway_sbe_v6_70.last_shares = {}

-- Size: Last Shares
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.size = 8

-- Parse: Last Shares
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.parse = TvbRange.le_uint64

-- Display: Last Shares
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares Optional: lastShares

euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional = {}

-- Size: Last Shares Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.size = 8

-- Parse: Last Shares Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.parse = TvbRange.le_uint64

-- Display: Last Shares Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Last Shares Optional: No Value"
  end

  return "Last Shares Optional: "..value
end

-- Dissect: Last Shares Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_shares_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Px

euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px = {}

-- Size: Last Traded Px
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.size = 8

-- Parse: Last Traded Px
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.parse = TvbRange.le_int64

-- Display: Last Traded Px
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.display = function(value)
  return "Last Traded Px: "..value
end

-- Dissect: Last Traded Px
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_traded_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Px Optional: lastTradedPx

euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional = {}

-- Size: Last Traded Px Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.size = 8

-- Parse: Last Traded Px Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.parse = TvbRange.le_int64

-- Display: Last Traded Px Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Traded Px Optional: No Value"
  end

  return "Last Traded Px Optional: "..value
end

-- Dissect: Last Traded Px Optional
euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.last_traded_px_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty

euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty = {}

-- Size: Leaves Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.size = 8

-- Parse: Leaves Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.parse = TvbRange.le_uint64

-- Display: Leaves Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Instrument Id

euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id = {}

-- Size: Leg Instrument Id
euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.parse = TvbRange.le_uint

-- Display: Leg Instrument Id
euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Leg Instrument Id: No Value"
  end

  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Px

euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px = {}

-- Size: Leg Last Px
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.size = 8

-- Parse: Leg Last Px
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.parse = TvbRange.le_int64

-- Display: Leg Last Px
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leg Last Px: No Value"
  end

  return "Leg Last Px: "..value
end

-- Dissect: Leg Last Px
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Qty

euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty = {}

-- Size: Leg Last Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.size = 8

-- Parse: Leg Last Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.parse = TvbRange.le_uint64

-- Display: Leg Last Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Leg Last Qty: No Value"
  end

  return "Leg Last Qty: "..value
end

-- Dissect: Leg Last Qty
euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side

euronext_optiq_dropcopygateway_sbe_v6_70.leg_side = {}

-- Size: Leg Side
euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.size = 1

-- Parse: Leg Side
euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.parse = TvbRange.uint

-- Display: Leg Side
euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.display = function(value)
  if value == 1 then
    return "Leg Side: Buy (1)"
  end
  if value == 2 then
    return "Leg Side: Sell (2)"
  end
  if value == 255 then
    return "Leg Side: No Value"
  end

  return "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Matching Price

euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price = {}

-- Size: Limit Matching Price
euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.size = 8

-- Parse: Limit Matching Price
euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.parse = TvbRange.le_int64

-- Display: Limit Matching Price
euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Limit Matching Price: No Value"
  end

  return "Limit Matching Price: "..value
end

-- Dissect: Limit Matching Price
euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.limit_matching_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lis Transaction Id

euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id = {}

-- Size: Lis Transaction Id
euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.size = 4

-- Parse: Lis Transaction Id
euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.parse = TvbRange.le_uint

-- Display: Lis Transaction Id
euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Lis Transaction Id: No Value"
  end

  return "Lis Transaction Id: "..value
end

-- Dissect: Lis Transaction Id
euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lis_transaction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logical Access Id

euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id = {}

-- Size: Logical Access Id
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.size = 4

-- Parse: Logical Access Id
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.parse = TvbRange.le_uint

-- Display: Logical Access Id
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.display = function(value)
  return "Logical Access Id: "..value
end

-- Dissect: Logical Access Id
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.logical_access_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logical Access Id Optional: logicalAccessID

euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional = {}

-- Size: Logical Access Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.size = 4

-- Parse: Logical Access Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.parse = TvbRange.le_uint

-- Display: Logical Access Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Logical Access Id Optional: No Value"
  end

  return "Logical Access Id Optional: "..value
end

-- Dissect: Logical Access Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.logical_access_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Long Client Id

euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id = {}

-- Size: Long Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.size = 16

-- Display: Long Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Client Id: No Value"
  end

  return "Long Client Id: "..value
end

-- Dissect: Long Client Id
euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Long Client Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Role

euronext_optiq_dropcopygateway_sbe_v6_70.lp_role = {}

-- Size: Lp Role
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.size = 1

-- Parse: Lp Role
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.parse = TvbRange.uint

-- Display: Lp Role
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.labels = {
  [1] = "Lp Role: Liquidity Provideror Market Maker (1)",
  [3] = "Lp Role: Retail Liquidity Provider (3)",
  [12] = "Lp Role: Rfq Liquidity Provider (12)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.labels[value] or "Lp Role: Unknown("..value..")"
end

-- Dissect: Lp Role
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lp_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Role Optional: lPRole

euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional = {}

-- Size: Lp Role Optional
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.size = 1

-- Parse: Lp Role Optional
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.parse = TvbRange.uint

-- Display: Lp Role Optional
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.display = function(value)
  if value == 1 then
    return "Lp Role Optional: Liquidity Provideror Market Maker (1)"
  end
  if value == 3 then
    return "Lp Role Optional: Retail Liquidity Provider (3)"
  end
  if value == 12 then
    return "Lp Role Optional: Rfq Liquidity Provider (12)"
  end
  if value == 255 then
    return "Lp Role Optional: No Value"
  end

  return "Lp Role Optional: Unknown("..value..")"
end

-- Dissect: Lp Role Optional
euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.lp_role_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Margin Trading Flag

euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag = {}

-- Size: Margin Trading Flag
euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.size = 1

-- Parse: Margin Trading Flag
euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.parse = TvbRange.uint

-- Display: Margin Trading Flag
euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.display = function(value)
  if value == 0 then
    return "Margin Trading Flag: False (0)"
  end
  if value == 1 then
    return "Margin Trading Flag: True (1)"
  end
  if value == 255 then
    return "Margin Trading Flag: No Value"
  end

  return "Margin Trading Flag: Unknown("..value..")"
end

-- Dissect: Margin Trading Flag
euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.margin_trading_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Phase Flag

euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag = {}

-- Size: Market Phase Flag
euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.size = 1

-- Parse: Market Phase Flag
euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.parse = TvbRange.uint

-- Display: Market Phase Flag
euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.display = function(value)
  if value == 1 then
    return "Market Phase Flag: Continuoustradingonlydefault (1)"
  end
  if value == 2 then
    return "Market Phase Flag: Trading At Last Ta Ltradingonly (2)"
  end
  if value == 3 then
    return "Market Phase Flag: Both (3)"
  end
  if value == 255 then
    return "Market Phase Flag: No Value"
  end

  return "Market Phase Flag: Unknown("..value..")"
end

-- Dissect: Market Phase Flag
euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.market_phase_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Price Notation

euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation = {}

-- Size: Message Price Notation
euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.size = 1

-- Parse: Message Price Notation
euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.parse = TvbRange.uint

-- Display: Message Price Notation
euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.display = function(value)
  if value == 1 then
    return "Message Price Notation: Price (1)"
  end
  if value == 2 then
    return "Message Price Notation: Spreadinbasispoints (2)"
  end
  if value == 3 then
    return "Message Price Notation: Spread (3)"
  end
  if value == 255 then
    return "Message Price Notation: No Value"
  end

  return "Message Price Notation: Unknown("..value..")"
end

-- Dissect: Message Price Notation
euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_price_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Sending Time

euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time = {}

-- Size: Message Sending Time
euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size = 8

-- Parse: Message Sending Time
euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.parse = TvbRange.le_uint64

-- Dissect: Message Sending Time
euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_sending_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Order Qty

euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty = {}

-- Size: Min Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.size = 8

-- Parse: Min Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.parse = TvbRange.le_uint64

-- Display: Min Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Min Order Qty: No Value"
  end

  return "Min Order Qty: "..value
end

-- Dissect: Min Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.min_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Number Of L Ps

euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps = {}

-- Size: Minimum Number Of L Ps
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.size = 1

-- Parse: Minimum Number Of L Ps
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.parse = TvbRange.uint

-- Display: Minimum Number Of L Ps
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Minimum Number Of L Ps: No Value"
  end

  return "Minimum Number Of L Ps: "..value
end

-- Dissect: Minimum Number Of L Ps
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_number_of_l_ps, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Order Quantity

euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity = {}

-- Size: Minimum Order Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.size = 8

-- Parse: Minimum Order Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.parse = TvbRange.le_uint64

-- Display: Minimum Order Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Minimum Order Quantity: No Value"
  end

  return "Minimum Order Quantity: "..value
end

-- Dissect: Minimum Order Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_order_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Seq Num

euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num = {}

-- Size: Msg Seq Num
euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size = 4

-- Parse: Msg Seq Num
euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num In Group

euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group = {}

-- Size: Num In Group
euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.size = 1

-- Parse: Num In Group
euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.num_in_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oe Partition Id

euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id = {}

-- Size: Oe Partition Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.size = 2

-- Parse: Oe Partition Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.parse = TvbRange.le_uint

-- Display: Oe Partition Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.display = function(value)
  return "Oe Partition Id: "..value
end

-- Dissect: Oe Partition Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_partition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oe Partition Id Optional: oEPartitionID

euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional = {}

-- Size: Oe Partition Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.size = 2

-- Parse: Oe Partition Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.parse = TvbRange.le_uint

-- Display: Oe Partition Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Oe Partition Id Optional: No Value"
  end

  return "Oe Partition Id Optional: "..value
end

-- Dissect: Oe Partition Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_partition_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oe Session Id

euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id = {}

-- Size: Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size = 8

-- Parse: Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.parse = TvbRange.le_uint64

-- Display: Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.display = function(value)
  return "Oe Session Id: "..value
end

-- Dissect: Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oe Session Id Optional: oESessionID

euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional = {}

-- Size: Oe Session Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.size = 8

-- Parse: Oe Session Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.parse = TvbRange.le_uint64

-- Display: Oe Session Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Oe Session Id Optional: No Value"
  end

  return "Oe Session Id Optional: "..value
end

-- Dissect: Oe Session Id Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oe_session_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oegin From Member

euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member = {}

-- Size: Oegin From Member
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size = 8

-- Parse: Oegin From Member
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.parse = TvbRange.le_uint64

-- Dissect: Oegin From Member
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oegin From Member Optional: oEGINFromMember

euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional = {}

-- Size: Oegin From Member Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.size = 8

-- Parse: Oegin From Member Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.parse = TvbRange.le_uint64

-- Dissect: Oegin From Member Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_optional
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegin_from_member_optional_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Oegin From Member Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oegout Time To Me

euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me = {}

-- Size: Oegout Time To Me
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size = 8

-- Parse: Oegout Time To Me
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.parse = TvbRange.le_uint64

-- Dissect: Oegout Time To Me
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oegout Time To Me Optional: oEGOUTTimeToME

euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional = {}

-- Size: Oegout Time To Me Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.size = 8

-- Parse: Oegout Time To Me Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.parse = TvbRange.le_uint64

-- Dissect: Oegout Time To Me Optional
euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_optional
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.oegout_time_to_me_optional_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Oegout Time To Me Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Error Code

euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code = {}

-- Size: Offer Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.size = 2

-- Parse: Offer Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.parse = TvbRange.le_uint

-- Display: Offer Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Offer Error Code: No Value"
  end

  return "Offer Error Code: "..value
end

-- Dissect: Offer Error Code
euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Leaves Quantity

euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity = {}

-- Size: Offer Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.size = 8

-- Parse: Offer Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.parse = TvbRange.le_uint64

-- Display: Offer Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Leaves Quantity: No Value"
  end

  return "Offer Leaves Quantity: "..value
end

-- Dissect: Offer Leaves Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_leaves_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Oe Session Id

euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id = {}

-- Size: Offer Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.size = 8

-- Parse: Offer Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.parse = TvbRange.le_uint64

-- Display: Offer Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Oe Session Id: No Value"
  end

  return "Offer Oe Session Id: "..value
end

-- Dissect: Offer Oe Session Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_oe_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Order Id

euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id = {}

-- Size: Offer Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.size = 8

-- Parse: Offer Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.parse = TvbRange.le_uint64

-- Display: Offer Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Order Id: No Value"
  end

  return "Offer Order Id: "..value
end

-- Dissect: Offer Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Previous Px

euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px = {}

-- Size: Offer Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.size = 8

-- Parse: Offer Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.parse = TvbRange.le_int64

-- Display: Offer Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Offer Previous Px: No Value"
  end

  return "Offer Previous Px: "..value
end

-- Dissect: Offer Previous Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_previous_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Previous Size

euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size = {}

-- Size: Offer Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.size = 8

-- Parse: Offer Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.parse = TvbRange.le_uint64

-- Display: Offer Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Previous Size: No Value"
  end

  return "Offer Previous Size: "..value
end

-- Dissect: Offer Previous Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_previous_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Px

euronext_optiq_dropcopygateway_sbe_v6_70.offer_px = {}

-- Size: Offer Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.size = 8

-- Parse: Offer Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.parse = TvbRange.le_int64

-- Display: Offer Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Offer Px: No Value"
  end

  return "Offer Px: "..value
end

-- Dissect: Offer Px
euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Quote Priority

euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority = {}

-- Size: Offer Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.size = 8

-- Parse: Offer Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.parse = TvbRange.le_uint64

-- Display: Offer Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Quote Priority: No Value"
  end

  return "Offer Quote Priority: "..value
end

-- Dissect: Offer Quote Priority
euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_quote_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size

euronext_optiq_dropcopygateway_sbe_v6_70.offer_size = {}

-- Size: Offer Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.size = 8

-- Parse: Offer Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.parse = TvbRange.le_uint64

-- Display: Offer Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Offer Size: No Value"
  end

  return "Offer Size: "..value
end

-- Dissect: Offer Size
euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.offer_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Operation Type

euronext_optiq_dropcopygateway_sbe_v6_70.operation_type = {}

-- Size: Operation Type
euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size = 1

-- Parse: Operation Type
euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.parse = TvbRange.uint

-- Display: Operation Type
euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.labels = {
  [1] = "Operation Type: Declarationofatradeoutsidethebook (1)",
  [4] = "Operation Type: Fundorderquantity (4)",
  [5] = "Operation Type: Declarationofa Vwa Ptransaction (5)",
  [6] = "Operation Type: Fundordercashamount (6)",
  [7] = "Operation Type: Declarationofatradeona Secondarylistingplace (7)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.labels[value] or "Operation Type: Unknown("..value..")"
end

-- Dissect: Operation Type
euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.operation_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Entry Qualifier

euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier = {}

-- Size: Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.size = 1

-- Parse: Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.parse = TvbRange.uint

-- Display: Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.display = function(value)
  if value == 0 then
    return "Order Entry Qualifier: Order Entry Cancel Modify Disabled (0)"
  end
  if value == 1 then
    return "Order Entry Qualifier: Order Entry Cancel Modify Enabled (1)"
  end
  if value == 2 then
    return "Order Entry Qualifier: Canceland Modify Only (2)"
  end
  if value == 3 then
    return "Order Entry Qualifier: Cancel Only (3)"
  end
  if value == 255 then
    return "Order Entry Qualifier: No Value"
  end

  return "Order Entry Qualifier: Unknown("..value..")"
end

-- Dissect: Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_entry_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Event Type

euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type = {}

-- Size: Order Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.size = 1

-- Parse: Order Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.parse = TvbRange.uint

-- Display: Order Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.labels = {
  [1] = "Order Event Type: New (1)",
  [2] = "Order Event Type: Modify (2)",
  [3] = "Order Event Type: Fill (3)",
  [4] = "Order Event Type: Cancel (4)",
  [5] = "Order Event Type: Reject (5)",
  [6] = "Order Event Type: Trigger (6)",
  [7] = "Order Event Type: Refill (7)",
  [8] = "Order Event Type: Mtl (8)",
  [9] = "Order Event Type: Vfa Vfc (9)",
  [10] = "Order Event Type: Collar Breach (10)",
  [11] = "Order Event Type: Gtcgtd Reload (11)",
  [12] = "Order Event Type: Open Order Request (12)",
  [13] = "Order Event Type: Expired Reload (13)",
  [14] = "Order Event Type: Killedby Corporate Event Reload (14)",
  [15] = "Order Event Type: Ownership Request (15)",
  [18] = "Order Event Type: Implicit (18)",
  [19] = "Order Event Type: Routed (19)",
  [20] = "Order Event Type: Routed New (20)",
  [21] = "Order Event Type: Routed Fill (21)",
  [22] = "Order Event Type: Routed Cancel (22)",
  [23] = "Order Event Type: Move Darkto Cob (23)",
  [24] = "Order Event Type: Parked (24)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.labels[value] or "Order Event Type: Unknown("..value..")"
end

-- Dissect: Order Event Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_event_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Expiration Date

euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date = {}

-- Size: Order Expiration Date
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.size = 2

-- Parse: Order Expiration Date
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.parse = TvbRange.le_uint

-- Display: Order Expiration Date
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Order Expiration Date: No Value"
  end

  return "Order Expiration Date: "..value
end

-- Dissect: Order Expiration Date
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Expiration Time

euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time = {}

-- Size: Order Expiration Time
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.size = 4

-- Parse: Order Expiration Time
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.parse = TvbRange.le_uint

-- Display: Order Expiration Time
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Order Expiration Time: No Value"
  end

  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Order Expiration Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Order Expiration Time
euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_expiration_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id

euronext_optiq_dropcopygateway_sbe_v6_70.order_id = {}

-- Size: Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size = 8

-- Parse: Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Priority

euronext_optiq_dropcopygateway_sbe_v6_70.order_priority = {}

-- Size: Order Priority
euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.size = 8

-- Parse: Order Priority
euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.parse = TvbRange.le_uint64

-- Display: Order Priority
euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Priority: No Value"
  end

  return "Order Priority: "..value
end

-- Dissect: Order Priority
euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Px

euronext_optiq_dropcopygateway_sbe_v6_70.order_px = {}

-- Size: Order Px
euronext_optiq_dropcopygateway_sbe_v6_70.order_px.size = 8

-- Parse: Order Px
euronext_optiq_dropcopygateway_sbe_v6_70.order_px.parse = TvbRange.le_int64

-- Display: Order Px
euronext_optiq_dropcopygateway_sbe_v6_70.order_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Px: No Value"
  end

  return "Order Px: "..value
end

-- Dissect: Order Px
euronext_optiq_dropcopygateway_sbe_v6_70.order_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty

euronext_optiq_dropcopygateway_sbe_v6_70.order_qty = {}

-- Size: Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.size = 8

-- Parse: Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.parse = TvbRange.le_uint64

-- Display: Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Side

euronext_optiq_dropcopygateway_sbe_v6_70.order_side = {}

-- Size: Order Side
euronext_optiq_dropcopygateway_sbe_v6_70.order_side.size = 1

-- Parse: Order Side
euronext_optiq_dropcopygateway_sbe_v6_70.order_side.parse = TvbRange.uint

-- Display: Order Side
euronext_optiq_dropcopygateway_sbe_v6_70.order_side.labels = {
  [1] = "Order Side: Buy (1)",
  [2] = "Order Side: Sell (2)",
  [3] = "Order Side: Cross (3)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.order_side.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.order_side.labels[value] or "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
euronext_optiq_dropcopygateway_sbe_v6_70.order_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Side Optional: orderSide

euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional = {}

-- Size: Order Side Optional
euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.size = 1

-- Parse: Order Side Optional
euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.parse = TvbRange.uint

-- Display: Order Side Optional
euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.display = function(value)
  if value == 1 then
    return "Order Side Optional: Buy (1)"
  end
  if value == 2 then
    return "Order Side Optional: Sell (2)"
  end
  if value == 3 then
    return "Order Side Optional: Cross (3)"
  end
  if value == 255 then
    return "Order Side Optional: No Value"
  end

  return "Order Side Optional: Unknown("..value..")"
end

-- Dissect: Order Side Optional
euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_side_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Sweep Reason

euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason = {}

-- Size: Order Sweep Reason
euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.size = 1

-- Parse: Order Sweep Reason
euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.parse = TvbRange.uint

-- Display: Order Sweep Reason
euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.display = function(value)
  if value == 1 then
    return "Order Sweep Reason: Dvc Breached (1)"
  end
  if value == 2 then
    return "Order Sweep Reason: Instrumentnoteligiblefor Dark (2)"
  end
  if value == 3 then
    return "Order Sweep Reason: Nofullexecutionon Dob (3)"
  end
  if value == 255 then
    return "Order Sweep Reason: No Value"
  end

  return "Order Sweep Reason: Unknown("..value..")"
end

-- Dissect: Order Sweep Reason
euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_sweep_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Tolerable Price

euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price = {}

-- Size: Order Tolerable Price
euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.size = 8

-- Parse: Order Tolerable Price
euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.parse = TvbRange.le_int64

-- Display: Order Tolerable Price
euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Tolerable Price: No Value"
  end

  return "Order Tolerable Price: "..value
end

-- Dissect: Order Tolerable Price
euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_tolerable_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type

euronext_optiq_dropcopygateway_sbe_v6_70.order_type = {}

-- Size: Order Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_type.size = 1

-- Parse: Order Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_type.parse = TvbRange.uint

-- Display: Order Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_type.labels = {
  [1] = "Order Type: Market (1)",
  [2] = "Order Type: Limit (2)",
  [3] = "Order Type: Stopmarketor Stopmarketonquote (3)",
  [4] = "Order Type: Stoplimitor Stoplimitonquote (4)",
  [5] = "Order Type: Primary Peg (5)",
  [6] = "Order Type: Markettolimit (6)",
  [7] = "Order Type: Market Peg (7)",
  [8] = "Order Type: Mid Point Peg (8)",
  [9] = "Order Type: Average Price (9)",
  [10] = "Order Type: Iceberg (10)",
  [12] = "Order Type: Implied (12)",
  [13] = "Order Type: Posttrade Implied (13)",
  [14] = "Order Type: Auction Volume Discovery (14)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.order_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
euronext_optiq_dropcopygateway_sbe_v6_70.order_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Client Order Id

euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id = {}

-- Size: Orig Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.size = 8

-- Parse: Orig Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.parse = TvbRange.le_int64

-- Display: Orig Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.display = function(value)
  return "Orig Client Order Id: "..value
end

-- Dissect: Orig Client Order Id
euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.orig_client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Client Id Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code = {}

-- Size: Original Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size = 4

-- Parse: Original Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.parse = TvbRange.le_int

-- Display: Original Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Original Client Id Short Code: No Value"
  end

  return "Original Client Id Short Code: "..value
end

-- Dissect: Original Client Id Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_client_id_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Exec W Firm Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code = {}

-- Size: Original Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size = 4

-- Parse: Original Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.parse = TvbRange.le_int

-- Display: Original Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Original Exec W Firm Short Code: No Value"
  end

  return "Original Exec W Firm Short Code: "..value
end

-- Dissect: Original Exec W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_exec_w_firm_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Invest Decis W Firm Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code = {}

-- Size: Original Invest Decis W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size = 4

-- Parse: Original Invest Decis W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.parse = TvbRange.le_int

-- Display: Original Invest Decis W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Original Invest Decis W Firm Short Code: No Value"
  end

  return "Original Invest Decis W Firm Short Code: "..value
end

-- Dissect: Original Invest Decis W Firm Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_invest_decis_w_firm_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Investor Id

euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id = {}

-- Size: Original Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.size = 16

-- Display: Original Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Original Investor Id: No Value"
  end

  return "Original Investor Id: "..value
end

-- Dissect: Original Investor Id
euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Original Investor Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_investor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Non Exec Broker Short Code

euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code = {}

-- Size: Original Non Exec Broker Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size = 4

-- Parse: Original Non Exec Broker Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.parse = TvbRange.le_int

-- Display: Original Non Exec Broker Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Original Non Exec Broker Short Code: No Value"
  end

  return "Original Non Exec Broker Short Code: "..value
end

-- Dissect: Original Non Exec Broker Short Code
euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_non_exec_broker_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Short Code Type

euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type = {}

-- Size: Original Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.size = 1

-- Parse: Original Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.parse = TvbRange.uint

-- Display: Original Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.display = function(value)
  if value == 1 then
    return "Original Short Code Type: Original Ewfsc (1)"
  end
  if value == 2 then
    return "Original Short Code Type: Original Cisc (2)"
  end
  if value == 3 then
    return "Original Short Code Type: Original Invsc (3)"
  end
  if value == 4 then
    return "Original Short Code Type: Original Nbsc (4)"
  end
  if value == 255 then
    return "Original Short Code Type: No Value"
  end

  return "Original Short Code Type: Unknown("..value..")"
end

-- Dissect: Original Short Code Type
euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.original_short_code_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Parent Exec Id

euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id = {}

-- Size: Parent Exec Id
euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.size = 4

-- Parse: Parent Exec Id
euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.parse = TvbRange.le_uint

-- Display: Parent Exec Id
euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Parent Exec Id: No Value"
  end

  return "Parent Exec Id: "..value
end

-- Dissect: Parent Exec Id
euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Parent Symbol Index

euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index = {}

-- Size: Parent Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.size = 4

-- Parse: Parent Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.parse = TvbRange.le_uint

-- Display: Parent Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Parent Symbol Index: No Value"
  end

  return "Parent Symbol Index: "..value
end

-- Dissect: Parent Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Parent Trade Unique Identifier

euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier = {}

-- Size: Parent Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.size = 16

-- Display: Parent Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Parent Trade Unique Identifier: No Value"
  end

  return "Parent Trade Unique Identifier: "..value
end

-- Dissect: Parent Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Parent Trade Unique Identifier: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.parent_trade_unique_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Offset

euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset = {}

-- Size: Peg Offset
euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.size = 1

-- Parse: Peg Offset
euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.parse = TvbRange.int

-- Display: Peg Offset
euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Peg Offset: No Value"
  end

  return "Peg Offset: "..value
end

-- Dissect: Peg Offset
euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.peg_offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Phase Id

euronext_optiq_dropcopygateway_sbe_v6_70.phase_id = {}

-- Size: Phase Id
euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.size = 1

-- Parse: Phase Id
euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.parse = TvbRange.uint

-- Display: Phase Id
euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.labels = {
  [1] = "Phase Id: Inaccessible (1)",
  [2] = "Phase Id: Closed (2)",
  [3] = "Phase Id: Call (3)",
  [4] = "Phase Id: Uncrossing (4)",
  [5] = "Phase Id: Continuous (5)",
  [7] = "Phase Id: Continuous Uncrossing (7)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.labels[value] or "Phase Id: Unknown("..value..")"
end

-- Dissect: Phase Id
euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Phase Time

euronext_optiq_dropcopygateway_sbe_v6_70.phase_time = {}

-- Size: Phase Time
euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.size = 8

-- Parse: Phase Time
euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.parse = TvbRange.le_uint64

-- Display: Phase Time
euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Phase Time: No Value"
  end

  value = value:tonumber()
  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Phase Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Phase Time
euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

euronext_optiq_dropcopygateway_sbe_v6_70.price = {}

-- Size: Price
euronext_optiq_dropcopygateway_sbe_v6_70.price.size = 8

-- Parse: Price
euronext_optiq_dropcopygateway_sbe_v6_70.price.parse = TvbRange.le_int64

-- Display: Price
euronext_optiq_dropcopygateway_sbe_v6_70.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
euronext_optiq_dropcopygateway_sbe_v6_70.price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Limit Style

euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style = {}

-- Size: Price Limit Style
euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.size = 1

-- Parse: Price Limit Style
euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.parse = TvbRange.uint

-- Display: Price Limit Style
euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.display = function(value)
  if value == 0 then
    return "Price Limit Style: Opening Call Price (0)"
  end
  if value == 1 then
    return "Price Limit Style: Fair Value (1)"
  end
  if value == 2 then
    return "Price Limit Style: Future Market Price (2)"
  end
  if value == 3 then
    return "Price Limit Style: Option Market Price (3)"
  end
  if value == 255 then
    return "Price Limit Style: No Value"
  end

  return "Price Limit Style: Unknown("..value..")"
end

-- Dissect: Price Limit Style
euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_limit_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Limits

euronext_optiq_dropcopygateway_sbe_v6_70.price_limits = {}

-- Size: Price Limits
euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.size = 1

-- Parse: Price Limits
euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.parse = TvbRange.uint

-- Display: Price Limits
euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.display = function(value)
  if value == 1 then
    return "Price Limits: Price Limits Enabled Normal (1)"
  end
  if value == 2 then
    return "Price Limits: Price Limits Enabled Wide (2)"
  end
  if value == 3 then
    return "Price Limits: Price Limits Enabled Widest (3)"
  end
  if value == 4 then
    return "Price Limits: Price Limits Disabled (4)"
  end
  if value == 255 then
    return "Price Limits: No Value"
  end

  return "Price Limits: Unknown("..value..")"
end

-- Dissect: Price Limits
euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_limits, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Optional: price

euronext_optiq_dropcopygateway_sbe_v6_70.price_optional = {}

-- Size: Price Optional
euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size = 8

-- Parse: Price Optional
euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.parse = TvbRange.le_int64

-- Display: Price Optional
euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Price Optional: No Value"
  end

  return "Price Optional: "..value
end

-- Dissect: Price Optional
euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type

euronext_optiq_dropcopygateway_sbe_v6_70.price_type = {}

-- Size: Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.price_type.size = 1

-- Parse: Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.price_type.parse = TvbRange.uint

-- Display: Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.price_type.labels = {
  [2] = "Price Type: Official Daily (2)",
  [4] = "Price Type: Official Market Close (4)",
  [6] = "Price Type: Official Expiry (6)",
  [7] = "Price Type: Provisional Intraday (7)",
  [8] = "Price Type: Official Intraday (8)",
  [9] = "Price Type: Official Ydsp (9)",
  [10] = "Price Type: Na Vfortheinstrumentseligibletothe Nav Trading Facility (10)",
  [12] = "Price Type: Adjusted Closing Price (12)",
  [13] = "Price Type: Subscription Price (13)",
  [14] = "Price Type: Indicative Matching Price (14)",
  [19] = "Price Type: Min Price Outof Session Trades (19)",
  [20] = "Price Type: Max Price Outof Session Trades (20)",
  [21] = "Price Type: Min Price Outof Session Block Trades (21)",
  [22] = "Price Type: Max Price Outof Session Block Trades (22)",
  [23] = "Price Type: Valuation Price (23)",
  [24] = "Price Type: Fund Subscription (24)",
  [25] = "Price Type: Fund Redemption (25)",
  [26] = "Price Type: Uncrossing Price (26)",
  [27] = "Price Type: Last Traded Price (27)",
  [28] = "Price Type: Aip (28)",
  [30] = "Price Type: Net Asset Value (30)",
  [31] = "Price Type: External Reference Price (31)",
  [33] = "Price Type: Closing Price (33)",
  [34] = "Price Type: Life Time Lowest Price (34)",
  [35] = "Price Type: Life Time Highest Price (35)",
  [36] = "Price Type: Daily Lowest Price (36)",
  [37] = "Price Type: Daily Highest Price (37)",
  [38] = "Price Type: Breached Dynamic Collar (38)",
  [39] = "Price Type: Breached Static Collar (39)",
  [41] = "Price Type: Life Time Contract Highest Price (41)",
  [42] = "Price Type: Life Time Contract Lowest Price (42)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.price_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.price_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.price_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.price_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Principal Code

euronext_optiq_dropcopygateway_sbe_v6_70.principal_code = {}

-- Size: Principal Code
euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size = 8

-- Display: Principal Code
euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Principal Code: No Value"
  end

  return "Principal Code: "..value
end

-- Dissect: Principal Code
euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Principal Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.principal_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Produce Time

euronext_optiq_dropcopygateway_sbe_v6_70.produce_time = {}

-- Size: Produce Time
euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size = 8

-- Parse: Produce Time
euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.parse = TvbRange.le_uint64

-- Dissect: Produce Time
euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.produce_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.produce_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Publication Time

euronext_optiq_dropcopygateway_sbe_v6_70.publication_time = {}

-- Size: Publication Time
euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.size = 8

-- Parse: Publication Time
euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.parse = TvbRange.le_uint64

-- Dissect: Publication Time
euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.publication_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.publication_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Publication Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity

euronext_optiq_dropcopygateway_sbe_v6_70.quantity = {}

-- Size: Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.quantity.size = 8

-- Parse: Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.quantity.parse = TvbRange.le_uint64

-- Display: Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
euronext_optiq_dropcopygateway_sbe_v6_70.quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Optional: quantity

euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional = {}

-- Size: Quantity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size = 8

-- Parse: Quantity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.parse = TvbRange.le_uint64

-- Display: Quantity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Quantity Optional: No Value"
  end

  return "Quantity Optional: "..value
end

-- Dissect: Quantity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quantity_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Indicator

euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator = {}

-- Size: Quote Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.size = 1

-- Parse: Quote Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.parse = TvbRange.uint

-- Display: Quote Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.display = function(value)
  return "Quote Indicator: "..value
end

-- Dissect: Quote Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quote_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Spread Multiplier

euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier = {}

-- Size: Quote Spread Multiplier
euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.size = 1

-- Parse: Quote Spread Multiplier
euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.parse = TvbRange.uint

-- Display: Quote Spread Multiplier
euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.display = function(value)
  if value == 1 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 1 (1)"
  end
  if value == 2 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 2 (2)"
  end
  if value == 3 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 3 (3)"
  end
  if value == 255 then
    return "Quote Spread Multiplier: No Value"
  end

  return "Quote Spread Multiplier: Unknown("..value..")"
end

-- Dissect: Quote Spread Multiplier
euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quote_spread_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Message

euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message = {}

-- Size: Rejected Message
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.size = 1

-- Parse: Rejected Message
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.parse = TvbRange.uint

-- Display: Rejected Message
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Rejected Message: No Value"
  end

  return "Rejected Message: "..value
end

-- Dissect: Rejected Message
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejected_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Message Id

euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id = {}

-- Size: Rejected Message Id
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.size = 2

-- Parse: Rejected Message Id
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.parse = TvbRange.le_uint

-- Display: Rejected Message Id
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.display = function(value)
  return "Rejected Message Id: "..value
end

-- Dissect: Rejected Message Id
euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejected_message_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejection Origin

euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin = {}

-- Size: Rejection Origin
euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.size = 1

-- Parse: Rejection Origin
euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.parse = TvbRange.uint

-- Display: Rejection Origin
euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.display = function(value)
  if value == 1 then
    return "Rejection Origin: Plp Queue (1)"
  end
  if value == 255 then
    return "Rejection Origin: No Value"
  end

  return "Rejection Origin: Unknown("..value..")"
end

-- Dissect: Rejection Origin
euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rejection_origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfe Answer

euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer = {}

-- Size: Rfe Answer
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.size = 1

-- Parse: Rfe Answer
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.parse = TvbRange.uint

-- Display: Rfe Answer
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.display = function(value)
  return "Rfe Answer: "..value
end

-- Dissect: Rfe Answer
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfe_answer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfe Answer Optional: rFEAnswer

euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional = {}

-- Size: Rfe Answer Optional
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.size = 1

-- Parse: Rfe Answer Optional
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.parse = TvbRange.uint

-- Display: Rfe Answer Optional
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Rfe Answer Optional: No Value"
  end

  return "Rfe Answer Optional: "..value
end

-- Dissect: Rfe Answer Optional
euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfe_answer_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Status

euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status = {}

-- Size: Rfq Status
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.size = 1

-- Parse: Rfq Status
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.parse = TvbRange.uint

-- Display: Rfq Status
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.labels = {
  [0] = "Rfq Status: Alive (0)",
  [1] = "Rfq Status: Confirmed (1)",
  [2] = "Rfq Status: Canceled (2)",
  [3] = "Rfq Status: Expired (3)",
  [4] = "Rfq Status: Automatically Confirmed (4)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.labels[value] or "Rfq Status: Unknown("..value..")"
end

-- Dissect: Rfq Status
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Type

euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type = {}

-- Size: Rfq Type
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.size = 1

-- Parse: Rfq Type
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.parse = TvbRange.uint

-- Display: Rfq Type
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.display = function(value)
  if value == 1 then
    return "Rfq Type: Manual Rfq (1)"
  end
  if value == 2 then
    return "Rfq Type: Auto Rfq (2)"
  end
  if value == 255 then
    return "Rfq Type: No Value"
  end

  return "Rfq Type: Unknown("..value..")"
end

-- Dissect: Rfq Type
euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scheduled Event

euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event = {}

-- Size: Scheduled Event
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.size = 1

-- Parse: Scheduled Event
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.parse = TvbRange.uint

-- Display: Scheduled Event
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.display = function(value)
  if value == 0 then
    return "Scheduled Event: Cancel Previously Scheduled Event (0)"
  end
  if value == 1 then
    return "Scheduled Event: Reopening (1)"
  end
  if value == 3 then
    return "Scheduled Event: Resumptionoftrading (3)"
  end
  if value == 4 then
    return "Scheduled Event: Closed (4)"
  end
  if value == 5 then
    return "Scheduled Event: Expiry (5)"
  end
  if value == 6 then
    return "Scheduled Event: Wholesale Largein Scale Li Stradesopenextension (6)"
  end
  if value == 7 then
    return "Scheduled Event: Wholesale Basistradesopenextension (7)"
  end
  if value == 8 then
    return "Scheduled Event: Wholesale Against Actualstradesopenextension (8)"
  end
  if value == 9 then
    return "Scheduled Event: Wholesale Largein Scale Li S Packagetradesopenextension (9)"
  end
  if value == 10 then
    return "Scheduled Event: Wholesale Exchange For Swapstradesopenextension (10)"
  end
  if value == 11 then
    return "Scheduled Event: Wholesale Trades Open Extension (11)"
  end
  if value == 12 then
    return "Scheduled Event: Suspension (12)"
  end
  if value == 13 then
    return "Scheduled Event: Collars Normal (13)"
  end
  if value == 14 then
    return "Scheduled Event: Collars Wide (14)"
  end
  if value == 15 then
    return "Scheduled Event: Pre Expiry (15)"
  end
  if value == 16 then
    return "Scheduled Event: Closing Price (16)"
  end
  if value == 17 then
    return "Scheduled Event: Endof Trading (17)"
  end
  if value == 18 then
    return "Scheduled Event: Order Entry Cancel Modify Enabled (18)"
  end
  if value == 19 then
    return "Scheduled Event: Order Entry Cancel Modify Disabled (19)"
  end
  if value == 20 then
    return "Scheduled Event: Order Cancel Only (20)"
  end
  if value == 21 then
    return "Scheduled Event: Restricted Trading (21)"
  end
  if value == 255 then
    return "Scheduled Event: No Value"
  end

  return "Scheduled Event: Unknown("..value..")"
end

-- Dissect: Scheduled Event
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scheduled Event Time

euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time = {}

-- Size: Scheduled Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.size = 8

-- Parse: Scheduled Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.parse = TvbRange.le_uint64

-- Dissect: Scheduled Event Time
euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.scheduled_event_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Scheduled Event Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Id: Identifier of the schema publishing the message

euronext_optiq_dropcopygateway_sbe_v6_70.schema_id = {}

-- Size: Schema Id
euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.size = 2

-- Parse: Schema Id
euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.display = function(value)
  if value == 0 then
    return "Schema Id: Com Euronext Optiq Dd (0)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.schema_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Revision Flag

euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag = {}

-- Size: Sell Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.size = 1

-- Parse: Sell Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.parse = TvbRange.uint

-- Display: Sell Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.display = function(value)
  if value == 0 then
    return "Sell Revision Flag: New (0)"
  end
  if value == 1 then
    return "Sell Revision Flag: Replacement (1)"
  end
  if value == 2 then
    return "Sell Revision Flag: Cancellation (2)"
  end
  if value == 255 then
    return "Sell Revision Flag: No Value"
  end

  return "Sell Revision Flag: Unknown("..value..")"
end

-- Dissect: Sell Revision Flag
euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sell_revision_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sender Location Id

euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id = {}

-- Size: Sender Location Id
euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.size = 11

-- Display: Sender Location Id
euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sender Location Id: No Value"
  end

  return "Sender Location Id: "..value
end

-- Dissect: Sender Location Id
euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sender Location Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sender_location_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Time

euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time = {}

-- Size: Sequence Time
euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.size = 8

-- Parse: Sequence Time
euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.parse = TvbRange.le_uint64

-- Dissect: Sequence Time
euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sequence_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sequence_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Sequence Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session

euronext_optiq_dropcopygateway_sbe_v6_70.session = {}

-- Size: Session
euronext_optiq_dropcopygateway_sbe_v6_70.session.size = 1

-- Parse: Session
euronext_optiq_dropcopygateway_sbe_v6_70.session.parse = TvbRange.uint

-- Display: Session
euronext_optiq_dropcopygateway_sbe_v6_70.session.labels = {
  [0] = "Session: Session 0 (0)",
  [1] = "Session: Session 1 (1)",
  [2] = "Session: Session 2 (2)",
  [3] = "Session: Session 3 (3)",
  [4] = "Session: Session 4 (4)",
  [5] = "Session: Session 5 (5)",
  [6] = "Session: Session 6 (6)",
  [7] = "Session: Session 7 (7)",
  [8] = "Session: Session 8 (8)",
  [9] = "Session: Session 9 (9)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.session.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.session.labels[value] or "Session: Unknown("..value..")"
end

-- Dissect: Session
euronext_optiq_dropcopygateway_sbe_v6_70.session.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.session.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.session.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Optional: session

euronext_optiq_dropcopygateway_sbe_v6_70.session_optional = {}

-- Size: Session Optional
euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.size = 1

-- Parse: Session Optional
euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.parse = TvbRange.uint

-- Display: Session Optional
euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.display = function(value)
  if value == 0 then
    return "Session Optional: Session 0 (0)"
  end
  if value == 1 then
    return "Session Optional: Session 1 (1)"
  end
  if value == 2 then
    return "Session Optional: Session 2 (2)"
  end
  if value == 3 then
    return "Session Optional: Session 3 (3)"
  end
  if value == 4 then
    return "Session Optional: Session 4 (4)"
  end
  if value == 5 then
    return "Session Optional: Session 5 (5)"
  end
  if value == 6 then
    return "Session Optional: Session 6 (6)"
  end
  if value == 7 then
    return "Session Optional: Session 7 (7)"
  end
  if value == 8 then
    return "Session Optional: Session 8 (8)"
  end
  if value == 9 then
    return "Session Optional: Session 9 (9)"
  end
  if value == 255 then
    return "Session Optional: No Value"
  end

  return "Session Optional: Unknown("..value..")"
end

-- Dissect: Session Optional
euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Flag

euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag = {}

-- Size: Settlement Flag
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.size = 1

-- Parse: Settlement Flag
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.parse = TvbRange.uint

-- Display: Settlement Flag
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.display = function(value)
  return "Settlement Flag: "..value
end

-- Dissect: Settlement Flag
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Flag Optional: settlementFlag

euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional = {}

-- Size: Settlement Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.size = 1

-- Parse: Settlement Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.parse = TvbRange.uint

-- Display: Settlement Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Settlement Flag Optional: No Value"
  end

  return "Settlement Flag Optional: "..value
end

-- Dissect: Settlement Flag Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_flag_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Period

euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period = {}

-- Size: Settlement Period
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.size = 1

-- Parse: Settlement Period
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.parse = TvbRange.uint

-- Display: Settlement Period
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Period Optional: settlementPeriod

euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional = {}

-- Size: Settlement Period Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.size = 1

-- Parse: Settlement Period Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.parse = TvbRange.uint

-- Display: Settlement Period Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Settlement Period Optional: No Value"
  end

  return "Settlement Period Optional: "..value
end

-- Dissect: Settlement Period Optional
euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.settlement_period_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Code Role

euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role = {}

-- Size: Short Code Role
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size = 1

-- Parse: Short Code Role
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.parse = TvbRange.uint

-- Display: Short Code Role
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.display = function(value)
  if value == 1 then
    return "Short Code Role: Executing Firm (1)"
  end
  if value == 3 then
    return "Short Code Role: Client Id (3)"
  end
  if value == 12 then
    return "Short Code Role: Executing Trader (12)"
  end
  if value == 17 then
    return "Short Code Role: Contra Firm (17)"
  end
  if value == 26 then
    return "Short Code Role: Correspondent Broker (26)"
  end
  if value == 122 then
    return "Short Code Role: Investment Decision Maker (122)"
  end
  if value == 255 then
    return "Short Code Role: No Value"
  end

  return "Short Code Role: Unknown("..value..")"
end

-- Dissect: Short Code Role
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.short_code_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Code Role Qualifier

euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier = {}

-- Size: Short Code Role Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size = 1

-- Parse: Short Code Role Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.parse = TvbRange.uint

-- Display: Short Code Role Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.display = function(value)
  if value == 22 then
    return "Short Code Role Qualifier: Algorithm (22)"
  end
  if value == 23 then
    return "Short Code Role Qualifier: Firmor Legal Entity (23)"
  end
  if value == 24 then
    return "Short Code Role Qualifier: Natural Person (24)"
  end
  if value == 255 then
    return "Short Code Role Qualifier: No Value"
  end

  return "Short Code Role Qualifier: Unknown("..value..")"
end

-- Dissect: Short Code Role Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.short_code_role_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

euronext_optiq_dropcopygateway_sbe_v6_70.side = {}

-- Size: Side
euronext_optiq_dropcopygateway_sbe_v6_70.side.size = 1

-- Parse: Side
euronext_optiq_dropcopygateway_sbe_v6_70.side.parse = TvbRange.uint

-- Display: Side
euronext_optiq_dropcopygateway_sbe_v6_70.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
  [3] = "Side: Cross (3)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.side.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.side.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status Reason

euronext_optiq_dropcopygateway_sbe_v6_70.status_reason = {}

-- Size: Status Reason
euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.size = 1

-- Parse: Status Reason
euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.parse = TvbRange.uint

-- Display: Status Reason
euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.labels = {
  [0] = "Status Reason: Scheduled (0)",
  [4] = "Status Reason: Collars Breach (4)",
  [7] = "Status Reason: Automatic Reopening (7)",
  [8] = "Status Reason: No Liquidity Provider (8)",
  [11] = "Status Reason: Knock Inby Issuer (11)",
  [12] = "Status Reason: Knock Outby Exchange (12)",
  [13] = "Status Reason: Knock Outby Issuer (13)",
  [15] = "Status Reason: Actionby Market Operations (15)",
  [16] = "Status Reason: Waitingfor Tradable State (16)",
  [20] = "Status Reason: New Listing (20)",
  [21] = "Status Reason: Dueto Underlying (21)",
  [22] = "Status Reason: Outsideof L Pquotes (22)",
  [23] = "Status Reason: Technical (23)",
  [24] = "Status Reason: Dueto Leg (24)",
  [25] = "Status Reason: Dueto Main Market (25)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.labels[value] or "Status Reason: Unknown("..value..")"
end

-- Dissect: Status Reason
euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.status_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px

euronext_optiq_dropcopygateway_sbe_v6_70.stop_px = {}

-- Size: Stop Px
euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.size = 8

-- Parse: Stop Px
euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Stop Px: No Value"
  end

  return "Stop Px: "..value
end

-- Dissect: Stop Px
euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Queue Priority

euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority = {}

-- Size: Stop Queue Priority
euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.size = 8

-- Parse: Stop Queue Priority
euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.parse = TvbRange.le_uint64

-- Display: Stop Queue Priority
euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Stop Queue Priority: No Value"
  end

  return "Stop Queue Priority: "..value
end

-- Dissect: Stop Queue Priority
euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_queue_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Triggered Time In Force

euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force = {}

-- Size: Stop Triggered Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.size = 1

-- Parse: Stop Triggered Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.parse = TvbRange.uint

-- Display: Stop Triggered Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.display = function(value)
  if value == 0 then
    return "Stop Triggered Time In Force: Day (0)"
  end
  if value == 1 then
    return "Stop Triggered Time In Force: Good Till Cancel (1)"
  end
  if value == 3 then
    return "Stop Triggered Time In Force: Immediateor Cancel (3)"
  end
  if value == 6 then
    return "Stop Triggered Time In Force: Goodtill Date (6)"
  end
  if value == 10 then
    return "Stop Triggered Time In Force: Good Till Month Gtm (10)"
  end
  if value == 255 then
    return "Stop Triggered Time In Force: No Value"
  end

  return "Stop Triggered Time In Force: Unknown("..value..")"
end

-- Dissect: Stop Triggered Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stop_triggered_time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stpid

euronext_optiq_dropcopygateway_sbe_v6_70.stpid = {}

-- Size: Stpid
euronext_optiq_dropcopygateway_sbe_v6_70.stpid.size = 2

-- Parse: Stpid
euronext_optiq_dropcopygateway_sbe_v6_70.stpid.parse = TvbRange.le_uint

-- Display: Stpid
euronext_optiq_dropcopygateway_sbe_v6_70.stpid.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Stpid: No Value"
  end

  return "Stpid: "..value
end

-- Dissect: Stpid
euronext_optiq_dropcopygateway_sbe_v6_70.stpid.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.stpid.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.stpid.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.stpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index

euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index = {}

-- Size: Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size = 4

-- Parse: Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.parse = TvbRange.le_uint

-- Display: Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Technical Origin

euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin = {}

-- Size: Technical Origin
euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size = 1

-- Parse: Technical Origin
euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.parse = TvbRange.uint

-- Display: Technical Origin
euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.display = function(value)
  if value == 1 then
    return "Technical Origin: Indextradingarbitrage (1)"
  end
  if value == 2 then
    return "Technical Origin: Portfoliostrategy (2)"
  end
  if value == 3 then
    return "Technical Origin: Unwindorder (3)"
  end
  if value == 4 then
    return "Technical Origin: Otherordersdefault (4)"
  end
  if value == 5 then
    return "Technical Origin: Crossmargining (5)"
  end
  if value == 255 then
    return "Technical Origin: No Value"
  end

  return "Technical Origin: Unknown("..value..")"
end

-- Dissect: Technical Origin
euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.technical_origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: Template ID used to encode the message

euronext_optiq_dropcopygateway_sbe_v6_70.template_id = {}

-- Size: Template Id
euronext_optiq_dropcopygateway_sbe_v6_70.template_id.size = 2

-- Parse: Template Id
euronext_optiq_dropcopygateway_sbe_v6_70.template_id.parse = TvbRange.le_uint

-- Display: Template Id
euronext_optiq_dropcopygateway_sbe_v6_70.template_id.labels = {
  [16001] = "Template Id: Dc Market Status Change Message (16001)",
  [16003] = "Template Id: Dc Price Update Message (16003)",
  [16006] = "Template Id: Dc Long Order Message (16006)",
  [16010] = "Template Id: Dc Short Order Reject Message (16010)",
  [16016] = "Template Id: Dc Short Trade Cancellation Message (16016)",
  [16018] = "Template Id: Dc Static Collars Message (16018)",
  [16021] = "Template Id: Dc Trade Bust Notification Message (16021)",
  [16050] = "Template Id: Dc Quote Message (16050)",
  [16051] = "Template Id: Dcafqrfe Message (16051)",
  [16052] = "Template Id: Dc Declaration New Message (16052)",
  [16053] = "Template Id: Dc Short Declaration Reject Message (16053)",
  [16054] = "Template Id: Dc Short Declaration Cancel Message (16054)",
  [16055] = "Template Id: Dc Short Trade Declaration Message (16055)",
  [16056] = "Template Id: Dc Short Trade Declaration Cancellation Message (16056)",
  [16057] = "Template Id: Dc Trade Bust Declaration Message (16057)",
  [16058] = "Template Id: Dc Trade Message (16058)",
  [16059] = "Template Id: Dc Short Declaration Fill Message (16059)",
  [16060] = "Template Id: Dc Quote Request Message (16060)",
  [16061] = "Template Id: Dc Clear Book Message (16061)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.template_id.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
euronext_optiq_dropcopygateway_sbe_v6_70.template_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.template_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.template_id.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force = {}

-- Size: Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.size = 1

-- Parse: Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [1] = "Time In Force: Good Till Cancel (1)",
  [2] = "Time In Force: Validfor Uncrossing (2)",
  [3] = "Time In Force: Immediateor Cancel (3)",
  [4] = "Time In Force: Fillor Kill (4)",
  [5] = "Time In Force: Goodtill Time (5)",
  [6] = "Time In Force: Goodtill Date (6)",
  [7] = "Time In Force: Validfor Closing Uncrossing (7)",
  [8] = "Time In Force: Validfor Session (8)",
  [10] = "Time In Force: Good Till Month Gtm (10)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force Optional: timeInForce

euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional = {}

-- Size: Time In Force Optional
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.size = 1

-- Parse: Time In Force Optional
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.parse = TvbRange.uint

-- Display: Time In Force Optional
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.display = function(value)
  if value == 0 then
    return "Time In Force Optional: Day (0)"
  end
  if value == 1 then
    return "Time In Force Optional: Good Till Cancel (1)"
  end
  if value == 2 then
    return "Time In Force Optional: Validfor Uncrossing (2)"
  end
  if value == 3 then
    return "Time In Force Optional: Immediateor Cancel (3)"
  end
  if value == 4 then
    return "Time In Force Optional: Fillor Kill (4)"
  end
  if value == 5 then
    return "Time In Force Optional: Goodtill Time (5)"
  end
  if value == 6 then
    return "Time In Force Optional: Goodtill Date (6)"
  end
  if value == 7 then
    return "Time In Force Optional: Validfor Closing Uncrossing (7)"
  end
  if value == 8 then
    return "Time In Force Optional: Validfor Session (8)"
  end
  if value == 10 then
    return "Time In Force Optional: Good Till Month Gtm (10)"
  end
  if value == 255 then
    return "Time In Force Optional: No Value"
  end

  return "Time In Force Optional: Unknown("..value..")"
end

-- Dissect: Time In Force Optional
euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.time_in_force_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Time

euronext_optiq_dropcopygateway_sbe_v6_70.trade_time = {}

-- Size: Trade Time
euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size = 8

-- Parse: Trade Time
euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.parse = TvbRange.le_uint64

-- Dissect: Trade Time
euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_time
  if euronext_optiq_dropcopygateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trade Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Type

euronext_optiq_dropcopygateway_sbe_v6_70.trade_type = {}

-- Size: Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size = 1

-- Parse: Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.parse = TvbRange.uint

-- Display: Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.display = function(value)
  if value == 1 then
    return "Trade Type: Conventional Trade (1)"
  end
  if value == 2 then
    return "Trade Type: Largein Scale Li S Trade (2)"
  end
  if value == 3 then
    return "Trade Type: Basis Trade (3)"
  end
  if value == 4 then
    return "Trade Type: Largein Scale Li S Package Trade (4)"
  end
  if value == 5 then
    return "Trade Type: Guaranteed Cross Trade (5)"
  end
  if value == 6 then
    return "Trade Type: Against Actual Trade (6)"
  end
  if value == 7 then
    return "Trade Type: Asset Allocation Trade (7)"
  end
  if value == 9 then
    return "Trade Type: Exchangefor Swap Trade (9)"
  end
  if value == 10 then
    return "Trade Type: Exchangefor Physical Trade Cash Leg (10)"
  end
  if value == 11 then
    return "Trade Type: Strategy Leg Conventional Trade (11)"
  end
  if value == 12 then
    return "Trade Type: Strategy Leg Largein Scale Li S Trade (12)"
  end
  if value == 13 then
    return "Trade Type: Strategy Leg Basis Trade (13)"
  end
  if value == 14 then
    return "Trade Type: Strategy Leg Guaranteed Cross Trade (14)"
  end
  if value == 15 then
    return "Trade Type: Strategy Leg Against Actual Trade (15)"
  end
  if value == 16 then
    return "Trade Type: Strategy Leg Asset Allocation Trade (16)"
  end
  if value == 18 then
    return "Trade Type: Strategy Leg Exchange For Swap Trade (18)"
  end
  if value == 19 then
    return "Trade Type: Strategy Leg Exchange For Physical Trade (19)"
  end
  if value == 20 then
    return "Trade Type: Bo B Trade (20)"
  end
  if value == 22 then
    return "Trade Type: Atom X Trade (22)"
  end
  if value == 24 then
    return "Trade Type: Trade Cancellation (24)"
  end
  if value == 25 then
    return "Trade Type: Outof Market Trade (25)"
  end
  if value == 26 then
    return "Trade Type: Delta Neutral Trade Underlying Cash Leg (26)"
  end
  if value == 27 then
    return "Trade Type: Market Vwap Operation Trade (27)"
  end
  if value == 28 then
    return "Trade Type: Euronext Fund Service Trade (28)"
  end
  if value == 29 then
    return "Trade Type: Secondary Listing Trade (29)"
  end
  if value == 30 then
    return "Trade Type: Requestfor Cross Trade (30)"
  end
  if value == 31 then
    return "Trade Type: Requestforcrossstrategy Leg Trade (31)"
  end
  if value == 32 then
    return "Trade Type: Trade Publication (32)"
  end
  if value == 33 then
    return "Trade Type: Dark Trade (33)"
  end
  if value == 34 then
    return "Trade Type: Delta Neutral Trade Underlying Future Leg (34)"
  end
  if value == 36 then
    return "Trade Type: Total Traded Volume (36)"
  end
  if value == 37 then
    return "Trade Type: Etfmtfnav Tradepriceinbp (37)"
  end
  if value == 38 then
    return "Trade Type: Etfmtfnav Dark Tradepriceinbp (38)"
  end
  if value == 39 then
    return "Trade Type: Guaranteed Cross Negotiateddeal Nliq (39)"
  end
  if value == 40 then
    return "Trade Type: Guaranteed Cross Negotiateddeal Oilq (40)"
  end
  if value == 41 then
    return "Trade Type: Largein Scale Trade (41)"
  end
  if value == 42 then
    return "Trade Type: Largein Scale Tradeinbasispoints (42)"
  end
  if value == 43 then
    return "Trade Type: Largein Scale Package Tradeinbasispoints (43)"
  end
  if value == 44 then
    return "Trade Type: Strategy Leg Largein Scale Tradeinbasispoints (44)"
  end
  if value == 45 then
    return "Trade Type: Trade Reversal (45)"
  end
  if value == 46 then
    return "Trade Type: Non Standard Settlement (46)"
  end
  if value == 47 then
    return "Trade Type: Repurchase Agreement Repo (47)"
  end
  if value == 48 then
    return "Trade Type: Exchange Granted Trade (48)"
  end
  if value == 49 then
    return "Trade Type: Other (49)"
  end
  if value == 50 then
    return "Trade Type: Odd Lot (50)"
  end
  if value == 100 then
    return "Trade Type: Conventional Trade Provisionalprice (100)"
  end
  if value == 101 then
    return "Trade Type: Largein Scale Li S Trade Provisionalprice (101)"
  end
  if value == 102 then
    return "Trade Type: Largein Scale Li S Package Trade Provisionalprice (102)"
  end
  if value == 103 then
    return "Trade Type: Issuing Or Tender Offer Trade (103)"
  end
  if value == 104 then
    return "Trade Type: Rfq Trade (104)"
  end
  if value == 105 then
    return "Trade Type: Avd Trade (105)"
  end
  if value == 106 then
    return "Trade Type: Strategy Leg Conventional Trade Provisionalprice (106)"
  end
  if value == 107 then
    return "Trade Type: Block Standard Trade (107)"
  end
  if value == 108 then
    return "Trade Type: Block Nfc Auction Trade (108)"
  end
  if value == 109 then
    return "Trade Type: Block Historical Trade (109)"
  end
  if value == 255 then
    return "Trade Type: No Value"
  end

  return "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Unique Identifier

euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier = {}

-- Size: Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size = 16

-- Display: Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Unique Identifier: No Value"
  end

  return "Trade Unique Identifier: "..value
end

-- Dissect: Trade Unique Identifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Unique Identifier: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_unique_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id

euronext_optiq_dropcopygateway_sbe_v6_70.trader_id = {}

-- Size: Trader Id
euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size = 16

-- Display: Trader Id
euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader Id: No Value"
  end

  return "Trader Id: "..value
end

-- Dissect: Trader Id
euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trader Id: No Value"
  end

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Capacity

euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity = {}

-- Size: Trading Capacity
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.size = 1

-- Parse: Trading Capacity
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.parse = TvbRange.uint

-- Display: Trading Capacity
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.labels = {
  [1] = "Trading Capacity: Dealingonownaccount (1)",
  [2] = "Trading Capacity: Matchedprincipal (2)",
  [3] = "Trading Capacity: Anyothercapacity (3)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.labels[value] or "Trading Capacity: Unknown("..value..")"
end

-- Dissect: Trading Capacity
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Capacity Optional: tradingCapacity

euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional = {}

-- Size: Trading Capacity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.size = 1

-- Parse: Trading Capacity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.parse = TvbRange.uint

-- Display: Trading Capacity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.display = function(value)
  if value == 1 then
    return "Trading Capacity Optional: Dealingonownaccount (1)"
  end
  if value == 2 then
    return "Trading Capacity Optional: Matchedprincipal (2)"
  end
  if value == 3 then
    return "Trading Capacity Optional: Anyothercapacity (3)"
  end
  if value == 255 then
    return "Trading Capacity Optional: No Value"
  end

  return "Trading Capacity Optional: Unknown("..value..")"
end

-- Dissect: Trading Capacity Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_capacity_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group Order Entry Qualifier

euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier = {}

-- Size: Trading Group Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.size = 1

-- Parse: Trading Group Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.parse = TvbRange.uint

-- Display: Trading Group Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.display = function(value)
  if value == 0 then
    return "Trading Group Order Entry Qualifier: Order Entry Cancel Modify Disabled (0)"
  end
  if value == 1 then
    return "Trading Group Order Entry Qualifier: Order Entry Cancel Modify Enabled (1)"
  end
  if value == 2 then
    return "Trading Group Order Entry Qualifier: Canceland Modify Only (2)"
  end
  if value == 3 then
    return "Trading Group Order Entry Qualifier: Cancel Only (3)"
  end
  if value == 255 then
    return "Trading Group Order Entry Qualifier: No Value"
  end

  return "Trading Group Order Entry Qualifier: Unknown("..value..")"
end

-- Dissect: Trading Group Order Entry Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_group_order_entry_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group State

euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state = {}

-- Size: Trading Group State
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.size = 1

-- Parse: Trading Group State
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.parse = TvbRange.uint

-- Display: Trading Group State
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.labels = {
  [0] = "Trading Group State: Scheduled (0)",
  [1] = "Trading Group State: Halted (1)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.labels[value] or "Trading Group State: Unknown("..value..")"
end

-- Dissect: Trading Group State
euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_group_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Period

euronext_optiq_dropcopygateway_sbe_v6_70.trading_period = {}

-- Size: Trading Period
euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.size = 1

-- Parse: Trading Period
euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.parse = TvbRange.uint

-- Display: Trading Period
euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.display = function(value)
  if value == 1 then
    return "Trading Period: Opening (1)"
  end
  if value == 2 then
    return "Trading Period: Standard (2)"
  end
  if value == 3 then
    return "Trading Period: Closing (3)"
  end
  if value == 255 then
    return "Trading Period: No Value"
  end

  return "Trading Period: Unknown("..value..")"
end

-- Dissect: Trading Period
euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Side

euronext_optiq_dropcopygateway_sbe_v6_70.trading_side = {}

-- Size: Trading Side
euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.size = 1

-- Parse: Trading Side
euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.parse = TvbRange.uint

-- Display: Trading Side
euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.display = function(value)
  if value == 1 then
    return "Trading Side: Bid Only (1)"
  end
  if value == 2 then
    return "Trading Side: Offer Only (2)"
  end
  if value == 3 then
    return "Trading Side: Pako (3)"
  end
  if value == 4 then
    return "Trading Side: Both Sides (4)"
  end
  if value == 255 then
    return "Trading Side: No Value"
  end

  return "Trading Side: Unknown("..value..")"
end

-- Dissect: Trading Side
euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Price Type

euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type = {}

-- Size: Transaction Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.size = 1

-- Parse: Transaction Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.parse = TvbRange.uint

-- Display: Transaction Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.display = function(value)
  if value == 1 then
    return "Transaction Price Type: Plain Vanilla Trade (1)"
  end
  if value == 2 then
    return "Transaction Price Type: Non Price Forming Trade (2)"
  end
  if value == 3 then
    return "Transaction Price Type: Trade Not Contributingto Price Discovery Process (3)"
  end
  if value == 4 then
    return "Transaction Price Type: Dark Trade (4)"
  end
  if value == 255 then
    return "Transaction Price Type: No Value"
  end

  return "Transaction Price Type: Unknown("..value..")"
end

-- Dissect: Transaction Price Type
euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.transaction_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transparency Indicator

euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator = {}

-- Size: Transparency Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.size = 1

-- Parse: Transparency Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.parse = TvbRange.uint

-- Display: Transparency Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.display = function(value)
  if value == 0 then
    return "Transparency Indicator: Lit Regular Trade (0)"
  end
  if value == 1 then
    return "Transparency Indicator: Dark Tradeand Immediate Publication (1)"
  end
  if value == 2 then
    return "Transparency Indicator: Dark Tradeand Deferred Publication (2)"
  end
  if value == 255 then
    return "Transparency Indicator: No Value"
  end

  return "Transparency Indicator: Unknown("..value..")"
end

-- Dissect: Transparency Indicator
euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.transparency_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Undisclosed Iceberg Type

euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type = {}

-- Size: Undisclosed Iceberg Type
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.size = 1

-- Parse: Undisclosed Iceberg Type
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.parse = TvbRange.uint

-- Display: Undisclosed Iceberg Type
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.display = function(value)
  if value == 1 then
    return "Undisclosed Iceberg Type: Limit (1)"
  end
  if value == 2 then
    return "Undisclosed Iceberg Type: Peg Mid Point (2)"
  end
  if value == 3 then
    return "Undisclosed Iceberg Type: Peg Primary (3)"
  end
  if value == 4 then
    return "Undisclosed Iceberg Type: Peg Market (4)"
  end
  if value == 255 then
    return "Undisclosed Iceberg Type: No Value"
  end

  return "Undisclosed Iceberg Type: Unknown("..value..")"
end

-- Dissect: Undisclosed Iceberg Type
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.undisclosed_iceberg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Undisclosed Price

euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price = {}

-- Size: Undisclosed Price
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.size = 8

-- Parse: Undisclosed Price
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.parse = TvbRange.le_int64

-- Display: Undisclosed Price
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Undisclosed Price: No Value"
  end

  return "Undisclosed Price: "..value
end

-- Dissect: Undisclosed Price
euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.undisclosed_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Type

euronext_optiq_dropcopygateway_sbe_v6_70.update_type = {}

-- Size: Update Type
euronext_optiq_dropcopygateway_sbe_v6_70.update_type.size = 1

-- Parse: Update Type
euronext_optiq_dropcopygateway_sbe_v6_70.update_type.parse = TvbRange.uint

-- Display: Update Type
euronext_optiq_dropcopygateway_sbe_v6_70.update_type.labels = {
  [1] = "Update Type: Best Bid (1)",
  [2] = "Update Type: Best Offer (2)",
  [3] = "Update Type: New Bid (3)",
  [4] = "Update Type: New Offer (4)",
  [5] = "Update Type: Updated Bid (5)",
  [6] = "Update Type: Updated Offer (6)",
  [7] = "Update Type: Total Traded Volume (7)",
  [8] = "Update Type: Implied Bid (8)",
  [9] = "Update Type: Implied Offer (9)",
  [10] = "Update Type: Requestfor Quote (10)",
  [11] = "Update Type: Requestfor Quote Bid (11)",
  [12] = "Update Type: Requestfor Size (12)",
  [13] = "Update Type: Requestfor Quote Offer (13)",
  [14] = "Update Type: High Dynamic Collar (14)",
  [15] = "Update Type: Low Dynamic Collar (15)",
  [16] = "Update Type: New Bid Rlp (16)",
  [17] = "Update Type: New Offer Rlp (17)",
  [18] = "Update Type: Updated Bid Rlp (18)",
  [19] = "Update Type: Updated Offer Rlp (19)",
  [20] = "Update Type: Avd Trade (20)",
  [24] = "Update Type: Conventional Trade (24)",
  [25] = "Update Type: Requestfor Cross Rfc Queued (25)",
  [26] = "Update Type: Requestfor Cross Rfc (26)",
  [27] = "Update Type: Largein Scale Li S Trade (27)",
  [28] = "Update Type: Basis Trade (28)",
  [29] = "Update Type: Largein Scale Li S Package Trade (29)",
  [30] = "Update Type: Guaranteed Cross Trade (30)",
  [31] = "Update Type: Against Actual Trade (31)",
  [32] = "Update Type: Asset Allocation Trade (32)",
  [34] = "Update Type: Exchangefor Swap Trade (34)",
  [35] = "Update Type: Dark Trade (35)",
  [36] = "Update Type: Exchangefor Physical Trade Cash Leg (36)",
  [37] = "Update Type: Strategy Leg Conventional Trade (37)",
  [38] = "Update Type: Strategy Leg Largein Scale Li S Trade (38)",
  [39] = "Update Type: Strategy Leg Basis Trade (39)",
  [40] = "Update Type: Strategy Leg Guaranteed Cross Trade (40)",
  [41] = "Update Type: Strategy Leg Against Actual Trade (41)",
  [42] = "Update Type: Strategy Leg Asset Allocation Trade (42)",
  [44] = "Update Type: Strategy Leg Exchange For Swap Trade (44)",
  [45] = "Update Type: Strategy Leg Exchange For Physical Trade (45)",
  [46] = "Update Type: Bo B Trade (46)",
  [48] = "Update Type: Atom X Trade (48)",
  [50] = "Update Type: Trade Cancellation (50)",
  [51] = "Update Type: Outof Market Trade (51)",
  [52] = "Update Type: Delta Neutral Trade Underlying Cash Leg (52)",
  [53] = "Update Type: Delta Neutral Trade Underlying Future Leg (53)",
  [54] = "Update Type: Euronext Fund Service Trade (54)",
  [55] = "Update Type: Secondary Listing Trade (55)",
  [56] = "Update Type: Requestfor Cross Trade (56)",
  [57] = "Update Type: Requestfor Cross Strategy Leg Trade (57)",
  [58] = "Update Type: New Bid With Liquidity Provider (58)",
  [59] = "Update Type: New Offer With Liquidity Provider (59)",
  [60] = "Update Type: Updated Bid With Liquidity Provider (60)",
  [61] = "Update Type: Updated Offer With Liquidity Provider (61)",
  [63] = "Update Type: Low Static Collar (63)",
  [64] = "Update Type: High Static Collar (64)",
  [65] = "Update Type: Market Vwap Operation Trade (65)",
  [66] = "Update Type: Requestfor Size Bid (66)",
  [67] = "Update Type: Requestfor Size Offer (67)",
  [70] = "Update Type: Low Lp Collar (70)",
  [71] = "Update Type: High Lp Collar (71)",
  [72] = "Update Type: Etfmtfnav Tradepriceinbp (72)",
  [73] = "Update Type: Etfmtfnav Dark Tradepriceinbp (73)",
  [74] = "Update Type: New Bidon Wholesale Rfc (74)",
  [75] = "Update Type: New Offeron Wholesale Rfc (75)",
  [76] = "Update Type: Updated Bidon Wholesale Rfc (76)",
  [77] = "Update Type: Updated Offeron Wholesale Rfc (77)",
  [78] = "Update Type: Clear Wholesale Rfc (78)",
  [79] = "Update Type: Guaranteed Cross Negotiateddeal Nliq (79)",
  [80] = "Update Type: Guaranteed Cross Negotiateddeal Oilq (80)",
  [81] = "Update Type: Largein Scale Trade (81)",
  [82] = "Update Type: Largein Scale Tradeinbasispoints (82)",
  [83] = "Update Type: Largein Scale Package Tradeinbasispoints (83)",
  [84] = "Update Type: Strategy Leg Largein Scale Tradeinbasispoints (84)",
  [86] = "Update Type: New Bid Rfq Answer (86)",
  [87] = "Update Type: New Offer Rfq Answer (87)",
  [88] = "Update Type: Updated Bid Rfq Answer (88)",
  [89] = "Update Type: Updated Offer Rfq Answer (89)",
  [90] = "Update Type: Bid Execution Summary (90)",
  [91] = "Update Type: Aqs Expansion Factor (91)",
  [92] = "Update Type: Collars Expansion Factor (92)",
  [93] = "Update Type: Collars Enabled (93)",
  [94] = "Update Type: Collars Disabled (94)",
  [95] = "Update Type: Dcrp Inter Month Spread (95)",
  [96] = "Update Type: Fsp Reference Price (96)",
  [97] = "Update Type: Offer Execution Summary (97)",
  [98] = "Update Type: Fsp Triggered (98)",
  [99] = "Update Type: Mid Point Bbo (99)",
  [100] = "Update Type: Conventional Trade Provisionalprice (100)",
  [101] = "Update Type: High Order Price Control Collar (101)",
  [102] = "Update Type: Low Order Price Control Collar (102)",
  [103] = "Update Type: Order Price Control Collar Reference Price (103)",
  [104] = "Update Type: Issuing Or Tender Offer Trade (104)",
  [105] = "Update Type: Rfq Trade (105)",
  [106] = "Update Type: Flip Spread (106)",
  [107] = "Update Type: Flip Reference Price (107)",
  [108] = "Update Type: Strategy Leg Conventional Trade Provisionalprice (108)",
  [109] = "Update Type: Block Standard Trade (109)",
  [110] = "Update Type: Block Nfc Auction Trade (110)",
  [111] = "Update Type: Block Historical Trade (111)",
  [112] = "Update Type: Largein Scale Package Trade (112)",
  [252] = "Update Type: Static Collar Reference Price (252)",
  [253] = "Update Type: Dynamic Collar Reference Price (253)",
  [254] = "Update Type: Clear Book (254)",
}

euronext_optiq_dropcopygateway_sbe_v6_70.update_type.display = function(value)
  return euronext_optiq_dropcopygateway_sbe_v6_70.update_type.labels[value] or "Update Type: Unknown("..value..")"
end

-- Dissect: Update Type
euronext_optiq_dropcopygateway_sbe_v6_70.update_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.update_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.update_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.update_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.update_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Schema version

euronext_optiq_dropcopygateway_sbe_v6_70.version = {}

-- Size: Version
euronext_optiq_dropcopygateway_sbe_v6_70.version.size = 2

-- Parse: Version
euronext_optiq_dropcopygateway_sbe_v6_70.version.parse = TvbRange.le_uint

-- Display: Version
euronext_optiq_dropcopygateway_sbe_v6_70.version.display = function(value)
  if value == 370 then
    return "Version: 370"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
euronext_optiq_dropcopygateway_sbe_v6_70.version.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.version.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.version.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Wholesale Trade Type

euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type = {}

-- Size: Wholesale Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.size = 1

-- Parse: Wholesale Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.parse = TvbRange.uint

-- Display: Wholesale Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.display = function(value)
  if value == 0 then
    return "Wholesale Trade Type: Largein Scale Trade Formerly Block Trade (0)"
  end
  if value == 1 then
    return "Wholesale Trade Type: Against Actual (1)"
  end
  if value == 2 then
    return "Wholesale Trade Type: Exchange For Swaps (2)"
  end
  if value == 3 then
    return "Wholesale Trade Type: Block Standard (3)"
  end
  if value == 4 then
    return "Wholesale Trade Type: Block Nfc Auction (4)"
  end
  if value == 5 then
    return "Wholesale Trade Type: Block Historical (5)"
  end
  if value == 255 then
    return "Wholesale Trade Type: No Value"
  end

  return "Wholesale Trade Type: Unknown("..value..")"
end

-- Dissect: Wholesale Trade Type
euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.wholesale_trade_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Euronext Optiq DropCopyGateway Sbe 6.70
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Dc Clear Book Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message = {}

-- Size: Dc Clear Book Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.size

-- Display: Dc Clear Book Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Clear Book Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Sequence Time: uint64_t
  index, sequence_time = euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.dissect(buffer, index, packet, parent)

  -- Book In Time: uint64_t
  index, book_in_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Clear Book Origin: ClearBookOrigin_enum
  index, clear_book_origin = euronext_optiq_dropcopygateway_sbe_v6_70.clear_book_origin.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Clear Book Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_clear_book_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Rf Q Optional Fields Group: RFQOptionalFields

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group = {}

-- Size: D C Quote Request Message Rf Q Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.size

-- Display: D C Quote Request Message Rf Q Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Rf Q Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.fields = function(buffer, offset, packet, parent, d_c_quote_request_message_rf_q_optional_fields_group_index)
  local index = offset

  -- Implicit D C Quote Request Message Rf Q Optional Fields Group Index
  if d_c_quote_request_message_rf_q_optional_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_group_index, d_c_quote_request_message_rf_q_optional_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Limit Matching Price: int64_t
  index, limit_matching_price = euronext_optiq_dropcopygateway_sbe_v6_70.limit_matching_price.dissect(buffer, index, packet, parent)

  -- Minimum Number Of L Ps: unsigned_char
  index, minimum_number_of_l_ps = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_number_of_l_ps.dissect(buffer, index, packet, parent)

  -- Expiration Delay: uint16_t
  index, expiration_delay = euronext_optiq_dropcopygateway_sbe_v6_70.expiration_delay.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Request Message Rf Q Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.dissect = function(buffer, offset, packet, parent, d_c_quote_request_message_rf_q_optional_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_rf_q_optional_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_rf_q_optional_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Group Size Encoding

euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding = {}

-- Size: Group Size Encoding
euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.size

-- Display: Group Size Encoding
euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = euronext_optiq_dropcopygateway_sbe_v6_70.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = euronext_optiq_dropcopygateway_sbe_v6_70.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.group_size_encoding, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Rf Q Optional Fields Groups: RFQOptionalFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups = {}

-- Calculate size of: D C Quote Request Message Rf Q Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_request_message_rf_q_optional_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_request_message_rf_q_optional_fields_group_count * 11

  return index
end

-- Display: D C Quote Request Message Rf Q Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Rf Q Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Request Message Rf Q Optional Fields Group
  for d_c_quote_request_message_rf_q_optional_fields_group_index = 1, num_in_group do
    index, d_c_quote_request_message_rf_q_optional_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_group.dissect(buffer, index, packet, parent, d_c_quote_request_message_rf_q_optional_fields_group_index)
  end

  return index
end

-- Dissect: D C Quote Request Message Rf Q Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_rf_q_optional_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Short Codes Details Non Modifiable Group:
-- ShortCodesDetailsNonModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group = {}

-- Size: D C Quote Request Message Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: D C Quote Request Message Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.fields = function(buffer, offset, packet, parent, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
  local index = offset

  -- Implicit D C Quote Request Message Short Codes Details Non Modifiable Group Index
  if d_c_quote_request_message_short_codes_details_non_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_group_index, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Original Short Code Type: OriginalShortCodeType_enum
  index, original_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Request Message Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.dissect = function(buffer, offset, packet, parent, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Short Codes Details Non Modifiable Groups:
-- ShortCodesDetailsNonModifiable Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups = {}

-- Calculate size of: D C Quote Request Message Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_request_message_short_codes_details_non_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_request_message_short_codes_details_non_modifiable_group_count * 3

  return index
end

-- Display: D C Quote Request Message Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Request Message Short Codes Details Non Modifiable Group
  for d_c_quote_request_message_short_codes_details_non_modifiable_group_index = 1, num_in_group do
    index, d_c_quote_request_message_short_codes_details_non_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_group.dissect(buffer, index, packet, parent, d_c_quote_request_message_short_codes_details_non_modifiable_group_index)
  end

  return index
end

-- Dissect: D C Quote Request Message Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_short_codes_details_non_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Non Modifiable Short Codes Group: NonModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group = {}

-- Size: D C Quote Request Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size

-- Display: D C Quote Request Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, d_c_quote_request_message_non_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit D C Quote Request Message Non Modifiable Short Codes Group Index
  if d_c_quote_request_message_non_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_group_index, d_c_quote_request_message_non_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Original Client Id Short Code: int32_t
  index, original_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Original Exec W Firm Short Code: int32_t
  index, original_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Invest Decis W Firm Short Code: int32_t
  index, original_invest_decis_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Non Exec Broker Short Code: int32_t
  index, original_non_exec_broker_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Request Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, d_c_quote_request_message_non_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_non_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_request_message_non_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Request Message Non Modifiable Short Codes Groups: NonModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups = {}

-- Calculate size of: D C Quote Request Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_request_message_non_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_request_message_non_modifiable_short_codes_group_count * 16

  return index
end

-- Display: D C Quote Request Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Request Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Request Message Non Modifiable Short Codes Group
  for d_c_quote_request_message_non_modifiable_short_codes_group_index = 1, num_in_group do
    index, d_c_quote_request_message_non_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_group.dissect(buffer, index, packet, parent, d_c_quote_request_message_non_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: D C Quote Request Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_request_message_non_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dark Execution Instruction: DarkExecutionInstruction_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction = {}

-- Size: Dark Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.size = 1

-- Parse: Dark Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.parse = TvbRange.le_uint

-- Display: Dark Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Dark Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Dark Indicator"
  end
  -- Is Deferred Trade Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Deferred Trade Indicator"
  end
  -- Is Displayed Order Interaction flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Displayed Order Interaction"
  end
  -- Is Sweep Order Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Sweep Order Indicator"
  end
  -- Is Minimum Quantity Type flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Minimum Quantity Type"
  end
  -- Is Dark Stp Indicator flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Dark Stp Indicator"
  end
  -- Is Dark Passive Order Indicator flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Dark Passive Order Indicator"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Dark Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.bits = function(range, value, packet, parent)

  -- Dark Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_indicator, range, value)

  -- Deferred Trade Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferred_trade_indicator, range, value)

  -- Displayed Order Interaction: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.displayed_order_interaction, range, value)

  -- Sweep Order Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.sweep_order_indicator, range, value)

  -- Minimum Quantity Type: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.minimum_quantity_type, range, value)

  -- Dark Stp Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_stp_indicator, range, value)

  -- Dark Passive Order Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_passive_order_indicator, range, value)

  -- Reserved 8: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_8, range, value)
end

-- Dissect: Dark Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_execution_instruction, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Dc Quote Request Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message = {}

-- Calculate size of: Dc Quote Request Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.end_client.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Quote Request Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Quote Request Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Dark Execution Instruction: Struct of 8 fields
  index, dark_execution_instruction = euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- End Client: char11
  index, end_client = euronext_optiq_dropcopygateway_sbe_v6_70.end_client.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Firm Id Publication: unsigned_char
  index, firm_id_publication = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id_publication.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Order Id: uint64_t
  index, order_id = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect(buffer, index, packet, parent)

  -- Order Qty: uint64_t
  index, order_qty = euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.dissect(buffer, index, packet, parent)

  -- Order Side Optional: OrderSide_enum
  index, order_side_optional = euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.dissect(buffer, index, packet, parent)

  -- Rfq Status: RFQStatus_enum
  index, rfq_status = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_status.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Min Order Qty: uint64_t
  index, min_order_qty = euronext_optiq_dropcopygateway_sbe_v6_70.min_order_qty.dissect(buffer, index, packet, parent)

  -- Sequence Time: uint64_t
  index, sequence_time = euronext_optiq_dropcopygateway_sbe_v6_70.sequence_time.dissect(buffer, index, packet, parent)

  -- Rfq Type: RFQType_enum
  index, rfq_type = euronext_optiq_dropcopygateway_sbe_v6_70.rfq_type.dissect(buffer, index, packet, parent)

  -- D C Quote Request Message Non Modifiable Short Codes Groups: Struct of 2 fields
  index, d_c_quote_request_message_non_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_non_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Request Message Short Codes Details Non Modifiable Groups: Struct of 2 fields
  index, d_c_quote_request_message_short_codes_details_non_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_short_codes_details_non_modifiable_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Request Message Rf Q Optional Fields Groups: Struct of 2 fields
  index, d_c_quote_request_message_rf_q_optional_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_request_message_rf_q_optional_fields_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Quote Request Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_quote_request_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Declaration Fill Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message = {}

-- Size: Dc Short Declaration Fill Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.size

-- Display: Dc Short Declaration Fill Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Declaration Fill Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Message Sending Time: uint64_t
  index, message_sending_time = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Operation Type: OperationType_enum
  index, operation_type = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect(buffer, index, packet, parent)

  -- Declaration Event Type: DeclarationEventType_enum
  index, declaration_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect(buffer, index, packet, parent)

  -- Declaration Status: DeclarationStatus_enum
  index, declaration_status = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_dropcopygateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint64_t
  index, quantity = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.dissect(buffer, index, packet, parent)

  -- Side: Side_enum
  index, side = euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator: unsigned_char
  index, cross_order_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.dissect(buffer, index, packet, parent)

  -- Trade Time: uint64_t
  index, trade_time = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.dissect(buffer, index, packet, parent)

  -- Entering Counterparty: char8
  index, entering_counterparty = euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.dissect(buffer, index, packet, parent)

  -- Session Optional: Session_enum
  index, session_optional = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Partition Id: uint16_t
  index, oe_partition_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.dissect(buffer, index, packet, parent)

  -- Logical Access Id: uint32_t
  index, logical_access_id = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Investor Id: char16
  index, investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect(buffer, index, packet, parent)

  -- Principal Code: char8
  index, principal_code = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Settlement Period Optional: unsigned_char
  index, settlement_period_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.dissect(buffer, index, packet, parent)

  -- Settlement Flag Optional: unsigned_char
  index, settlement_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.dissect(buffer, index, packet, parent)

  -- Guarantee Flag Optional: GuaranteeFlag_enum
  index, guarantee_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Declaration Fill Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_fill_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Trade Message Matched Declarations Group: MatchedDeclarations

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group = {}

-- Size: D C Trade Message Matched Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size

-- Display: D C Trade Message Matched Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Trade Message Matched Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.fields = function(buffer, offset, packet, parent, d_c_trade_message_matched_declarations_group_index)
  local index = offset

  -- Implicit D C Trade Message Matched Declarations Group Index
  if d_c_trade_message_matched_declarations_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_group_index, d_c_trade_message_matched_declarations_group_index)
    tree.set_generated(iteration)
  end

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Side: Side_enum
  index, side = euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect(buffer, index, packet, parent)

  -- Operation Type: OperationType_enum
  index, operation_type = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Partition Id Optional: uint16_t
  index, oe_partition_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.dissect(buffer, index, packet, parent)

  -- Logical Access Id Optional: uint32_t
  index, logical_access_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.dissect(buffer, index, packet, parent)

  -- Book In Optional: uint64_t
  index, book_in_optional = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.dissect(buffer, index, packet, parent)

  -- Account Type Optional: AccountType_enum
  index, account_type_optional = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_optional.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Principal Code: char8
  index, principal_code = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator Optional: unsigned_char
  index, cross_order_indicator_optional = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Investor Id: char16
  index, investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Trade Message Matched Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.dissect = function(buffer, offset, packet, parent, d_c_trade_message_matched_declarations_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.fields(buffer, offset, packet, parent, d_c_trade_message_matched_declarations_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.fields(buffer, offset, packet, parent, d_c_trade_message_matched_declarations_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Trade Message Matched Declarations Groups: MatchedDeclarations Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups = {}

-- Calculate size of: D C Trade Message Matched Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_trade_message_matched_declarations_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_trade_message_matched_declarations_group_count * 124

  return index
end

-- Display: D C Trade Message Matched Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Trade Message Matched Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Trade Message Matched Declarations Group
  for d_c_trade_message_matched_declarations_group_index = 1, num_in_group do
    index, d_c_trade_message_matched_declarations_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_group.dissect(buffer, index, packet, parent, d_c_trade_message_matched_declarations_group_index)
  end

  return index
end

-- Dissect: D C Trade Message Matched Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_declarations_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Qualifier Optional: TradeQualifier_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional = {}

-- Size: Trade Qualifier Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.size = 1

-- Parse: Trade Qualifier Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.parse = TvbRange.le_uint

-- Display: Trade Qualifier Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Uncrossing Trade flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Uncrossing Trade"
  end
  -- Is First Trade Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "First Trade Price"
  end
  -- Is Passive Order flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Passive Order"
  end
  -- Is Aggressive Order flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aggressive Order"
  end
  -- Is Trade Creation By Market Operations flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Trade Creation By Market Operations"
  end
  -- Is Nav Trade Expressed In Bps flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Bps"
  end
  -- Is Nav Trade Expressed In Price Currency flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Price Currency"
  end
  -- Is Deferred Publication flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Deferred Publication"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Qualifier Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.bits = function(range, value, packet, parent)

  -- Uncrossing Trade: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.uncrossing_trade, range, value)

  -- First Trade Price: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.first_trade_price, range, value)

  -- Passive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.passive_order, range, value)

  -- Aggressive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.aggressive_order, range, value)

  -- Trade Creation By Market Operations: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_creation_by_market_operations, range, value)

  -- Nav Trade Expressed In Bps: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_bps, range, value)

  -- Nav Trade Expressed In Price Currency: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_price_currency, range, value)

  -- Deferred Publication: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferred_publication, range, value)
end

-- Dissect: Trade Qualifier Optional
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_qualifier_optional, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Open Close: OpenClose_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.open_close = {}

-- Size: Open Close
euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size = 2

-- Parse: Open Close
euronext_optiq_dropcopygateway_sbe_v6_70.open_close.parse = TvbRange.le_uint

-- Display: Open Close
euronext_optiq_dropcopygateway_sbe_v6_70.open_close.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Field Actively Used flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Field Actively Used"
  end
  -- Is Leg 1 flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Leg 1"
  end
  -- Is Leg 2 flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Leg 2"
  end
  -- Is Leg 3 flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Leg 3"
  end
  -- Is Leg 4 flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Leg 4"
  end
  -- Is Leg 5 flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Leg 5"
  end
  -- Is Leg 6 flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Leg 6"
  end
  -- Is Leg 7 flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Leg 7"
  end
  -- Is Leg 8 flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Leg 8"
  end
  -- Is Leg 9 flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Leg 9"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Open Close
euronext_optiq_dropcopygateway_sbe_v6_70.open_close.bits = function(range, value, packet, parent)

  -- Field Actively Used: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.field_actively_used, range, value)

  -- Leg 1: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_1, range, value)

  -- Leg 2: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_2, range, value)

  -- Leg 3: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_3, range, value)

  -- Leg 4: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_4, range, value)

  -- Leg 5: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_5, range, value)

  -- Leg 6: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_6, range, value)

  -- Leg 7: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_7, range, value)

  -- Leg 8: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_8, range, value)

  -- Leg 9: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.leg_9, range, value)

  -- Reserved 11 To 16: 6 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_11_to_16, range, value)
end

-- Dissect: Open Close
euronext_optiq_dropcopygateway_sbe_v6_70.open_close.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.open_close, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.open_close.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- D C Trade Message Matched Orders Group: MatchedOrders

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group = {}

-- Size: D C Trade Message Matched Orders Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.size

-- Display: D C Trade Message Matched Orders Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Trade Message Matched Orders Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.fields = function(buffer, offset, packet, parent, d_c_trade_message_matched_orders_group_index)
  local index = offset

  -- Implicit D C Trade Message Matched Orders Group Index
  if d_c_trade_message_matched_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_group_index, d_c_trade_message_matched_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uint64_t
  index, order_id = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect(buffer, index, packet, parent)

  -- Order Side: OrderSide_enum
  index, order_side = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.dissect(buffer, index, packet, parent)

  -- Order Type: OrderType_enum
  index, order_type = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce_enum
  index, time_in_force = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Px: int64_t
  index, order_px = euronext_optiq_dropcopygateway_sbe_v6_70.order_px.dissect(buffer, index, packet, parent)

  -- Client Id: char8
  index, client_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_id.dissect(buffer, index, packet, parent)

  -- Technical Origin: TechnicalOrigin_enum
  index, technical_origin = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.dissect(buffer, index, packet, parent)

  -- Open Close: Struct of 11 fields
  index, open_close = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Partition Id Optional: uint16_t
  index, oe_partition_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id_optional.dissect(buffer, index, packet, parent)

  -- Logical Access Id Optional: uint32_t
  index, logical_access_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id_optional.dissect(buffer, index, packet, parent)

  -- Book In Optional: uint64_t
  index, book_in_optional = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.dissect(buffer, index, packet, parent)

  -- Trade Qualifier Optional: Struct of 8 fields
  index, trade_qualifier_optional = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.dissect(buffer, index, packet, parent)

  -- Account Type Internal Optional: AccountTypeInternal_enum
  index, account_type_internal_optional = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal_optional.dissect(buffer, index, packet, parent)

  -- Lp Role Optional: LPRole_enum
  index, lp_role_optional = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Original Investor Id: char16
  index, original_investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator Optional: unsigned_char
  index, cross_order_indicator_optional = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator_optional.dissect(buffer, index, packet, parent)

  -- Clearing Instruction: ClearingInstruction_enum
  index, clearing_instruction = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Trade Message Matched Orders Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.dissect = function(buffer, offset, packet, parent, d_c_trade_message_matched_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.fields(buffer, offset, packet, parent, d_c_trade_message_matched_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.fields(buffer, offset, packet, parent, d_c_trade_message_matched_orders_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Trade Message Matched Orders Groups: MatchedOrders Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups = {}

-- Calculate size of: D C Trade Message Matched Orders Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_trade_message_matched_orders_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_trade_message_matched_orders_group_count * 140

  return index
end

-- Display: D C Trade Message Matched Orders Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Trade Message Matched Orders Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Trade Message Matched Orders Group
  for d_c_trade_message_matched_orders_group_index = 1, num_in_group do
    index, d_c_trade_message_matched_orders_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_group.dissect(buffer, index, packet, parent, d_c_trade_message_matched_orders_group_index)
  end

  return index
end

-- Dissect: D C Trade Message Matched Orders Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_trade_message_matched_orders_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Qualifier: TradeQualifier_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier = {}

-- Size: Trade Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.size = 1

-- Parse: Trade Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.parse = TvbRange.le_uint

-- Display: Trade Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Uncrossing Trade flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Uncrossing Trade"
  end
  -- Is First Trade Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "First Trade Price"
  end
  -- Is Passive Order flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Passive Order"
  end
  -- Is Aggressive Order flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aggressive Order"
  end
  -- Is Trade Creation By Market Operations flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Trade Creation By Market Operations"
  end
  -- Is Nav Trade Expressed In Bps flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Bps"
  end
  -- Is Nav Trade Expressed In Price Currency flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Price Currency"
  end
  -- Is Deferred Publication flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Deferred Publication"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.bits = function(range, value, packet, parent)

  -- Uncrossing Trade: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.uncrossing_trade, range, value)

  -- First Trade Price: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.first_trade_price, range, value)

  -- Passive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.passive_order, range, value)

  -- Aggressive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.aggressive_order, range, value)

  -- Trade Creation By Market Operations: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_creation_by_market_operations, range, value)

  -- Nav Trade Expressed In Bps: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_bps, range, value)

  -- Nav Trade Expressed In Price Currency: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.nav_trade_expressed_in_price_currency, range, value)

  -- Deferred Publication: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferred_publication, range, value)
end

-- Dissect: Trade Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_qualifier, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Dc Trade Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message = {}

-- Calculate size of: Dc Trade Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.quantity.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Trade Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Trade Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Execution Id: uint32_t
  index, execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect(buffer, index, packet, parent)

  -- Quantity: uint64_t
  index, quantity = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.dissect(buffer, index, packet, parent)

  -- Price Optional: int64_t
  index, price_optional = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect(buffer, index, packet, parent)

  -- Trade Time: uint64_t
  index, trade_time = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.dissect(buffer, index, packet, parent)

  -- Publication Time: uint64_t
  index, publication_time = euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.dissect(buffer, index, packet, parent)

  -- Session Optional: Session_enum
  index, session_optional = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.dissect(buffer, index, packet, parent)

  -- Exec Phase: ExecutionPhase_enum
  index, exec_phase = euronext_optiq_dropcopygateway_sbe_v6_70.exec_phase.dissect(buffer, index, packet, parent)

  -- Transparency Indicator: TransparencyIndicator_enum
  index, transparency_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.transparency_indicator.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Struct of 8 fields
  index, trade_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.dissect(buffer, index, packet, parent)

  -- Settlement Period Optional: unsigned_char
  index, settlement_period_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.dissect(buffer, index, packet, parent)

  -- Settlement Flag Optional: unsigned_char
  index, settlement_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.dissect(buffer, index, packet, parent)

  -- Guarantee Flag Optional: GuaranteeFlag_enum
  index, guarantee_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.dissect(buffer, index, packet, parent)

  -- Counterparty Reason Type: CounterpartyReasonType_enum
  index, counterparty_reason_type = euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- D C Trade Message Matched Orders Groups: Struct of 2 fields
  index, d_c_trade_message_matched_orders_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_orders_groups.dissect(buffer, index, packet, parent)

  -- D C Trade Message Matched Declarations Groups: Struct of 2 fields
  index, d_c_trade_message_matched_declarations_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_trade_message_matched_declarations_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Trade Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_trade_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Trade Bust Declaration Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message = {}

-- Size: Dc Trade Bust Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size

-- Display: Dc Trade Bust Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Trade Bust Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Message Sending Time: uint64_t
  index, message_sending_time = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Declaration Event Type: DeclarationEventType_enum
  index, declaration_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Declaration Status: DeclarationStatus_enum
  index, declaration_status = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.dissect(buffer, index, packet, parent)

  -- Price Optional: int64_t
  index, price_optional = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  -- Side: Side_enum
  index, side = euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Operation Type: OperationType_enum
  index, operation_type = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect(buffer, index, packet, parent)

  -- Entering Counterparty: char8
  index, entering_counterparty = euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Investor Id: char16
  index, investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Trade Bust Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_trade_bust_declaration_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Trade Declaration Cancellation Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message = {}

-- Size: Dc Short Trade Declaration Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity.size

-- Display: Dc Short Trade Declaration Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Trade Declaration Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Execution Id: uint32_t
  index, execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_dropcopygateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint64_t
  index, quantity = euronext_optiq_dropcopygateway_sbe_v6_70.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Trade Declaration Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_declaration_cancellation_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Short Trade Declaration Message Short Trade Declarations Group: ShortTradeDeclarations

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group = {}

-- Size: D C Short Trade Declaration Message Short Trade Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size

-- Display: D C Short Trade Declaration Message Short Trade Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Trade Declaration Message Short Trade Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.fields = function(buffer, offset, packet, parent, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
  local index = offset

  -- Implicit D C Short Trade Declaration Message Short Trade Declarations Group Index
  if d_c_short_trade_declaration_message_short_trade_declarations_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_group_index, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
    tree.set_generated(iteration)
  end

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Price Optional: int64_t
  index, price_optional = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  -- Operation Type: OperationType_enum
  index, operation_type = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect(buffer, index, packet, parent)

  -- Side: Side_enum
  index, side = euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Partition Id: uint16_t
  index, oe_partition_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_partition_id.dissect(buffer, index, packet, parent)

  -- Logical Access Id: uint32_t
  index, logical_access_id = euronext_optiq_dropcopygateway_sbe_v6_70.logical_access_id.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Investor Id: char16
  index, investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect(buffer, index, packet, parent)

  -- Principal Code: char8
  index, principal_code = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Short Trade Declaration Message Short Trade Declarations Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.dissect = function(buffer, offset, packet, parent, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.fields(buffer, offset, packet, parent, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.fields(buffer, offset, packet, parent, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Short Trade Declaration Message Short Trade Declarations Groups: ShortTradeDeclarations Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups = {}

-- Calculate size of: D C Short Trade Declaration Message Short Trade Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_short_trade_declaration_message_short_trade_declarations_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_short_trade_declaration_message_short_trade_declarations_group_count * 139

  return index
end

-- Display: D C Short Trade Declaration Message Short Trade Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Trade Declaration Message Short Trade Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Short Trade Declaration Message Short Trade Declarations Group
  for d_c_short_trade_declaration_message_short_trade_declarations_group_index = 1, num_in_group do
    index, d_c_short_trade_declaration_message_short_trade_declarations_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_group.dissect(buffer, index, packet, parent, d_c_short_trade_declaration_message_short_trade_declarations_group_index)
  end

  return index
end

-- Dissect: D C Short Trade Declaration Message Short Trade Declarations Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_trade_declaration_message_short_trade_declarations_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Trade Declaration Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message = {}

-- Calculate size of: Dc Short Trade Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Short Trade Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Trade Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Execution Id: uint32_t
  index, execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator: unsigned_char
  index, cross_order_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.dissect(buffer, index, packet, parent)

  -- Trade Time: uint64_t
  index, trade_time = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.dissect(buffer, index, packet, parent)

  -- Publication Time: uint64_t
  index, publication_time = euronext_optiq_dropcopygateway_sbe_v6_70.publication_time.dissect(buffer, index, packet, parent)

  -- Session Optional: Session_enum
  index, session_optional = euronext_optiq_dropcopygateway_sbe_v6_70.session_optional.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- Settlement Period Optional: unsigned_char
  index, settlement_period_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period_optional.dissect(buffer, index, packet, parent)

  -- Settlement Flag Optional: unsigned_char
  index, settlement_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag_optional.dissect(buffer, index, packet, parent)

  -- Guarantee Flag Optional: GuaranteeFlag_enum
  index, guarantee_flag_optional = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag_optional.dissect(buffer, index, packet, parent)

  -- D C Short Trade Declaration Message Short Trade Declarations Groups: Struct of 2 fields
  index, d_c_short_trade_declaration_message_short_trade_declarations_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_trade_declaration_message_short_trade_declarations_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Trade Declaration Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_declaration_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Declaration Cancel Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message = {}

-- Size: Dc Short Declaration Cancel Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.size

-- Display: Dc Short Declaration Cancel Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Declaration Cancel Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Message Sending Time: uint64_t
  index, message_sending_time = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Declaration Event Type: DeclarationEventType_enum
  index, declaration_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Declaration Kill Reason: DeclarationKillReason_enum
  index, declaration_kill_reason = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_kill_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Declaration Cancel Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_cancel_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Declaration Reject Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message = {}

-- Size: Dc Short Declaration Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.error_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.size

-- Display: Dc Short Declaration Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Declaration Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Message Sending Time: uint64_t
  index, message_sending_time = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Declaration Event Type: DeclarationEventType_enum
  index, declaration_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Error Code: uint16_t
  index, error_code = euronext_optiq_dropcopygateway_sbe_v6_70.error_code.dissect(buffer, index, packet, parent)

  -- Rejected Message Id: uint16_t
  index, rejected_message_id = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Declaration Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_declaration_reject_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Declaration New Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message = {}

-- Size: Dc Declaration New Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.size

-- Display: Dc Declaration New Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Declaration New Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Message Sending Time: uint64_t
  index, message_sending_time = euronext_optiq_dropcopygateway_sbe_v6_70.message_sending_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Declaration Event Type: DeclarationEventType_enum
  index, declaration_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_event_type.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Declaration Id: uint64_t
  index, declaration_id = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_id.dissect(buffer, index, packet, parent)

  -- Declaration Status: DeclarationStatus_enum
  index, declaration_status = euronext_optiq_dropcopygateway_sbe_v6_70.declaration_status.dissect(buffer, index, packet, parent)

  -- Price Optional: int64_t
  index, price_optional = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  -- Side: Side_enum
  index, side = euronext_optiq_dropcopygateway_sbe_v6_70.side.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Operation Type: OperationType_enum
  index, operation_type = euronext_optiq_dropcopygateway_sbe_v6_70.operation_type.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator: unsigned_char
  index, cross_order_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.dissect(buffer, index, packet, parent)

  -- Entering Counterparty: char8
  index, entering_counterparty = euronext_optiq_dropcopygateway_sbe_v6_70.entering_counterparty.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Investor Id: char16
  index, investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.investor_id.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Principal Code: char8
  index, principal_code = euronext_optiq_dropcopygateway_sbe_v6_70.principal_code.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Settlement Period: unsigned_char
  index, settlement_period = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_period.dissect(buffer, index, packet, parent)

  -- Settlement Flag: unsigned_char
  index, settlement_flag = euronext_optiq_dropcopygateway_sbe_v6_70.settlement_flag.dissect(buffer, index, packet, parent)

  -- Guarantee Flag: GuaranteeFlag_enum
  index, guarantee_flag = euronext_optiq_dropcopygateway_sbe_v6_70.guarantee_flag.dissect(buffer, index, packet, parent)

  -- Transaction Price Type: TransactionPriceType_enum
  index, transaction_price_type = euronext_optiq_dropcopygateway_sbe_v6_70.transaction_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Declaration New Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_declaration_new_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dcafqrfe Message

euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message = {}

-- Size: Dcafqrfe Message
euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size

-- Display: Dcafqrfe Message
euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dcafqrfe Message
euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Afq Reason: AFQReason_enum
  index, afq_reason = euronext_optiq_dropcopygateway_sbe_v6_70.afq_reason.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Afq Indicator: unsigned_char
  index, afq_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.afq_indicator.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dcafqrfe Message
euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dcafqrfe_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Modifiable Short Codes Group: ModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group = {}

-- Size: D C Quote Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size

-- Display: D C Quote Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, d_c_quote_message_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit D C Quote Message Modifiable Short Codes Group Index
  if d_c_quote_message_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_group_index, d_c_quote_message_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Event Client Id Short Code: int32_t
  index, event_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Event Exec W Firm Short Code: int32_t
  index, event_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, d_c_quote_message_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_message_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_message_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Modifiable Short Codes Groups: ModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups = {}

-- Calculate size of: D C Quote Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_message_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_message_modifiable_short_codes_group_count * 8

  return index
end

-- Display: D C Quote Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Message Modifiable Short Codes Group
  for d_c_quote_message_modifiable_short_codes_group_index = 1, num_in_group do
    index, d_c_quote_message_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_group.dissect(buffer, index, packet, parent, d_c_quote_message_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: D C Quote Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Non Modifiable Short Codes Group: NonModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group = {}

-- Size: D C Quote Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size

-- Display: D C Quote Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, d_c_quote_message_non_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit D C Quote Message Non Modifiable Short Codes Group Index
  if d_c_quote_message_non_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_group_index, d_c_quote_message_non_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Original Client Id Short Code: int32_t
  index, original_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Original Exec W Firm Short Code: int32_t
  index, original_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Invest Decis W Firm Short Code: int32_t
  index, original_invest_decis_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Non Exec Broker Short Code: int32_t
  index, original_non_exec_broker_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Message Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, d_c_quote_message_non_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_message_non_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_quote_message_non_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Non Modifiable Short Codes Groups: NonModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups = {}

-- Calculate size of: D C Quote Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_message_non_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_message_non_modifiable_short_codes_group_count * 16

  return index
end

-- Display: D C Quote Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Message Non Modifiable Short Codes Group
  for d_c_quote_message_non_modifiable_short_codes_group_index = 1, num_in_group do
    index, d_c_quote_message_non_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_group.dissect(buffer, index, packet, parent, d_c_quote_message_non_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: D C Quote Message Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_non_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Clearing Dataset Group: ClearingDataset

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group = {}

-- Size: D C Quote Message Clearing Dataset Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_number.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size

-- Display: D C Quote Message Clearing Dataset Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Clearing Dataset Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.fields = function(buffer, offset, packet, parent, d_c_quote_message_clearing_dataset_group_index)
  local index = offset

  -- Implicit D C Quote Message Clearing Dataset Group Index
  if d_c_quote_message_clearing_dataset_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_group_index, d_c_quote_message_clearing_dataset_group_index)
    tree.set_generated(iteration)
  end

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Client Id: char8
  index, client_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_id.dissect(buffer, index, packet, parent)

  -- Account Number: char12
  index, account_number = euronext_optiq_dropcopygateway_sbe_v6_70.account_number.dissect(buffer, index, packet, parent)

  -- Technical Origin: TechnicalOrigin_enum
  index, technical_origin = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.dissect(buffer, index, packet, parent)

  -- Open Close: Struct of 11 fields
  index, open_close = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.dissect(buffer, index, packet, parent)

  -- Clearing Instruction Optional: ClearingInstruction_enum
  index, clearing_instruction_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Message Clearing Dataset Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.dissect = function(buffer, offset, packet, parent, d_c_quote_message_clearing_dataset_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.fields(buffer, offset, packet, parent, d_c_quote_message_clearing_dataset_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.fields(buffer, offset, packet, parent, d_c_quote_message_clearing_dataset_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Clearing Dataset Groups: ClearingDataset Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups = {}

-- Calculate size of: D C Quote Message Clearing Dataset Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_message_clearing_dataset_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_message_clearing_dataset_group_count * 51

  return index
end

-- Display: D C Quote Message Clearing Dataset Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Clearing Dataset Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Message Clearing Dataset Group
  for d_c_quote_message_clearing_dataset_group_index = 1, num_in_group do
    index, d_c_quote_message_clearing_dataset_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_group.dissect(buffer, index, packet, parent, d_c_quote_message_clearing_dataset_group_index)
  end

  return index
end

-- Dissect: D C Quote Message Clearing Dataset Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_clearing_dataset_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Offer Quoterep Group: OfferQuoterep

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group = {}

-- Size: D C Quote Message Offer Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.size

-- Display: D C Quote Message Offer Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Offer Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.fields = function(buffer, offset, packet, parent, d_c_quote_message_offer_quoterep_group_index)
  local index = offset

  -- Implicit D C Quote Message Offer Quoterep Group Index
  if d_c_quote_message_offer_quoterep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_group_index, d_c_quote_message_offer_quoterep_group_index)
    tree.set_generated(iteration)
  end

  -- Offer Size: uint64_t
  index, offer_size = euronext_optiq_dropcopygateway_sbe_v6_70.offer_size.dissect(buffer, index, packet, parent)

  -- Offer Px: int64_t
  index, offer_px = euronext_optiq_dropcopygateway_sbe_v6_70.offer_px.dissect(buffer, index, packet, parent)

  -- Offer Quote Priority: uint64_t
  index, offer_quote_priority = euronext_optiq_dropcopygateway_sbe_v6_70.offer_quote_priority.dissect(buffer, index, packet, parent)

  -- Offer Order Id: uint64_t
  index, offer_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.offer_order_id.dissect(buffer, index, packet, parent)

  -- Sell Revision Flag: SellRevisionIndicator_enum
  index, sell_revision_flag = euronext_optiq_dropcopygateway_sbe_v6_70.sell_revision_flag.dissect(buffer, index, packet, parent)

  -- Offer Error Code: uint16_t
  index, offer_error_code = euronext_optiq_dropcopygateway_sbe_v6_70.offer_error_code.dissect(buffer, index, packet, parent)

  -- Offer Oe Session Id: uint64_t
  index, offer_oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.offer_oe_session_id.dissect(buffer, index, packet, parent)

  -- Rfe Answer Optional: unsigned_char
  index, rfe_answer_optional = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.dissect(buffer, index, packet, parent)

  -- Offer Leaves Quantity: uint64_t
  index, offer_leaves_quantity = euronext_optiq_dropcopygateway_sbe_v6_70.offer_leaves_quantity.dissect(buffer, index, packet, parent)

  -- Offer Previous Size: uint64_t
  index, offer_previous_size = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_size.dissect(buffer, index, packet, parent)

  -- Offer Previous Px: int64_t
  index, offer_previous_px = euronext_optiq_dropcopygateway_sbe_v6_70.offer_previous_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Message Offer Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.dissect = function(buffer, offset, packet, parent, d_c_quote_message_offer_quoterep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.fields(buffer, offset, packet, parent, d_c_quote_message_offer_quoterep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.fields(buffer, offset, packet, parent, d_c_quote_message_offer_quoterep_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Offer Quoterep Groups: OfferQuoterep Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups = {}

-- Calculate size of: D C Quote Message Offer Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_message_offer_quoterep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_message_offer_quoterep_group_count * 68

  return index
end

-- Display: D C Quote Message Offer Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Offer Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Message Offer Quoterep Group
  for d_c_quote_message_offer_quoterep_group_index = 1, num_in_group do
    index, d_c_quote_message_offer_quoterep_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_group.dissect(buffer, index, packet, parent, d_c_quote_message_offer_quoterep_group_index)
  end

  return index
end

-- Dissect: D C Quote Message Offer Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_offer_quoterep_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Bid Quoterep Group: BidQuoterep

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group = {}

-- Size: D C Quote Message Bid Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.size

-- Display: D C Quote Message Bid Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Bid Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.fields = function(buffer, offset, packet, parent, d_c_quote_message_bid_quoterep_group_index)
  local index = offset

  -- Implicit D C Quote Message Bid Quoterep Group Index
  if d_c_quote_message_bid_quoterep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_group_index, d_c_quote_message_bid_quoterep_group_index)
    tree.set_generated(iteration)
  end

  -- Bid Size: uint64_t
  index, bid_size = euronext_optiq_dropcopygateway_sbe_v6_70.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Px: int64_t
  index, bid_px = euronext_optiq_dropcopygateway_sbe_v6_70.bid_px.dissect(buffer, index, packet, parent)

  -- Bid Quote Priority: uint64_t
  index, bid_quote_priority = euronext_optiq_dropcopygateway_sbe_v6_70.bid_quote_priority.dissect(buffer, index, packet, parent)

  -- Bid Order Id: uint64_t
  index, bid_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.bid_order_id.dissect(buffer, index, packet, parent)

  -- Buy Revision Flag: BuyRevisionIndicator_enum
  index, buy_revision_flag = euronext_optiq_dropcopygateway_sbe_v6_70.buy_revision_flag.dissect(buffer, index, packet, parent)

  -- Bid Error Code: uint16_t
  index, bid_error_code = euronext_optiq_dropcopygateway_sbe_v6_70.bid_error_code.dissect(buffer, index, packet, parent)

  -- Bid Oe Session Id: uint64_t
  index, bid_oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.bid_oe_session_id.dissect(buffer, index, packet, parent)

  -- Rfe Answer Optional: unsigned_char
  index, rfe_answer_optional = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer_optional.dissect(buffer, index, packet, parent)

  -- Bid Leaves Quantity: uint64_t
  index, bid_leaves_quantity = euronext_optiq_dropcopygateway_sbe_v6_70.bid_leaves_quantity.dissect(buffer, index, packet, parent)

  -- Bid Previous Size: uint64_t
  index, bid_previous_size = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_size.dissect(buffer, index, packet, parent)

  -- Bid Previous Px: int64_t
  index, bid_previous_px = euronext_optiq_dropcopygateway_sbe_v6_70.bid_previous_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Quote Message Bid Quoterep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.dissect = function(buffer, offset, packet, parent, d_c_quote_message_bid_quoterep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.fields(buffer, offset, packet, parent, d_c_quote_message_bid_quoterep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.fields(buffer, offset, packet, parent, d_c_quote_message_bid_quoterep_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Quote Message Bid Quoterep Groups: BidQuoterep Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups = {}

-- Calculate size of: D C Quote Message Bid Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_quote_message_bid_quoterep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_quote_message_bid_quoterep_group_count * 68

  return index
end

-- Display: D C Quote Message Bid Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Quote Message Bid Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Quote Message Bid Quoterep Group
  for d_c_quote_message_bid_quoterep_group_index = 1, num_in_group do
    index, d_c_quote_message_bid_quoterep_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_group.dissect(buffer, index, packet, parent, d_c_quote_message_bid_quoterep_group_index)
  end

  return index
end

-- Dissect: D C Quote Message Bid Quoterep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_quote_message_bid_quoterep_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Instruction Optional: ExecutionInstruction_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional = {}

-- Size: Execution Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.size = 1

-- Parse: Execution Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.parse = TvbRange.le_uint

-- Display: Execution Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stp Resting Order flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Stp Resting Order"
  end
  -- Is Stp Incoming Order flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Stp Incoming Order"
  end
  -- Is Disclosed Quantity Randomization flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Disclosed Quantity Randomization"
  end
  -- Is Disabled Cancel On Disconnect Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Disabled Cancel On Disconnect Indicator"
  end
  -- Is Rfq Answer flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Rfq Answer"
  end
  -- Is Rfq Confirmation flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Rfq Confirmation"
  end
  -- Is Conditional Order flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Conditional Order"
  end
  -- Is Stp Both Orders flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Stp Both Orders"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Execution Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.bits = function(range, value, packet, parent)

  -- Stp Resting Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_resting_order, range, value)

  -- Stp Incoming Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_incoming_order, range, value)

  -- Disclosed Quantity Randomization: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disclosed_quantity_randomization, range, value)

  -- Disabled Cancel On Disconnect Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disabled_cancel_on_disconnect_indicator, range, value)

  -- Rfq Answer: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_answer, range, value)

  -- Rfq Confirmation: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_confirmation, range, value)

  -- Conditional Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.conditional_order, range, value)

  -- Stp Both Orders: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_both_orders, range, value)
end

-- Dissect: Execution Instruction Optional
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_instruction_optional, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mi Fid Indicators: MiFIDIndicators_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators = {}

-- Size: Mi Fid Indicators
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.size = 1

-- Parse: Mi Fid Indicators
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.parse = TvbRange.le_uint

-- Display: Mi Fid Indicators
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Dea Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Dea Indicator"
  end
  -- Is Investment Algo Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Investment Algo Indicator"
  end
  -- Is Execution Algo Indicator flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Execution Algo Indicator"
  end
  -- Is Commodity Derivative Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Commodity Derivative Indicator"
  end
  -- Is Deferral Indicator flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Deferral Indicator"
  end
  -- Is Frmaramplp flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Frmaramplp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mi Fid Indicators
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.bits = function(range, value, packet, parent)

  -- Dea Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dea_indicator, range, value)

  -- Investment Algo Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.investment_algo_indicator, range, value)

  -- Execution Algo Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_algo_indicator, range, value)

  -- Commodity Derivative Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.commodity_derivative_indicator, range, value)

  -- Deferral Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferral_indicator, range, value)

  -- Frmaramplp: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frmaramplp, range, value)

  -- Reserved 7 To 8: 2 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_7_to_8, range, value)
end

-- Dissect: Mi Fid Indicators
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.mi_fid_indicators, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Dc Quote Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message = {}

-- Calculate size of: Dc Quote Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.stpid.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Quote Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Quote Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacity_enum
  index, trading_capacity = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Lp Role: LPRole_enum
  index, lp_role = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role.dissect(buffer, index, packet, parent)

  -- Mi Fid Indicators: Struct of 7 fields
  index, mi_fid_indicators = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.dissect(buffer, index, packet, parent)

  -- Rfe Answer: unsigned_char
  index, rfe_answer = euronext_optiq_dropcopygateway_sbe_v6_70.rfe_answer.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Execution Instruction Optional: Struct of 8 fields
  index, execution_instruction_optional = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction_optional.dissect(buffer, index, packet, parent)

  -- Stpid: uint16_t
  index, stpid = euronext_optiq_dropcopygateway_sbe_v6_70.stpid.dissect(buffer, index, packet, parent)

  -- D C Quote Message Bid Quoterep Groups: Struct of 2 fields
  index, d_c_quote_message_bid_quoterep_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_bid_quoterep_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Message Offer Quoterep Groups: Struct of 2 fields
  index, d_c_quote_message_offer_quoterep_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_offer_quoterep_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Message Clearing Dataset Groups: Struct of 2 fields
  index, d_c_quote_message_clearing_dataset_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_clearing_dataset_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Message Non Modifiable Short Codes Groups: Struct of 2 fields
  index, d_c_quote_message_non_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_non_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  -- D C Quote Message Modifiable Short Codes Groups: Struct of 2 fields
  index, d_c_quote_message_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_quote_message_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Quote Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_quote_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Bust Notification Short Codes Details Modifiable Group: ShortCodesDetailsModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group = {}

-- Size: Trade Bust Notification Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: Trade Bust Notification Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Notification Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.fields = function(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_modifiable_group_index)
  local index = offset

  -- Implicit Trade Bust Notification Short Codes Details Modifiable Group Index
  if trade_bust_notification_short_codes_details_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_group_index, trade_bust_notification_short_codes_details_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Event Short Code Type: EventShortCodeType_enum
  index, event_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Notification Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.dissect = function(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- Trade Bust Notification Short Codes Details Modifiable Groups: ShortCodesDetailsModifiable Block

euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups = {}

-- Calculate size of: Trade Bust Notification Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local trade_bust_notification_short_codes_details_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_bust_notification_short_codes_details_modifiable_group_count * 3

  return index
end

-- Display: Trade Bust Notification Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Notification Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Trade Bust Notification Short Codes Details Modifiable Group
  for trade_bust_notification_short_codes_details_modifiable_group_index = 1, num_in_group do
    index, trade_bust_notification_short_codes_details_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_group.dissect(buffer, index, packet, parent, trade_bust_notification_short_codes_details_modifiable_group_index)
  end

  return index
end

-- Dissect: Trade Bust Notification Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Bust Notification Short Codes Details Non Modifiable Group: ShortCodesDetailsNonModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group = {}

-- Size: Trade Bust Notification Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: Trade Bust Notification Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Notification Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.fields = function(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_non_modifiable_group_index)
  local index = offset

  -- Implicit Trade Bust Notification Short Codes Details Non Modifiable Group Index
  if trade_bust_notification_short_codes_details_non_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_group_index, trade_bust_notification_short_codes_details_non_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Original Short Code Type: OriginalShortCodeType_enum
  index, original_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Notification Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.dissect = function(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_non_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_non_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, trade_bust_notification_short_codes_details_non_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- Trade Bust Notification Short Codes Details Non Modifiable Groups: ShortCodesDetailsNonModifiable
-- Block

euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups = {}

-- Calculate size of: Trade Bust Notification Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local trade_bust_notification_short_codes_details_non_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_bust_notification_short_codes_details_non_modifiable_group_count * 3

  return index
end

-- Display: Trade Bust Notification Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Notification Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Trade Bust Notification Short Codes Details Non Modifiable Group
  for trade_bust_notification_short_codes_details_non_modifiable_group_index = 1, num_in_group do
    index, trade_bust_notification_short_codes_details_non_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_group.dissect(buffer, index, packet, parent, trade_bust_notification_short_codes_details_non_modifiable_group_index)
  end

  return index
end

-- Dissect: Trade Bust Notification Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_short_codes_details_non_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Bust Notification Message: DCTradeBustNotificationMessage

euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message = {}

-- Calculate size of: Trade Bust Notification Message
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_side.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.account_number.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.account_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Bust Notification Message
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Notification Message
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Order Side: OrderSide_enum
  index, order_side = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Book In Time: uint64_t
  index, book_in_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Execution Id: uint32_t
  index, execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect(buffer, index, packet, parent)

  -- Last Shares: uint64_t
  index, last_shares = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.dissect(buffer, index, packet, parent)

  -- Last Traded Px: int64_t
  index, last_traded_px = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.dissect(buffer, index, packet, parent)

  -- Order Id: uint64_t
  index, order_id = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect(buffer, index, packet, parent)

  -- Mi Fid Indicators: Struct of 7 fields
  index, mi_fid_indicators = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.dissect(buffer, index, packet, parent)

  -- Clearing Firm Id: char8
  index, clearing_firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacity_enum
  index, trading_capacity = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity.dissect(buffer, index, packet, parent)

  -- Oegin From Member: uint64_t
  index, oegin_from_member = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member.dissect(buffer, index, packet, parent)

  -- Execution Phase: ExecutionPhase_enum
  index, execution_phase = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Struct of 8 fields
  index, trade_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier.dissect(buffer, index, packet, parent)

  -- Counterpart Firm Id: char8
  index, counterpart_firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.dissect(buffer, index, packet, parent)

  -- Order Type: OrderType_enum
  index, order_type = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.dissect(buffer, index, packet, parent)

  -- Time In Force Optional: TimeInForce_enum
  index, time_in_force_optional = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.dissect(buffer, index, packet, parent)

  -- Clearing Instruction Optional: ClearingInstruction_enum
  index, clearing_instruction_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.dissect(buffer, index, packet, parent)

  -- Technical Origin: TechnicalOrigin_enum
  index, technical_origin = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.dissect(buffer, index, packet, parent)

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  -- Account Number: char12
  index, account_number = euronext_optiq_dropcopygateway_sbe_v6_70.account_number.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_dropcopygateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  -- Lp Role Optional: LPRole_enum
  index, lp_role_optional = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.dissect(buffer, index, packet, parent)

  -- Open Close: Struct of 11 fields
  index, open_close = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.dissect(buffer, index, packet, parent)

  -- Original Invest Decis W Firm Short Code: int32_t
  index, original_invest_decis_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Non Exec Broker Short Code: int32_t
  index, original_non_exec_broker_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.dissect(buffer, index, packet, parent)

  -- Event Client Id Short Code: int32_t
  index, event_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Event Exec W Firm Short Code: int32_t
  index, event_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Client Id Short Code: int32_t
  index, original_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Original Exec W Firm Short Code: int32_t
  index, original_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  -- Lis Transaction Id: uint32_t
  index, lis_transaction_id = euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.dissect(buffer, index, packet, parent)

  -- Parent Exec Id: uint32_t
  index, parent_exec_id = euronext_optiq_dropcopygateway_sbe_v6_70.parent_exec_id.dissect(buffer, index, packet, parent)

  -- Parent Symbol Index: uint32_t
  index, parent_symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.parent_symbol_index.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  -- Parent Trade Unique Identifier: char16
  index, parent_trade_unique_identifier = euronext_optiq_dropcopygateway_sbe_v6_70.parent_trade_unique_identifier.dissect(buffer, index, packet, parent)

  -- Trade Bust Notification Short Codes Details Non Modifiable Groups: Struct of 2 fields
  index, trade_bust_notification_short_codes_details_non_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_non_modifiable_groups.dissect(buffer, index, packet, parent)

  -- Trade Bust Notification Short Codes Details Modifiable Groups: Struct of 2 fields
  index, trade_bust_notification_short_codes_details_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_short_codes_details_modifiable_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Notification Message
euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trade_bust_notification_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Static Collars Message Static Collarsrep Group: StaticCollarsrep

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group = {}

-- Size: D C Static Collars Message Static Collarsrep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.update_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price.size

-- Display: D C Static Collars Message Static Collarsrep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Static Collars Message Static Collarsrep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.fields = function(buffer, offset, packet, parent, d_c_static_collars_message_static_collarsrep_group_index)
  local index = offset

  -- Implicit D C Static Collars Message Static Collarsrep Group Index
  if d_c_static_collars_message_static_collarsrep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_group_index, d_c_static_collars_message_static_collarsrep_group_index)
    tree.set_generated(iteration)
  end

  -- Update Type: MarketDataUpdateType_enum
  index, update_type = euronext_optiq_dropcopygateway_sbe_v6_70.update_type.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_dropcopygateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Static Collars Message Static Collarsrep Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.dissect = function(buffer, offset, packet, parent, d_c_static_collars_message_static_collarsrep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.fields(buffer, offset, packet, parent, d_c_static_collars_message_static_collarsrep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.fields(buffer, offset, packet, parent, d_c_static_collars_message_static_collarsrep_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Static Collars Message Static Collarsrep Groups: StaticCollarsrep Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups = {}

-- Calculate size of: D C Static Collars Message Static Collarsrep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_static_collars_message_static_collarsrep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_static_collars_message_static_collarsrep_group_count * 9

  return index
end

-- Display: D C Static Collars Message Static Collarsrep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Static Collars Message Static Collarsrep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Static Collars Message Static Collarsrep Group
  for d_c_static_collars_message_static_collarsrep_group_index = 1, num_in_group do
    index, d_c_static_collars_message_static_collarsrep_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_group.dissect(buffer, index, packet, parent, d_c_static_collars_message_static_collarsrep_group_index)
  end

  return index
end

-- Dissect: D C Static Collars Message Static Collarsrep Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_static_collars_message_static_collarsrep_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Static Collars Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message = {}

-- Calculate size of: Dc Static Collars Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Static Collars Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Static Collars Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- D C Static Collars Message Static Collarsrep Groups: Struct of 2 fields
  index, d_c_static_collars_message_static_collarsrep_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_static_collars_message_static_collarsrep_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Static Collars Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_static_collars_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Short Trade Cancellation Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message = {}

-- Size: Dc Short Trade Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size

-- Display: Dc Short Trade Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Trade Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Execution Id: uint32_t
  index, execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Last Traded Px: int64_t
  index, last_traded_px = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px.dissect(buffer, index, packet, parent)

  -- Last Shares: uint64_t
  index, last_shares = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Trade Cancellation Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_trade_cancellation_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Short Order Reject Message Short Codes Details Modifiable Group: ShortCodesDetailsModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group = {}

-- Size: D C Short Order Reject Message Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: D C Short Order Reject Message Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Order Reject Message Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.fields = function(buffer, offset, packet, parent, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
  local index = offset

  -- Implicit D C Short Order Reject Message Short Codes Details Modifiable Group Index
  if d_c_short_order_reject_message_short_codes_details_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_group_index, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Event Short Code Type: EventShortCodeType_enum
  index, event_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Short Order Reject Message Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.dissect = function(buffer, offset, packet, parent, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Short Order Reject Message Short Codes Details Modifiable Groups: ShortCodesDetailsModifiable
-- Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups = {}

-- Calculate size of: D C Short Order Reject Message Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_short_order_reject_message_short_codes_details_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_short_order_reject_message_short_codes_details_modifiable_group_count * 3

  return index
end

-- Display: D C Short Order Reject Message Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Order Reject Message Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Short Order Reject Message Short Codes Details Modifiable Group
  for d_c_short_order_reject_message_short_codes_details_modifiable_group_index = 1, num_in_group do
    index, d_c_short_order_reject_message_short_codes_details_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_group.dissect(buffer, index, packet, parent, d_c_short_order_reject_message_short_codes_details_modifiable_group_index)
  end

  return index
end

-- Dissect: D C Short Order Reject Message Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_short_codes_details_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- D C Short Order Reject Message Modifiable Short Codes Group: ModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group = {}

-- Size: D C Short Order Reject Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size

-- Display: D C Short Order Reject Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Order Reject Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, d_c_short_order_reject_message_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit D C Short Order Reject Message Modifiable Short Codes Group Index
  if d_c_short_order_reject_message_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_group_index, d_c_short_order_reject_message_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Event Client Id Short Code: int32_t
  index, event_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Event Exec W Firm Short Code: int32_t
  index, event_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: D C Short Order Reject Message Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, d_c_short_order_reject_message_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_short_order_reject_message_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.fields(buffer, offset, packet, parent, d_c_short_order_reject_message_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- D C Short Order Reject Message Modifiable Short Codes Groups: ModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups = {}

-- Calculate size of: D C Short Order Reject Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local d_c_short_order_reject_message_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + d_c_short_order_reject_message_modifiable_short_codes_group_count * 8

  return index
end

-- Display: D C Short Order Reject Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: D C Short Order Reject Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: D C Short Order Reject Message Modifiable Short Codes Group
  for d_c_short_order_reject_message_modifiable_short_codes_group_index = 1, num_in_group do
    index, d_c_short_order_reject_message_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_group.dissect(buffer, index, packet, parent, d_c_short_order_reject_message_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: D C Short Order Reject Message Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.d_c_short_order_reject_message_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mi Fid Indicators Optional: MiFIDIndicators_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional = {}

-- Size: Mi Fid Indicators Optional
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.size = 1

-- Parse: Mi Fid Indicators Optional
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.parse = TvbRange.le_uint

-- Display: Mi Fid Indicators Optional
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Dea Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Dea Indicator"
  end
  -- Is Investment Algo Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Investment Algo Indicator"
  end
  -- Is Execution Algo Indicator flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Execution Algo Indicator"
  end
  -- Is Commodity Derivative Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Commodity Derivative Indicator"
  end
  -- Is Deferral Indicator flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Deferral Indicator"
  end
  -- Is Frmaramplp flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Frmaramplp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mi Fid Indicators Optional
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.bits = function(range, value, packet, parent)

  -- Dea Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dea_indicator, range, value)

  -- Investment Algo Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.investment_algo_indicator, range, value)

  -- Execution Algo Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_algo_indicator, range, value)

  -- Commodity Derivative Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.commodity_derivative_indicator, range, value)

  -- Deferral Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.deferral_indicator, range, value)

  -- Frmaramplp: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frmaramplp, range, value)

  -- Reserved 7 To 8: 2 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_7_to_8, range, value)
end

-- Dissect: Mi Fid Indicators Optional
euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.mi_fid_indicators_optional, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Dc Short Order Reject Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message = {}

-- Calculate size of: Dc Short Order Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_in.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.error_code.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.size(buffer, offset + index)

  return index
end

-- Display: Dc Short Order Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Short Order Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Order Event Type: OrderEventType_enum
  index, order_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.dissect(buffer, index, packet, parent)

  -- Book In: uint64_t
  index, book_in = euronext_optiq_dropcopygateway_sbe_v6_70.book_in.dissect(buffer, index, packet, parent)

  -- Book Out Time: uint64_t
  index, book_out_time = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time.dissect(buffer, index, packet, parent)

  -- Client Order Id: int64_t
  index, client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Oegin From Member Optional: uint64_t
  index, oegin_from_member_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me: uint64_t
  index, oegout_time_to_me = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me.dissect(buffer, index, packet, parent)

  -- Order Id: uint64_t
  index, order_id = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Breached Collar Price: int64_t
  index, breached_collar_price = euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.dissect(buffer, index, packet, parent)

  -- Collar Rej Type: CollarRejectionType_enum
  index, collar_rej_type = euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.dissect(buffer, index, packet, parent)

  -- Rejected Message: unsigned_char
  index, rejected_message = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.dissect(buffer, index, packet, parent)

  -- Error Code: uint16_t
  index, error_code = euronext_optiq_dropcopygateway_sbe_v6_70.error_code.dissect(buffer, index, packet, parent)

  -- Mi Fid Indicators Optional: Struct of 7 fields
  index, mi_fid_indicators_optional = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators_optional.dissect(buffer, index, packet, parent)

  -- Oe Session Id Optional: uint64_t
  index, oe_session_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id_optional.dissect(buffer, index, packet, parent)

  -- Order Side Optional: OrderSide_enum
  index, order_side_optional = euronext_optiq_dropcopygateway_sbe_v6_70.order_side_optional.dissect(buffer, index, packet, parent)

  -- Time In Force Optional: TimeInForce_enum
  index, time_in_force_optional = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force_optional.dissect(buffer, index, packet, parent)

  -- Rejection Origin: RejectionOrigin_enum
  index, rejection_origin = euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.dissect(buffer, index, packet, parent)

  -- D C Short Order Reject Message Modifiable Short Codes Groups: Struct of 2 fields
  index, d_c_short_order_reject_message_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  -- D C Short Order Reject Message Short Codes Details Modifiable Groups: Struct of 2 fields
  index, d_c_short_order_reject_message_short_codes_details_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.d_c_short_order_reject_message_short_codes_details_modifiable_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Short Order Reject Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_short_order_reject_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Short Codes Details Modifiable Group: ShortCodesDetailsModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group = {}

-- Size: Long Order Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: Long Order Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.fields = function(buffer, offset, packet, parent, long_order_short_codes_details_modifiable_group_index)
  local index = offset

  -- Implicit Long Order Short Codes Details Modifiable Group Index
  if long_order_short_codes_details_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_group_index, long_order_short_codes_details_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Event Short Code Type: EventShortCodeType_enum
  index, event_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.event_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Short Codes Details Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.dissect = function(buffer, offset, packet, parent, long_order_short_codes_details_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, long_order_short_codes_details_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.fields(buffer, offset, packet, parent, long_order_short_codes_details_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Short Codes Details Modifiable Groups: ShortCodesDetailsModifiable Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups = {}

-- Calculate size of: Long Order Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_short_codes_details_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_short_codes_details_modifiable_group_count * 3

  return index
end

-- Display: Long Order Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Short Codes Details Modifiable Group
  for long_order_short_codes_details_modifiable_group_index = 1, num_in_group do
    index, long_order_short_codes_details_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_group.dissect(buffer, index, packet, parent, long_order_short_codes_details_modifiable_group_index)
  end

  return index
end

-- Dissect: Long Order Short Codes Details Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Short Codes Details Non Modifiable Group: ShortCodesDetailsNonModifiable

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group = {}

-- Size: Long Order Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.size

-- Display: Long Order Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.fields = function(buffer, offset, packet, parent, long_order_short_codes_details_non_modifiable_group_index)
  local index = offset

  -- Implicit Long Order Short Codes Details Non Modifiable Group Index
  if long_order_short_codes_details_non_modifiable_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_group_index, long_order_short_codes_details_non_modifiable_group_index)
    tree.set_generated(iteration)
  end

  -- Original Short Code Type: OriginalShortCodeType_enum
  index, original_short_code_type = euronext_optiq_dropcopygateway_sbe_v6_70.original_short_code_type.dissect(buffer, index, packet, parent)

  -- Short Code Role: ShortCodeRole_enum
  index, short_code_role = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role.dissect(buffer, index, packet, parent)

  -- Short Code Role Qualifier: ShortCodeRoleQualifier_enum
  index, short_code_role_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.short_code_role_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Short Codes Details Non Modifiable Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.dissect = function(buffer, offset, packet, parent, long_order_short_codes_details_non_modifiable_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, long_order_short_codes_details_non_modifiable_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.fields(buffer, offset, packet, parent, long_order_short_codes_details_non_modifiable_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Short Codes Details Non Modifiable Groups: ShortCodesDetailsNonModifiable Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups = {}

-- Calculate size of: Long Order Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_short_codes_details_non_modifiable_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_short_codes_details_non_modifiable_group_count * 3

  return index
end

-- Display: Long Order Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Short Codes Details Non Modifiable Group
  for long_order_short_codes_details_non_modifiable_group_index = 1, num_in_group do
    index, long_order_short_codes_details_non_modifiable_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_group.dissect(buffer, index, packet, parent, long_order_short_codes_details_non_modifiable_group_index)
  end

  return index
end

-- Dissect: Long Order Short Codes Details Non Modifiable Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_short_codes_details_non_modifiable_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Additional Infos Group: AdditionalInfos

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group = {}

-- Size: Long Order Additional Infos Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.size

-- Display: Long Order Additional Infos Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Additional Infos Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.fields = function(buffer, offset, packet, parent, long_order_additional_infos_group_index)
  local index = offset

  -- Implicit Long Order Additional Infos Group Index
  if long_order_additional_infos_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_group_index, long_order_additional_infos_group_index)
    tree.set_generated(iteration)
  end

  -- Long Client Id: char16
  index, long_client_id = euronext_optiq_dropcopygateway_sbe_v6_70.long_client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Additional Infos Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.dissect = function(buffer, offset, packet, parent, long_order_additional_infos_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.fields(buffer, offset, packet, parent, long_order_additional_infos_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.fields(buffer, offset, packet, parent, long_order_additional_infos_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Additional Infos Groups: AdditionalInfos Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups = {}

-- Calculate size of: Long Order Additional Infos Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_additional_infos_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_additional_infos_group_count * 16

  return index
end

-- Display: Long Order Additional Infos Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Additional Infos Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Additional Infos Group
  for long_order_additional_infos_group_index = 1, num_in_group do
    index, long_order_additional_infos_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_group.dissect(buffer, index, packet, parent, long_order_additional_infos_group_index)
  end

  return index
end

-- Dissect: Long Order Additional Infos Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_additional_infos_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Optional Fields Derivatives Group: OptionalFieldsDerivatives

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group = {}

-- Size: Long Order Optional Fields Derivatives Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.size

-- Display: Long Order Optional Fields Derivatives Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Optional Fields Derivatives Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.fields = function(buffer, offset, packet, parent, long_order_optional_fields_derivatives_group_index)
  local index = offset

  -- Implicit Long Order Optional Fields Derivatives Group Index
  if long_order_optional_fields_derivatives_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_group_index, long_order_optional_fields_derivatives_group_index)
    tree.set_generated(iteration)
  end

  -- Evaluated Price: int64_t
  index, evaluated_price = euronext_optiq_dropcopygateway_sbe_v6_70.evaluated_price.dissect(buffer, index, packet, parent)

  -- Message Price Notation: MessagePriceNotation_enum
  index, message_price_notation = euronext_optiq_dropcopygateway_sbe_v6_70.message_price_notation.dissect(buffer, index, packet, parent)

  -- Final Symbol Index: uint32_t
  index, final_symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.final_symbol_index.dissect(buffer, index, packet, parent)

  -- Final Execution Id: uint32_t
  index, final_execution_id = euronext_optiq_dropcopygateway_sbe_v6_70.final_execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Optional Fields Derivatives Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.dissect = function(buffer, offset, packet, parent, long_order_optional_fields_derivatives_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.fields(buffer, offset, packet, parent, long_order_optional_fields_derivatives_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.fields(buffer, offset, packet, parent, long_order_optional_fields_derivatives_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Optional Fields Derivatives Groups: OptionalFieldsDerivatives Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups = {}

-- Calculate size of: Long Order Optional Fields Derivatives Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_optional_fields_derivatives_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_optional_fields_derivatives_group_count * 17

  return index
end

-- Display: Long Order Optional Fields Derivatives Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Optional Fields Derivatives Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Optional Fields Derivatives Group
  for long_order_optional_fields_derivatives_group_index = 1, num_in_group do
    index, long_order_optional_fields_derivatives_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_group.dissect(buffer, index, packet, parent, long_order_optional_fields_derivatives_group_index)
  end

  return index
end

-- Dissect: Long Order Optional Fields Derivatives Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_derivatives_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Strategy Fields Group: StrategyFields

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group = {}

-- Size: Long Order Strategy Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size

-- Display: Long Order Strategy Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Strategy Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.fields = function(buffer, offset, packet, parent, long_order_strategy_fields_group_index)
  local index = offset

  -- Implicit Long Order Strategy Fields Group Index
  if long_order_strategy_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_group_index, long_order_strategy_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Last Px: int64_t
  index, leg_last_px = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_px.dissect(buffer, index, packet, parent)

  -- Leg Last Qty: uint64_t
  index, leg_last_qty = euronext_optiq_dropcopygateway_sbe_v6_70.leg_last_qty.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: uint32_t
  index, leg_instrument_id = euronext_optiq_dropcopygateway_sbe_v6_70.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Side: LegSide_enum
  index, leg_side = euronext_optiq_dropcopygateway_sbe_v6_70.leg_side.dissect(buffer, index, packet, parent)

  -- Execution Id Optional: uint32_t
  index, execution_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Strategy Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.dissect = function(buffer, offset, packet, parent, long_order_strategy_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.fields(buffer, offset, packet, parent, long_order_strategy_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.fields(buffer, offset, packet, parent, long_order_strategy_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Strategy Fields Groups: StrategyFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups = {}

-- Calculate size of: Long Order Strategy Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_strategy_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_strategy_fields_group_count * 41

  return index
end

-- Display: Long Order Strategy Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Strategy Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Strategy Fields Group
  for long_order_strategy_fields_group_index = 1, num_in_group do
    index, long_order_strategy_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_group.dissect(buffer, index, packet, parent, long_order_strategy_fields_group_index)
  end

  return index
end

-- Dissect: Long Order Strategy Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_strategy_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Extended Clearing Account Group: ExtendedClearingAccount

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group = {}

-- Size: Long Order Extended Clearing Account Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.size

-- Display: Long Order Extended Clearing Account Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Extended Clearing Account Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.fields = function(buffer, offset, packet, parent, long_order_extended_clearing_account_group_index)
  local index = offset

  -- Implicit Long Order Extended Clearing Account Group Index
  if long_order_extended_clearing_account_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_group_index, long_order_extended_clearing_account_group_index)
    tree.set_generated(iteration)
  end

  -- Clearing Account: char16
  index, clearing_account = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Extended Clearing Account Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.dissect = function(buffer, offset, packet, parent, long_order_extended_clearing_account_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.fields(buffer, offset, packet, parent, long_order_extended_clearing_account_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.fields(buffer, offset, packet, parent, long_order_extended_clearing_account_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Extended Clearing Account Groups: ExtendedClearingAccount Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups = {}

-- Calculate size of: Long Order Extended Clearing Account Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_extended_clearing_account_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_extended_clearing_account_group_count * 16

  return index
end

-- Display: Long Order Extended Clearing Account Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Extended Clearing Account Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Extended Clearing Account Group
  for long_order_extended_clearing_account_group_index = 1, num_in_group do
    index, long_order_extended_clearing_account_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_group.dissect(buffer, index, packet, parent, long_order_extended_clearing_account_group_index)
  end

  return index
end

-- Dissect: Long Order Extended Clearing Account Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_extended_clearing_account_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Commercial Investor Field Group: NonModifiableCommercialInvestorField

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group = {}

-- Size: Long Order Non Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.size

-- Display: Long Order Non Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.fields = function(buffer, offset, packet, parent, long_order_non_modifiable_commercial_investor_field_group_index)
  local index = offset

  -- Implicit Long Order Non Modifiable Commercial Investor Field Group Index
  if long_order_non_modifiable_commercial_investor_field_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_group_index, long_order_non_modifiable_commercial_investor_field_group_index)
    tree.set_generated(iteration)
  end

  -- Original Investor Id: char16
  index, original_investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.original_investor_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Non Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.dissect = function(buffer, offset, packet, parent, long_order_non_modifiable_commercial_investor_field_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_commercial_investor_field_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_commercial_investor_field_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Commercial Investor Field Groups: NonModifiableCommercialInvestorField
-- Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups = {}

-- Calculate size of: Long Order Non Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_non_modifiable_commercial_investor_field_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_non_modifiable_commercial_investor_field_group_count * 16

  return index
end

-- Display: Long Order Non Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Non Modifiable Commercial Investor Field Group
  for long_order_non_modifiable_commercial_investor_field_group_index = 1, num_in_group do
    index, long_order_non_modifiable_commercial_investor_field_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_group.dissect(buffer, index, packet, parent, long_order_non_modifiable_commercial_investor_field_group_index)
  end

  return index
end

-- Dissect: Long Order Non Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_commercial_investor_field_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Modifiable Commercial Investor Field Group: ModifiableCommercialInvestorField

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group = {}

-- Size: Long Order Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.size

-- Display: Long Order Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.fields = function(buffer, offset, packet, parent, long_order_modifiable_commercial_investor_field_group_index)
  local index = offset

  -- Implicit Long Order Modifiable Commercial Investor Field Group Index
  if long_order_modifiable_commercial_investor_field_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_group_index, long_order_modifiable_commercial_investor_field_group_index)
    tree.set_generated(iteration)
  end

  -- Event Investor Id: char16
  index, event_investor_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_investor_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Modifiable Commercial Investor Field Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.dissect = function(buffer, offset, packet, parent, long_order_modifiable_commercial_investor_field_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.fields(buffer, offset, packet, parent, long_order_modifiable_commercial_investor_field_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.fields(buffer, offset, packet, parent, long_order_modifiable_commercial_investor_field_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Modifiable Commercial Investor Field Groups: ModifiableCommercialInvestorField Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups = {}

-- Calculate size of: Long Order Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_modifiable_commercial_investor_field_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_modifiable_commercial_investor_field_group_count * 16

  return index
end

-- Display: Long Order Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Modifiable Commercial Investor Field Group
  for long_order_modifiable_commercial_investor_field_group_index = 1, num_in_group do
    index, long_order_modifiable_commercial_investor_field_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_group.dissect(buffer, index, packet, parent, long_order_modifiable_commercial_investor_field_group_index)
  end

  return index
end

-- Dissect: Long Order Modifiable Commercial Investor Field Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_commercial_investor_field_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Commercial Fields Group: CommercialFields

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group = {}

-- Size: Long Order Commercial Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.size

-- Display: Long Order Commercial Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Commercial Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.fields = function(buffer, offset, packet, parent, long_order_commercial_fields_group_index)
  local index = offset

  -- Implicit Long Order Commercial Fields Group Index
  if long_order_commercial_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_group_index, long_order_commercial_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Market Phase Flag: MarketPhaseFlag_enum
  index, market_phase_flag = euronext_optiq_dropcopygateway_sbe_v6_70.market_phase_flag.dissect(buffer, index, packet, parent)

  -- Margin Trading Flag: MarginTradingFlag_enum
  index, margin_trading_flag = euronext_optiq_dropcopygateway_sbe_v6_70.margin_trading_flag.dissect(buffer, index, packet, parent)

  -- Access Flag: unsigned_char
  index, access_flag = euronext_optiq_dropcopygateway_sbe_v6_70.access_flag.dissect(buffer, index, packet, parent)

  -- Trader Id: char16
  index, trader_id = euronext_optiq_dropcopygateway_sbe_v6_70.trader_id.dissect(buffer, index, packet, parent)

  -- Sender Location Id: char11
  index, sender_location_id = euronext_optiq_dropcopygateway_sbe_v6_70.sender_location_id.dissect(buffer, index, packet, parent)

  -- Desk Id: char11
  index, desk_id = euronext_optiq_dropcopygateway_sbe_v6_70.desk_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Commercial Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.dissect = function(buffer, offset, packet, parent, long_order_commercial_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.fields(buffer, offset, packet, parent, long_order_commercial_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.fields(buffer, offset, packet, parent, long_order_commercial_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Commercial Fields Groups: CommercialFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups = {}

-- Calculate size of: Long Order Commercial Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_commercial_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_commercial_fields_group_count * 41

  return index
end

-- Display: Long Order Commercial Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Commercial Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Commercial Fields Group
  for long_order_commercial_fields_group_index = 1, num_in_group do
    index, long_order_commercial_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_group.dissect(buffer, index, packet, parent, long_order_commercial_fields_group_index)
  end

  return index
end

-- Dissect: Long Order Commercial Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_commercial_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Modifiable Short Codes Group: ModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group = {}

-- Size: Long Order Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.size

-- Display: Long Order Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, long_order_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit Long Order Modifiable Short Codes Group Index
  if long_order_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_group_index, long_order_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Event Client Id Short Code: int32_t
  index, event_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Event Exec W Firm Short Code: int32_t
  index, event_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.event_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, long_order_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.fields(buffer, offset, packet, parent, long_order_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.fields(buffer, offset, packet, parent, long_order_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Modifiable Short Codes Groups: ModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups = {}

-- Calculate size of: Long Order Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_modifiable_short_codes_group_count * 8

  return index
end

-- Display: Long Order Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Modifiable Short Codes Group
  for long_order_modifiable_short_codes_group_index = 1, num_in_group do
    index, long_order_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_group.dissect(buffer, index, packet, parent, long_order_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: Long Order Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Short Codes Group: NonModifiableShortCodes

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group = {}

-- Size: Long Order Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.size

-- Display: Long Order Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.fields = function(buffer, offset, packet, parent, long_order_non_modifiable_short_codes_group_index)
  local index = offset

  -- Implicit Long Order Non Modifiable Short Codes Group Index
  if long_order_non_modifiable_short_codes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_group_index, long_order_non_modifiable_short_codes_group_index)
    tree.set_generated(iteration)
  end

  -- Original Client Id Short Code: int32_t
  index, original_client_id_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_client_id_short_code.dissect(buffer, index, packet, parent)

  -- Original Exec W Firm Short Code: int32_t
  index, original_exec_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_exec_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Invest Decis W Firm Short Code: int32_t
  index, original_invest_decis_w_firm_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_invest_decis_w_firm_short_code.dissect(buffer, index, packet, parent)

  -- Original Non Exec Broker Short Code: int32_t
  index, original_non_exec_broker_short_code = euronext_optiq_dropcopygateway_sbe_v6_70.original_non_exec_broker_short_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Non Modifiable Short Codes Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.dissect = function(buffer, offset, packet, parent, long_order_non_modifiable_short_codes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_short_codes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_short_codes_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Short Codes Groups: NonModifiableShortCodes Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups = {}

-- Calculate size of: Long Order Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_non_modifiable_short_codes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_non_modifiable_short_codes_group_count * 16

  return index
end

-- Display: Long Order Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Non Modifiable Short Codes Group
  for long_order_non_modifiable_short_codes_group_index = 1, num_in_group do
    index, long_order_non_modifiable_short_codes_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_group.dissect(buffer, index, packet, parent, long_order_non_modifiable_short_codes_group_index)
  end

  return index
end

-- Dissect: Long Order Non Modifiable Short Codes Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_short_codes_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Opt Fields Group: NonModifiableOptFields

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group = {}

-- Size: Long Order Non Modifiable Opt Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.size

-- Display: Long Order Non Modifiable Opt Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Opt Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.fields = function(buffer, offset, packet, parent, long_order_non_modifiable_opt_fields_group_index)
  local index = offset

  -- Implicit Long Order Non Modifiable Opt Fields Group Index
  if long_order_non_modifiable_opt_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_group_index, long_order_non_modifiable_opt_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Trading Capacity Optional: TradingCapacity_enum
  index, trading_capacity_optional = euronext_optiq_dropcopygateway_sbe_v6_70.trading_capacity_optional.dissect(buffer, index, packet, parent)

  -- Minimum Order Quantity: uint64_t
  index, minimum_order_quantity = euronext_optiq_dropcopygateway_sbe_v6_70.minimum_order_quantity.dissect(buffer, index, packet, parent)

  -- Account Type Cross: AccountTypeCross_enum
  index, account_type_cross = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_cross.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Non Modifiable Opt Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.dissect = function(buffer, offset, packet, parent, long_order_non_modifiable_opt_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_opt_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.fields(buffer, offset, packet, parent, long_order_non_modifiable_opt_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Non Modifiable Opt Fields Groups: NonModifiableOptFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups = {}

-- Calculate size of: Long Order Non Modifiable Opt Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_non_modifiable_opt_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_non_modifiable_opt_fields_group_count * 10

  return index
end

-- Display: Long Order Non Modifiable Opt Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Non Modifiable Opt Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Non Modifiable Opt Fields Group
  for long_order_non_modifiable_opt_fields_group_index = 1, num_in_group do
    index, long_order_non_modifiable_opt_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_group.dissect(buffer, index, packet, parent, long_order_non_modifiable_opt_fields_group_index)
  end

  return index
end

-- Dissect: Long Order Non Modifiable Opt Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_non_modifiable_opt_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Clearing Fields Group: ClearingFields

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group = {}

-- Size: Long Order Clearing Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.client_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.account_number.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.open_close.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.size

-- Display: Long Order Clearing Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Clearing Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.fields = function(buffer, offset, packet, parent, long_order_clearing_fields_group_index)
  local index = offset

  -- Implicit Long Order Clearing Fields Group Index
  if long_order_clearing_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_group_index, long_order_clearing_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Clearing Firm Id Optional: char8
  index, clearing_firm_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_firm_id_optional.dissect(buffer, index, packet, parent)

  -- Client Id: char8
  index, client_id = euronext_optiq_dropcopygateway_sbe_v6_70.client_id.dissect(buffer, index, packet, parent)

  -- Account Number: char12
  index, account_number = euronext_optiq_dropcopygateway_sbe_v6_70.account_number.dissect(buffer, index, packet, parent)

  -- Technical Origin: TechnicalOrigin_enum
  index, technical_origin = euronext_optiq_dropcopygateway_sbe_v6_70.technical_origin.dissect(buffer, index, packet, parent)

  -- Open Close: Struct of 11 fields
  index, open_close = euronext_optiq_dropcopygateway_sbe_v6_70.open_close.dissect(buffer, index, packet, parent)

  -- Clearing Instruction Optional: ClearingInstruction_enum
  index, clearing_instruction_optional = euronext_optiq_dropcopygateway_sbe_v6_70.clearing_instruction_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Clearing Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.dissect = function(buffer, offset, packet, parent, long_order_clearing_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.fields(buffer, offset, packet, parent, long_order_clearing_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.fields(buffer, offset, packet, parent, long_order_clearing_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Clearing Fields Groups: ClearingFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups = {}

-- Calculate size of: Long Order Clearing Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_clearing_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_clearing_fields_group_count * 33

  return index
end

-- Display: Long Order Clearing Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Clearing Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Clearing Fields Group
  for long_order_clearing_fields_group_index = 1, num_in_group do
    index, long_order_clearing_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_group.dissect(buffer, index, packet, parent, long_order_clearing_fields_group_index)
  end

  return index
end

-- Dissect: Long Order Clearing Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_clearing_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Session: TradingSessionValidity_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.trading_session = {}

-- Size: Trading Session
euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.size = 1

-- Parse: Trading Session
euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.parse = TvbRange.le_uint

-- Display: Trading Session
euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Session 1 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Session 1"
  end
  -- Is Session 2 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Session 2"
  end
  -- Is Session 3 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Session 3"
  end
  -- Is Session 4 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Session 4"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trading Session
euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.bits = function(range, value, packet, parent)

  -- Unused Bit 1: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.unused_bit_1, range, value)

  -- Session 1: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_1, range, value)

  -- Session 2: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_2, range, value)

  -- Session 3: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_3, range, value)

  -- Session 4: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.session_4, range, value)

  -- Reserved 6 To 8: 3 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_6_to_8, range, value)
end

-- Dissect: Trading Session
euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_session, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Order Optional Fields Group: OptionalFields

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group = {}

-- Size: Long Order Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.size

-- Display: Long Order Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.fields = function(buffer, offset, packet, parent, long_order_optional_fields_group_index)
  local index = offset

  -- Implicit Long Order Optional Fields Group Index
  if long_order_optional_fields_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_group_index, long_order_optional_fields_group_index)
    tree.set_generated(iteration)
  end

  -- Stop Px: int64_t
  index, stop_px = euronext_optiq_dropcopygateway_sbe_v6_70.stop_px.dissect(buffer, index, packet, parent)

  -- Peg Offset: int8_t
  index, peg_offset = euronext_optiq_dropcopygateway_sbe_v6_70.peg_offset.dissect(buffer, index, packet, parent)

  -- Undisclosed Price: int64_t
  index, undisclosed_price = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_price.dissect(buffer, index, packet, parent)

  -- Disclosed Qty: uint64_t
  index, disclosed_qty = euronext_optiq_dropcopygateway_sbe_v6_70.disclosed_qty.dissect(buffer, index, packet, parent)

  -- Order Expiration Time: uint32_t
  index, order_expiration_time = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_time.dissect(buffer, index, packet, parent)

  -- Order Expiration Date: uint16_t
  index, order_expiration_date = euronext_optiq_dropcopygateway_sbe_v6_70.order_expiration_date.dissect(buffer, index, packet, parent)

  -- Trading Session: Struct of 6 fields
  index, trading_session = euronext_optiq_dropcopygateway_sbe_v6_70.trading_session.dissect(buffer, index, packet, parent)

  -- Stop Triggered Time In Force: TriggeredStopTimeInForce_enum
  index, stop_triggered_time_in_force = euronext_optiq_dropcopygateway_sbe_v6_70.stop_triggered_time_in_force.dissect(buffer, index, packet, parent)

  -- Undisclosed Iceberg Type: UndisclosedIcebergType_enum
  index, undisclosed_iceberg_type = euronext_optiq_dropcopygateway_sbe_v6_70.undisclosed_iceberg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Optional Fields Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.dissect = function(buffer, offset, packet, parent, long_order_optional_fields_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.fields(buffer, offset, packet, parent, long_order_optional_fields_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.fields(buffer, offset, packet, parent, long_order_optional_fields_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Optional Fields Groups: OptionalFields Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups = {}

-- Calculate size of: Long Order Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_optional_fields_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_optional_fields_group_count * 34

  return index
end

-- Display: Long Order Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Optional Fields Group
  for long_order_optional_fields_group_index = 1, num_in_group do
    index, long_order_optional_fields_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_group.dissect(buffer, index, packet, parent, long_order_optional_fields_group_index)
  end

  return index
end

-- Dissect: Long Order Optional Fields Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_optional_fields_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Free Text Section Group: FreeTextSection

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group = {}

-- Size: Long Order Free Text Section Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.free_text.size

-- Display: Long Order Free Text Section Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Free Text Section Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.fields = function(buffer, offset, packet, parent, long_order_free_text_section_group_index)
  local index = offset

  -- Implicit Long Order Free Text Section Group Index
  if long_order_free_text_section_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_group_index, long_order_free_text_section_group_index)
    tree.set_generated(iteration)
  end

  -- Free Text: char18
  index, free_text = euronext_optiq_dropcopygateway_sbe_v6_70.free_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Free Text Section Group
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.dissect = function(buffer, offset, packet, parent, long_order_free_text_section_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_group, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.fields(buffer, offset, packet, parent, long_order_free_text_section_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.fields(buffer, offset, packet, parent, long_order_free_text_section_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Free Text Section Groups: FreeTextSection Block

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups = {}

-- Calculate size of: Long Order Free Text Section Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_free_text_section_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_free_text_section_group_count * 18

  return index
end

-- Display: Long Order Free Text Section Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Free Text Section Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_dropcopygateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Free Text Section Group
  for long_order_free_text_section_group_index = 1, num_in_group do
    index, long_order_free_text_section_group = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_group.dissect(buffer, index, packet, parent, long_order_free_text_section_group_index)
  end

  return index
end

-- Dissect: Long Order Free Text Section Groups
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_free_text_section_groups, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Qualifiers Extension: OrderQualifiersExtension_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension = {}

-- Size: Order Qualifiers Extension
euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.size = 2

-- Parse: Order Qualifiers Extension
euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.parse = TvbRange.le_uint

-- Display: Order Qualifiers Extension
euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Plp Queued flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Plp Queued"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Qualifiers Extension
euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.bits = function(range, value, packet, parent)

  -- Plp Queued: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.plp_queued, range, value)

  -- Reserved 2 To 16: 15 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_2_to_16, range, value)
end

-- Dissect: Order Qualifiers Extension
euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.order_qualifiers_extension, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Execution Instruction: ExecutionInstruction_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction = {}

-- Size: Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.size = 1

-- Parse: Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.parse = TvbRange.le_uint

-- Display: Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stp Resting Order flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Stp Resting Order"
  end
  -- Is Stp Incoming Order flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Stp Incoming Order"
  end
  -- Is Disclosed Quantity Randomization flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Disclosed Quantity Randomization"
  end
  -- Is Disabled Cancel On Disconnect Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Disabled Cancel On Disconnect Indicator"
  end
  -- Is Rfq Answer flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Rfq Answer"
  end
  -- Is Rfq Confirmation flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Rfq Confirmation"
  end
  -- Is Conditional Order flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Conditional Order"
  end
  -- Is Stp Both Orders flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Stp Both Orders"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.bits = function(range, value, packet, parent)

  -- Stp Resting Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_resting_order, range, value)

  -- Stp Incoming Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_incoming_order, range, value)

  -- Disclosed Quantity Randomization: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disclosed_quantity_randomization, range, value)

  -- Disabled Cancel On Disconnect Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.disabled_cancel_on_disconnect_indicator, range, value)

  -- Rfq Answer: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_answer, range, value)

  -- Rfq Confirmation: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.rfq_confirmation, range, value)

  -- Conditional Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.conditional_order, range, value)

  -- Stp Both Orders: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stp_both_orders, range, value)
end

-- Dissect: Execution Instruction
euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_instruction, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Ack Qualifiers: AckQualifiers_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers = {}

-- Size: Ack Qualifiers
euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.size = 1

-- Parse: Ack Qualifiers
euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.parse = TvbRange.le_uint

-- Display: Ack Qualifiers
euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Dark Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Dark Indicator"
  end
  -- Is Queue Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Queue Indicator"
  end
  -- Is Request With Client Order Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Request With Client Order Id"
  end
  -- Is Use Of Cross Partition flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Use Of Cross Partition"
  end
  -- Is Internal 1 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Internal 1"
  end
  -- Is Internal 2 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Internal 2"
  end
  -- Is Execution Upon Entry Flag Enabled flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Execution Upon Entry Flag Enabled"
  end
  -- Is Executed Upon Entry Flag flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Executed Upon Entry Flag"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Ack Qualifiers
euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.bits = function(range, value, packet, parent)

  -- Dark Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dark_indicator, range, value)

  -- Queue Indicator: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.queue_indicator, range, value)

  -- Request With Client Order Id: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.request_with_client_order_id, range, value)

  -- Use Of Cross Partition: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.use_of_cross_partition, range, value)

  -- Internal 1: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.internal_1, range, value)

  -- Internal 2: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.internal_2, range, value)

  -- Execution Upon Entry Flag Enabled: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_upon_entry_flag_enabled, range, value)

  -- Executed Upon Entry Flag: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.executed_upon_entry_flag, range, value)
end

-- Dissect: Ack Qualifiers
euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.ack_qualifiers, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Order Message: DCLongOrderMessage

euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message = {}

-- Calculate size of: Long Order Message
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_px.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_side.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.stpid.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.size

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.size(buffer, offset + index)

  index = index + euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.size(buffer, offset + index)

  return index
end

-- Display: Long Order Message
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Message
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Order Event Type: OrderEventType_enum
  index, order_event_type = euronext_optiq_dropcopygateway_sbe_v6_70.order_event_type.dissect(buffer, index, packet, parent)

  -- Account Type Internal: AccountTypeInternal_enum
  index, account_type_internal = euronext_optiq_dropcopygateway_sbe_v6_70.account_type_internal.dissect(buffer, index, packet, parent)

  -- Ack Phase: AckPhase_enum
  index, ack_phase = euronext_optiq_dropcopygateway_sbe_v6_70.ack_phase.dissect(buffer, index, packet, parent)

  -- Ack Qualifiers: Struct of 8 fields
  index, ack_qualifiers = euronext_optiq_dropcopygateway_sbe_v6_70.ack_qualifiers.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType_enum
  index, ack_type = euronext_optiq_dropcopygateway_sbe_v6_70.ack_type.dissect(buffer, index, packet, parent)

  -- Book In Optional: uint64_t
  index, book_in_optional = euronext_optiq_dropcopygateway_sbe_v6_70.book_in_optional.dissect(buffer, index, packet, parent)

  -- Book Out Time Optional: uint64_t
  index, book_out_time_optional = euronext_optiq_dropcopygateway_sbe_v6_70.book_out_time_optional.dissect(buffer, index, packet, parent)

  -- Client Order Id Optional: int64_t
  index, client_order_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.client_order_id_optional.dissect(buffer, index, packet, parent)

  -- Dark Execution Instruction: Struct of 8 fields
  index, dark_execution_instruction = euronext_optiq_dropcopygateway_sbe_v6_70.dark_execution_instruction.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Execution Instruction: Struct of 8 fields
  index, execution_instruction = euronext_optiq_dropcopygateway_sbe_v6_70.execution_instruction.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Indicative Auction Price: int64_t
  index, indicative_auction_price = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_price.dissect(buffer, index, packet, parent)

  -- Indicative Auction Volume: uint64_t
  index, indicative_auction_volume = euronext_optiq_dropcopygateway_sbe_v6_70.indicative_auction_volume.dissect(buffer, index, packet, parent)

  -- Oe Session Id: uint64_t
  index, oe_session_id = euronext_optiq_dropcopygateway_sbe_v6_70.oe_session_id.dissect(buffer, index, packet, parent)

  -- Lp Role Optional: LPRole_enum
  index, lp_role_optional = euronext_optiq_dropcopygateway_sbe_v6_70.lp_role_optional.dissect(buffer, index, packet, parent)

  -- Mi Fid Indicators: Struct of 7 fields
  index, mi_fid_indicators = euronext_optiq_dropcopygateway_sbe_v6_70.mi_fid_indicators.dissect(buffer, index, packet, parent)

  -- Oegin From Member Optional: uint64_t
  index, oegin_from_member_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oegin_from_member_optional.dissect(buffer, index, packet, parent)

  -- Oegout Time To Me Optional: uint64_t
  index, oegout_time_to_me_optional = euronext_optiq_dropcopygateway_sbe_v6_70.oegout_time_to_me_optional.dissect(buffer, index, packet, parent)

  -- Order Id: uint64_t
  index, order_id = euronext_optiq_dropcopygateway_sbe_v6_70.order_id.dissect(buffer, index, packet, parent)

  -- Order Priority: uint64_t
  index, order_priority = euronext_optiq_dropcopygateway_sbe_v6_70.order_priority.dissect(buffer, index, packet, parent)

  -- Order Px: int64_t
  index, order_px = euronext_optiq_dropcopygateway_sbe_v6_70.order_px.dissect(buffer, index, packet, parent)

  -- Order Qty: uint64_t
  index, order_qty = euronext_optiq_dropcopygateway_sbe_v6_70.order_qty.dissect(buffer, index, packet, parent)

  -- Order Side: OrderSide_enum
  index, order_side = euronext_optiq_dropcopygateway_sbe_v6_70.order_side.dissect(buffer, index, packet, parent)

  -- Order Type: OrderType_enum
  index, order_type = euronext_optiq_dropcopygateway_sbe_v6_70.order_type.dissect(buffer, index, packet, parent)

  -- Orig Client Order Id: int64_t
  index, orig_client_order_id = euronext_optiq_dropcopygateway_sbe_v6_70.orig_client_order_id.dissect(buffer, index, packet, parent)

  -- Stpid: uint16_t
  index, stpid = euronext_optiq_dropcopygateway_sbe_v6_70.stpid.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce_enum
  index, time_in_force = euronext_optiq_dropcopygateway_sbe_v6_70.time_in_force.dissect(buffer, index, packet, parent)

  -- Displayed Qty: uint64_t
  index, displayed_qty = euronext_optiq_dropcopygateway_sbe_v6_70.displayed_qty.dissect(buffer, index, packet, parent)

  -- Cross Order Indicator: unsigned_char
  index, cross_order_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.cross_order_indicator.dissect(buffer, index, packet, parent)

  -- Counterpart Firm Id: char8
  index, counterpart_firm_id = euronext_optiq_dropcopygateway_sbe_v6_70.counterpart_firm_id.dissect(buffer, index, packet, parent)

  -- Execution Id Optional: uint32_t
  index, execution_id_optional = euronext_optiq_dropcopygateway_sbe_v6_70.execution_id_optional.dissect(buffer, index, packet, parent)

  -- Execution Phase Optional: ExecutionPhase_enum
  index, execution_phase_optional = euronext_optiq_dropcopygateway_sbe_v6_70.execution_phase_optional.dissect(buffer, index, packet, parent)

  -- Last Shares Optional: uint64_t
  index, last_shares_optional = euronext_optiq_dropcopygateway_sbe_v6_70.last_shares_optional.dissect(buffer, index, packet, parent)

  -- Last Traded Px Optional: int64_t
  index, last_traded_px_optional = euronext_optiq_dropcopygateway_sbe_v6_70.last_traded_px_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint64_t
  index, leaves_qty = euronext_optiq_dropcopygateway_sbe_v6_70.leaves_qty.dissect(buffer, index, packet, parent)

  -- Trade Qualifier Optional: Struct of 8 fields
  index, trade_qualifier_optional = euronext_optiq_dropcopygateway_sbe_v6_70.trade_qualifier_optional.dissect(buffer, index, packet, parent)

  -- Trade Time: uint64_t
  index, trade_time = euronext_optiq_dropcopygateway_sbe_v6_70.trade_time.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_dropcopygateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- Kill Reason: KillReason_enum
  index, kill_reason = euronext_optiq_dropcopygateway_sbe_v6_70.kill_reason.dissect(buffer, index, packet, parent)

  -- Breached Collar Price: int64_t
  index, breached_collar_price = euronext_optiq_dropcopygateway_sbe_v6_70.breached_collar_price.dissect(buffer, index, packet, parent)

  -- Collar Rej Type: CollarRejectionType_enum
  index, collar_rej_type = euronext_optiq_dropcopygateway_sbe_v6_70.collar_rej_type.dissect(buffer, index, packet, parent)

  -- Rejected Message: unsigned_char
  index, rejected_message = euronext_optiq_dropcopygateway_sbe_v6_70.rejected_message.dissect(buffer, index, packet, parent)

  -- Error Code Optional: uint16_t
  index, error_code_optional = euronext_optiq_dropcopygateway_sbe_v6_70.error_code_optional.dissect(buffer, index, packet, parent)

  -- Stop Queue Priority: uint64_t
  index, stop_queue_priority = euronext_optiq_dropcopygateway_sbe_v6_70.stop_queue_priority.dissect(buffer, index, packet, parent)

  -- Counterparty Reason Type: CounterpartyReasonType_enum
  index, counterparty_reason_type = euronext_optiq_dropcopygateway_sbe_v6_70.counterparty_reason_type.dissect(buffer, index, packet, parent)

  -- Quote Indicator: unsigned_char
  index, quote_indicator = euronext_optiq_dropcopygateway_sbe_v6_70.quote_indicator.dissect(buffer, index, packet, parent)

  -- Lis Transaction Id: uint32_t
  index, lis_transaction_id = euronext_optiq_dropcopygateway_sbe_v6_70.lis_transaction_id.dissect(buffer, index, packet, parent)

  -- Wholesale Trade Type: WholesaleTradeType_enum
  index, wholesale_trade_type = euronext_optiq_dropcopygateway_sbe_v6_70.wholesale_trade_type.dissect(buffer, index, packet, parent)

  -- Escb Membership: unsigned_char
  index, escb_membership = euronext_optiq_dropcopygateway_sbe_v6_70.escb_membership.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_dropcopygateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  -- Order Tolerable Price: int64_t
  index, order_tolerable_price = euronext_optiq_dropcopygateway_sbe_v6_70.order_tolerable_price.dissect(buffer, index, packet, parent)

  -- Order Sweep Reason: OrderSweepReason_enum
  index, order_sweep_reason = euronext_optiq_dropcopygateway_sbe_v6_70.order_sweep_reason.dissect(buffer, index, packet, parent)

  -- Order Qualifiers Extension: Struct of 2 fields
  index, order_qualifiers_extension = euronext_optiq_dropcopygateway_sbe_v6_70.order_qualifiers_extension.dissect(buffer, index, packet, parent)

  -- Rejection Origin: RejectionOrigin_enum
  index, rejection_origin = euronext_optiq_dropcopygateway_sbe_v6_70.rejection_origin.dissect(buffer, index, packet, parent)

  -- Long Order Free Text Section Groups: Struct of 2 fields
  index, long_order_free_text_section_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_free_text_section_groups.dissect(buffer, index, packet, parent)

  -- Long Order Optional Fields Groups: Struct of 2 fields
  index, long_order_optional_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_groups.dissect(buffer, index, packet, parent)

  -- Long Order Clearing Fields Groups: Struct of 2 fields
  index, long_order_clearing_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_clearing_fields_groups.dissect(buffer, index, packet, parent)

  -- Long Order Non Modifiable Opt Fields Groups: Struct of 2 fields
  index, long_order_non_modifiable_opt_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_opt_fields_groups.dissect(buffer, index, packet, parent)

  -- Long Order Non Modifiable Short Codes Groups: Struct of 2 fields
  index, long_order_non_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  -- Long Order Modifiable Short Codes Groups: Struct of 2 fields
  index, long_order_modifiable_short_codes_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_short_codes_groups.dissect(buffer, index, packet, parent)

  -- Long Order Commercial Fields Groups: Struct of 2 fields
  index, long_order_commercial_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_commercial_fields_groups.dissect(buffer, index, packet, parent)

  -- Long Order Modifiable Commercial Investor Field Groups: Struct of 2 fields
  index, long_order_modifiable_commercial_investor_field_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_modifiable_commercial_investor_field_groups.dissect(buffer, index, packet, parent)

  -- Long Order Non Modifiable Commercial Investor Field Groups: Struct of 2 fields
  index, long_order_non_modifiable_commercial_investor_field_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_non_modifiable_commercial_investor_field_groups.dissect(buffer, index, packet, parent)

  -- Long Order Extended Clearing Account Groups: Struct of 2 fields
  index, long_order_extended_clearing_account_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_extended_clearing_account_groups.dissect(buffer, index, packet, parent)

  -- Long Order Strategy Fields Groups: Struct of 2 fields
  index, long_order_strategy_fields_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_strategy_fields_groups.dissect(buffer, index, packet, parent)

  -- Long Order Optional Fields Derivatives Groups: Struct of 2 fields
  index, long_order_optional_fields_derivatives_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_optional_fields_derivatives_groups.dissect(buffer, index, packet, parent)

  -- Long Order Additional Infos Groups: Struct of 2 fields
  index, long_order_additional_infos_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_additional_infos_groups.dissect(buffer, index, packet, parent)

  -- Long Order Short Codes Details Non Modifiable Groups: Struct of 2 fields
  index, long_order_short_codes_details_non_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_non_modifiable_groups.dissect(buffer, index, packet, parent)

  -- Long Order Short Codes Details Modifiable Groups: Struct of 2 fields
  index, long_order_short_codes_details_modifiable_groups = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_short_codes_details_modifiable_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Message
euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.long_order_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dc Price Update Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message = {}

-- Size: Dc Price Update Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.size

-- Display: Dc Price Update Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Price Update Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_dropcopygateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Price Type: MarketDataPriceType_enum
  index, price_type = euronext_optiq_dropcopygateway_sbe_v6_70.price_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Price Optional: int64_t
  index, price_optional = euronext_optiq_dropcopygateway_sbe_v6_70.price_optional.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_dropcopygateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  -- Imbalance Qty: uint64_t
  index, imbalance_qty = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty.dissect(buffer, index, packet, parent)

  -- Imbalance Qty Side: ImbalanceQuantitySide_enum
  index, imbalance_qty_side = euronext_optiq_dropcopygateway_sbe_v6_70.imbalance_qty_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Price Update Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_price_update_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Phase Qualifier: PhaseQualifier_set bit set

euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier = {}

-- Size: Phase Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.size = 2

-- Parse: Phase Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.parse = TvbRange.le_uint

-- Display: Phase Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.display = function(range, value, packet, parent)
  local flags = {}

  -- Is No Qualifier flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "No Qualifier"
  end
  -- Is Call Bbo Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Call Bbo Only"
  end
  -- Is Trading At Last flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Trading At Last"
  end
  -- Is Random Uncrossing flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Random Uncrossing"
  end
  -- Is Suspended flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Suspended"
  end
  -- Is Wholesale Allowed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Wholesale Allowed"
  end
  -- Is Stressed Market Conditions flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Stressed Market Conditions"
  end
  -- Is Exceptional Market Conditions flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Exceptional Market Conditions"
  end
  -- Is Price Improvement Only flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Price Improvement Only"
  end
  -- Is Quoting Period flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Quoting Period"
  end
  -- Is Execution Prevention Across All Firms flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Execution Prevention Across All Firms"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Phase Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.bits = function(range, value, packet, parent)

  -- No Qualifier: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.no_qualifier, range, value)

  -- Call Bbo Only: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.call_bbo_only, range, value)

  -- Trading At Last: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.trading_at_last, range, value)

  -- Random Uncrossing: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.random_uncrossing, range, value)

  -- Suspended: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.suspended, range, value)

  -- Wholesale Allowed: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.wholesale_allowed, range, value)

  -- Stressed Market Conditions: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.stressed_market_conditions, range, value)

  -- Exceptional Market Conditions: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.exceptional_market_conditions, range, value)

  -- Price Improvement Only: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.price_improvement_only, range, value)

  -- Quoting Period: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.quoting_period, range, value)

  -- Execution Prevention Across All Firms: 1 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.execution_prevention_across_all_firms, range, value)

  -- Reserved 12 To 16: 5 Bit
  tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.reserved_12_to_16, range, value)
end

-- Dissect: Phase Qualifier
euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.size
  local range = buffer(offset, size)
  local value = euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.parse(range)
  local display = euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.phase_qualifier, range, display)

  if show.structs then
    euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Dc Market Status Change Message

euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message = {}

-- Size: Dc Market Status Change Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.emm.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.change_type.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.event_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.book_state.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.session.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.size

-- Display: Dc Market Status Change Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dc Market Status Change Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32_t
  index, msg_seq_num = euronext_optiq_dropcopygateway_sbe_v6_70.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Produce Time: uint64_t
  index, produce_time = euronext_optiq_dropcopygateway_sbe_v6_70.produce_time.dissect(buffer, index, packet, parent)

  -- Consume Time: uint64_t
  index, consume_time = euronext_optiq_dropcopygateway_sbe_v6_70.consume_time.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_dropcopygateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Id: uint64_t
  index, event_id = euronext_optiq_dropcopygateway_sbe_v6_70.event_id.dissect(buffer, index, packet, parent)

  -- Phase Id: PhaseId_enum
  index, phase_id = euronext_optiq_dropcopygateway_sbe_v6_70.phase_id.dissect(buffer, index, packet, parent)

  -- Trading Group State: TradingGroupState_enum
  index, trading_group_state = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_state.dissect(buffer, index, packet, parent)

  -- Instrument State: InstrumentState_enum
  index, instrument_state = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_state.dissect(buffer, index, packet, parent)

  -- Change Type: MarketDataChangeType_enum
  index, change_type = euronext_optiq_dropcopygateway_sbe_v6_70.change_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_dropcopygateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Book State: BookState_enum
  index, book_state = euronext_optiq_dropcopygateway_sbe_v6_70.book_state.dissect(buffer, index, packet, parent)

  -- Status Reason: StatusReason_enum
  index, status_reason = euronext_optiq_dropcopygateway_sbe_v6_70.status_reason.dissect(buffer, index, packet, parent)

  -- Phase Qualifier: Struct of 12 fields
  index, phase_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.phase_qualifier.dissect(buffer, index, packet, parent)

  -- Trading Period: TradingPeriod_enum
  index, trading_period = euronext_optiq_dropcopygateway_sbe_v6_70.trading_period.dissect(buffer, index, packet, parent)

  -- Trading Side: TradingSide_enum
  index, trading_side = euronext_optiq_dropcopygateway_sbe_v6_70.trading_side.dissect(buffer, index, packet, parent)

  -- Price Limits: PriceLimits_enum
  index, price_limits = euronext_optiq_dropcopygateway_sbe_v6_70.price_limits.dissect(buffer, index, packet, parent)

  -- Quote Spread Multiplier: QuoteSpreadMultiplier_enum
  index, quote_spread_multiplier = euronext_optiq_dropcopygateway_sbe_v6_70.quote_spread_multiplier.dissect(buffer, index, packet, parent)

  -- Order Entry Qualifier: OrderEntryQualifier_enum
  index, order_entry_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.order_entry_qualifier.dissect(buffer, index, packet, parent)

  -- Session: Session_enum
  index, session = euronext_optiq_dropcopygateway_sbe_v6_70.session.dissect(buffer, index, packet, parent)

  -- Scheduled Event: ScheduledEvent_enum
  index, scheduled_event = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event.dissect(buffer, index, packet, parent)

  -- Scheduled Event Time: uint64_t
  index, scheduled_event_time = euronext_optiq_dropcopygateway_sbe_v6_70.scheduled_event_time.dissect(buffer, index, packet, parent)

  -- Trading Group Order Entry Qualifier: OrderEntryQualifier_enum
  index, trading_group_order_entry_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.trading_group_order_entry_qualifier.dissect(buffer, index, packet, parent)

  -- Instrument Order Entry Qualifier: OrderEntryQualifier_enum
  index, instrument_order_entry_qualifier = euronext_optiq_dropcopygateway_sbe_v6_70.instrument_order_entry_qualifier.dissect(buffer, index, packet, parent)

  -- Phase Time: uint64_t
  index, phase_time = euronext_optiq_dropcopygateway_sbe_v6_70.phase_time.dissect(buffer, index, packet, parent)

  -- Contract Symbol Index: uint32_t
  index, contract_symbol_index = euronext_optiq_dropcopygateway_sbe_v6_70.contract_symbol_index.dissect(buffer, index, packet, parent)

  -- Price Limit Style: PriceLimitStyle_enum
  index, price_limit_style = euronext_optiq_dropcopygateway_sbe_v6_70.price_limit_style.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dc Market Status Change Message
euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.dc_market_status_change_message, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

euronext_optiq_dropcopygateway_sbe_v6_70.payload = {}

-- Dispatch: Payload
euronext_optiq_dropcopygateway_sbe_v6_70.payload.dispatch = {
  [16001] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_market_status_change_message.dissect,
  [16003] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_price_update_message.dissect,
  [16006] = euronext_optiq_dropcopygateway_sbe_v6_70.long_order_message.dissect,
  [16010] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_order_reject_message.dissect,
  [16016] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_cancellation_message.dissect,
  [16018] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_static_collars_message.dissect,
  [16021] = euronext_optiq_dropcopygateway_sbe_v6_70.trade_bust_notification_message.dissect,
  [16050] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_message.dissect,
  [16051] = euronext_optiq_dropcopygateway_sbe_v6_70.dcafqrfe_message.dissect,
  [16052] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_declaration_new_message.dissect,
  [16053] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_reject_message.dissect,
  [16054] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_cancel_message.dissect,
  [16055] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_message.dissect,
  [16056] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_trade_declaration_cancellation_message.dissect,
  [16057] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_bust_declaration_message.dissect,
  [16058] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_trade_message.dissect,
  [16059] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_short_declaration_fill_message.dissect,
  [16060] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_quote_request_message.dissect,
  [16061] = euronext_optiq_dropcopygateway_sbe_v6_70.dc_clear_book_message.dissect,
}

-- Dissect: Payload
euronext_optiq_dropcopygateway_sbe_v6_70.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = euronext_optiq_dropcopygateway_sbe_v6_70.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Optiq Sbe message header — message identifiers and length of message root

euronext_optiq_dropcopygateway_sbe_v6_70.message_header = {}

-- Size: Message Header
euronext_optiq_dropcopygateway_sbe_v6_70.message_header.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.block_length.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.template_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.size + 
  euronext_optiq_dropcopygateway_sbe_v6_70.version.size

-- Display: Message Header
euronext_optiq_dropcopygateway_sbe_v6_70.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
euronext_optiq_dropcopygateway_sbe_v6_70.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = euronext_optiq_dropcopygateway_sbe_v6_70.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = euronext_optiq_dropcopygateway_sbe_v6_70.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = euronext_optiq_dropcopygateway_sbe_v6_70.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
euronext_optiq_dropcopygateway_sbe_v6_70.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message_header, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Frame Header: Optiq length prefix, read before the message it frames

euronext_optiq_dropcopygateway_sbe_v6_70.frame_header = {}

-- Size: Frame Header
euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.size =
  euronext_optiq_dropcopygateway_sbe_v6_70.frame.size

-- Display: Frame Header
euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame Header
euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Frame: 2 Byte Unsigned Fixed Width Integer
  index, frame = euronext_optiq_dropcopygateway_sbe_v6_70.frame.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame Header
euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.frame_header, buffer(offset, 0))
    local index = euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Optiq Tcp Message

euronext_optiq_dropcopygateway_sbe_v6_70.message = {}

-- Display: Message
euronext_optiq_dropcopygateway_sbe_v6_70.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
euronext_optiq_dropcopygateway_sbe_v6_70.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Frame Header: Struct of 1 fields
  index, frame_header = euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = euronext_optiq_dropcopygateway_sbe_v6_70.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 19 branches
  index = euronext_optiq_dropcopygateway_sbe_v6_70.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
euronext_optiq_dropcopygateway_sbe_v6_70.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(euronext_optiq_dropcopygateway_sbe_v6_70.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = euronext_optiq_dropcopygateway_sbe_v6_70.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(euronext_optiq_dropcopygateway_sbe_v6_70.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: Optiq Tcp Packet

euronext_optiq_dropcopygateway_sbe_v6_70.packet = {}

-- Verify required size of Tcp packet
euronext_optiq_dropcopygateway_sbe_v6_70.packet.requiredsize = function(buffer)
  return buffer:len() >= euronext_optiq_dropcopygateway_sbe_v6_70.frame_header.size + euronext_optiq_dropcopygateway_sbe_v6_70.message_header.size
end

-- Dissect Packet
euronext_optiq_dropcopygateway_sbe_v6_70.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 2 then
      parent:add_proto_expert_info(omi_euronext_optiq_dropcopygateway_sbe_v6_70.experts.frame_too_small, "Message of "..size_of_message.." bytes ends inside its Frame Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = euronext_optiq_dropcopygateway_sbe_v6_70.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_euronext_optiq_dropcopygateway_sbe_v6_70.init()
end

-- Dissector for Euronext Optiq DropCopyGateway Sbe 6.70
function omi_euronext_optiq_dropcopygateway_sbe_v6_70.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_euronext_optiq_dropcopygateway_sbe_v6_70.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_euronext_optiq_dropcopygateway_sbe_v6_70, buffer(), omi_euronext_optiq_dropcopygateway_sbe_v6_70.description, "("..buffer:len().." Bytes)")
  return euronext_optiq_dropcopygateway_sbe_v6_70.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
euronext_optiq_dropcopygateway_sbe_v6_70.packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()

  -- Dc Market Status Change Message
  if template_id == 16001 then
    return true
  end

  -- Dc Price Update Message
  if template_id == 16003 then
    return true
  end

  -- Long Order Message
  if template_id == 16006 then
    return true
  end

  -- Dc Short Order Reject Message
  if template_id == 16010 then
    return true
  end

  -- Dc Short Trade Cancellation Message
  if template_id == 16016 then
    return true
  end

  -- Dc Static Collars Message
  if template_id == 16018 then
    return true
  end

  -- Trade Bust Notification Message
  if template_id == 16021 then
    return true
  end

  -- Dc Quote Message
  if template_id == 16050 then
    return true
  end

  -- Dcafqrfe Message
  if template_id == 16051 then
    return true
  end

  -- Dc Declaration New Message
  if template_id == 16052 then
    return true
  end

  -- Dc Short Declaration Reject Message
  if template_id == 16053 then
    return true
  end

  -- Dc Short Declaration Cancel Message
  if template_id == 16054 then
    return true
  end

  -- Dc Short Trade Declaration Message
  if template_id == 16055 then
    return true
  end

  -- Dc Short Trade Declaration Cancellation Message
  if template_id == 16056 then
    return true
  end

  -- Dc Trade Bust Declaration Message
  if template_id == 16057 then
    return true
  end

  -- Dc Trade Message
  if template_id == 16058 then
    return true
  end

  -- Dc Short Declaration Fill Message
  if template_id == 16059 then
    return true
  end

  -- Dc Quote Request Message
  if template_id == 16060 then
    return true
  end

  -- Dc Clear Book Message
  if template_id == 16061 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 6 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(6, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Verify Version Field
euronext_optiq_dropcopygateway_sbe_v6_70.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 370 then
    return true
  end

  return false
end

-- Dissector Heuristic for Euronext Optiq DropCopyGateway Sbe 6.70 (Tcp)
local function omi_euronext_optiq_dropcopygateway_sbe_v6_70_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not euronext_optiq_dropcopygateway_sbe_v6_70.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not euronext_optiq_dropcopygateway_sbe_v6_70.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not euronext_optiq_dropcopygateway_sbe_v6_70.version.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not euronext_optiq_dropcopygateway_sbe_v6_70.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_euronext_optiq_dropcopygateway_sbe_v6_70
  omi_euronext_optiq_dropcopygateway_sbe_v6_70.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Euronext Optiq DropCopyGateway Sbe 6.70
omi_euronext_optiq_dropcopygateway_sbe_v6_70:register_heuristic("tcp", omi_euronext_optiq_dropcopygateway_sbe_v6_70_tcp_heuristic)

-- Register Euronext Optiq DropCopyGateway Sbe 6.70 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_euronext_optiq_dropcopygateway_sbe_v6_70)
