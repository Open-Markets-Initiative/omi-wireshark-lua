-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Protocol
local omi_iex_iexoptions_binaryorderentry_sbe_v1_03 = Proto("Omi.Iex.IexOptions.BinaryOrderEntry.Sbe.v1.03", "Iex IexOptions BinaryOrderEntry Sbe 1.03")

-- Protocol table
local iex_iexoptions_binaryorderentry_sbe_v1_03 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Fields
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.account_account_optional = ProtoField.new("Account Account Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.accountaccountoptional", ftypes.STRING, nil, nil, nil, "account")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.account_string_16_optional = ProtoField.new("Account String 16 Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.accountstring16optional", ftypes.STRING, nil, nil, nil, "account")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_style_mass_cancel_ack_style = ProtoField.new("Ack Style Mass Cancel Ack Style", "iex.iexoptions.binaryorderentry.sbe.v1.03.ackstylemasscancelackstyle", ftypes.UINT8, nil, nil, nil, "ackStyle")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_style_purge_request_ack_style = ProtoField.new("Ack Style Purge Request Ack Style", "iex.iexoptions.binaryorderentry.sbe.v1.03.ackstylepurgerequestackstyle", ftypes.UINT8, nil, nil, nil, "ackStyle")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_type = ProtoField.new("Ack Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.acktype", ftypes.INT8, nil, nil, nil, "ackType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.aiq = ProtoField.new("Aiq", "iex.iexoptions.binaryorderentry.sbe.v1.03.aiq", ftypes.STRING)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.aiq_default = ProtoField.new("Aiq Default", "iex.iexoptions.binaryorderentry.sbe.v1.03.aiqdefault", ftypes.STRING, nil, nil, nil, "aiqDefault")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_iso_day = ProtoField.new("Allow Iso Day", "iex.iexoptions.binaryorderentry.sbe.v1.03.allowisoday", ftypes.UINT8, nil, nil, nil, "allowISODay")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_isoioc = ProtoField.new("Allow Isoioc", "iex.iexoptions.binaryorderentry.sbe.v1.03.allowisoioc", ftypes.UINT8, nil, nil, nil, "allowISOIOC")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_market_orders = ProtoField.new("Allow Market Orders", "iex.iexoptions.binaryorderentry.sbe.v1.03.allowmarketorders", ftypes.UINT8, nil, nil, nil, "allowMarketOrders")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.appointment_status = ProtoField.new("Appointment Status", "iex.iexoptions.binaryorderentry.sbe.v1.03.appointmentstatus", ftypes.INT8, nil, nil, nil, "appointmentStatus")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.appointment_type = ProtoField.new("Appointment Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.appointmenttype", ftypes.INT8, nil, nil, nil, "appointmentType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.attributed_quote = ProtoField.new("Attributed Quote", "iex.iexoptions.binaryorderentry.sbe.v1.03.attributedquote", ftypes.INT8, nil, nil, nil, "attributedQuote")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.attributed_quote_optional = ProtoField.new("Attributed Quote Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.attributedquoteoptional", ftypes.INT8, nil, nil, nil, "attributedQuote")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.auction_id = ProtoField.new("Auction Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.auctionid", ftypes.UINT32, nil, nil, nil, "auctionId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.block_length = ProtoField.new("Block Length", "iex.iexoptions.binaryorderentry.sbe.v1.03.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the message root before repeating groups or variable-length fields")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.block_length_short = ProtoField.new("Block Length Short", "iex.iexoptions.binaryorderentry.sbe.v1.03.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.blocked_by_breach_indicator = ProtoField.new("Blocked By Breach Indicator", "iex.iexoptions.binaryorderentry.sbe.v1.03.blockedbybreachindicator", ftypes.INT8, nil, nil, nil, "blockedByBreachIndicator")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_action = ProtoField.new("Bulk Action", "iex.iexoptions.binaryorderentry.sbe.v1.03.bulkaction", ftypes.UINT8, nil, nil, nil, "bulkAction")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_group = ProtoField.new("Bulk Quote Ack Message Quote Acks Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.bulkquoteackmessagequoteacksgroup", ftypes.STRING, nil, nil, nil, "quoteAcks")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_groups = ProtoField.new("Bulk Quote Ack Message Quote Acks Groups", "iex.iexoptions.binaryorderentry.sbe.v1.03.bulkquoteackmessagequoteacksgroups", ftypes.STRING, nil, nil, nil, "quoteAcks Block")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bust_or_correction = ProtoField.new("Bust Or Correction", "iex.iexoptions.binaryorderentry.sbe.v1.03.bustorcorrection", ftypes.INT8, nil, nil, nil, "bustOrCorrection")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_count = ProtoField.new("Cancel Count", "iex.iexoptions.binaryorderentry.sbe.v1.03.cancelcount", ftypes.UINT32, nil, nil, nil, "cancelCount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_instead_of_slide = ProtoField.new("Cancel Instead Of Slide", "iex.iexoptions.binaryorderentry.sbe.v1.03.cancelinsteadofslide", ftypes.INT8, nil, nil, nil, "cancelInsteadOfSlide")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_instead_of_slide_optional = ProtoField.new("Cancel Instead Of Slide Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.cancelinsteadofslideoptional", ftypes.INT8, nil, nil, nil, "cancelInsteadOfSlide")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_on_disconnect = ProtoField.new("Cancel On Disconnect", "iex.iexoptions.binaryorderentry.sbe.v1.03.cancelondisconnect", ftypes.INT8, nil, nil, nil, "cancelOnDisconnect")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.clordid", ftypes.UINT64, nil, nil, nil, "clOrdId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cl_ord_id_optional = ProtoField.new("Cl Ord Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.clordidoptional", ftypes.UINT64, nil, nil, nil, "clOrdId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_account = ProtoField.new("Clearing Account", "iex.iexoptions.binaryorderentry.sbe.v1.03.clearingaccount", ftypes.STRING, nil, nil, nil, "clearingAccount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_account_optional = ProtoField.new("Clearing Account Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.clearingaccountoptional", ftypes.STRING, nil, nil, nil, "clearingAccount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_firm = ProtoField.new("Clearing Firm", "iex.iexoptions.binaryorderentry.sbe.v1.03.clearingfirm", ftypes.UINT32, nil, nil, nil, "clearingFirm")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_sbe_message = ProtoField.new("Client Sbe Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.clientsbemessage", ftypes.STRING, nil, nil, nil, "Iex Options length-framed Sbe Message sent by the User to Iex Options")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.closing_only = ProtoField.new("Closing Only", "iex.iexoptions.binaryorderentry.sbe.v1.03.closingonly", ftypes.UINT8, nil, nil, nil, "closingOnly")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_clearing_account = ProtoField.new("Contra Clearing Account", "iex.iexoptions.binaryorderentry.sbe.v1.03.contraclearingaccount", ftypes.STRING, nil, nil, nil, "contraClearingAccount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_clearing_firm = ProtoField.new("Contra Clearing Firm", "iex.iexoptions.binaryorderentry.sbe.v1.03.contraclearingfirm", ftypes.UINT32, nil, nil, nil, "contraClearingFirm")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_customer_or_firm = ProtoField.new("Contra Customer Or Firm", "iex.iexoptions.binaryorderentry.sbe.v1.03.contracustomerorfirm", ftypes.INT8, nil, nil, nil, "contraCustomerOrFirm")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_mpid = ProtoField.new("Contra Mpid", "iex.iexoptions.binaryorderentry.sbe.v1.03.contrampid", ftypes.STRING, nil, nil, nil, "contraMpid")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_occ_id = ProtoField.new("Contra Occ Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.contraoccid", ftypes.STRING, nil, nil, nil, "contraOccId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_open_close = ProtoField.new("Contra Open Close", "iex.iexoptions.binaryorderentry.sbe.v1.03.contraopenclose", ftypes.INT8, nil, nil, nil, "contraOpenClose")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.count_limit = ProtoField.new("Count Limit", "iex.iexoptions.binaryorderentry.sbe.v1.03.countlimit", ftypes.UINT32, nil, nil, nil, "countLimit")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cum_qty = ProtoField.new("Cum Qty", "iex.iexoptions.binaryorderentry.sbe.v1.03.cumqty", ftypes.UINT32, nil, nil, nil, "cumQty")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cust_capacity_weight = ProtoField.new("Cust Capacity Weight", "iex.iexoptions.binaryorderentry.sbe.v1.03.custcapacityweight", ftypes.UINT8, nil, nil, nil, "custCapacityWeight")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_id = ProtoField.new("Custom Group Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.customgroupid", ftypes.UINT16, nil, nil, nil, "Custom group identifier")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_id_optional = ProtoField.new("Custom Group Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.customgroupidoptional", ftypes.UINT16, nil, nil, nil, "customGroupId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_ids_group_encoding = ProtoField.new("Custom Group Ids Group Encoding", "iex.iexoptions.binaryorderentry.sbe.v1.03.customgroupidsgroupencoding", ftypes.STRING, nil, nil, nil, "customGroupIdsGroupEncoding")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.customer_or_firm = ProtoField.new("Customer Or Firm", "iex.iexoptions.binaryorderentry.sbe.v1.03.customerorfirm", ftypes.INT8, nil, nil, nil, "customerOrFirm")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.customer_or_firm_optional = ProtoField.new("Customer Or Firm Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.customerorfirmoptional", ftypes.INT8, nil, nil, nil, "customerOrFirm")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_account = ProtoField.new("Default Account", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultaccount", ftypes.STRING, nil, nil, nil, "defaultAccount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_attributed_quote = ProtoField.new("Default Attributed Quote", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultattributedquote", ftypes.INT8, nil, nil, nil, "defaultAttributedQuote")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_cancel_instead_of_slide = ProtoField.new("Default Cancel Instead Of Slide", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultcancelinsteadofslide", ftypes.UINT8, nil, nil, nil, "defaultCancelInsteadOfSlide")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_clearing_account = ProtoField.new("Default Clearing Account", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultclearingaccount", ftypes.STRING, nil, nil, nil, "defaultClearingAccount")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_mpid = ProtoField.new("Default Mpid", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultmpid", ftypes.STRING, nil, nil, nil, "defaultMpid")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_optional_data = ProtoField.new("Default Optional Data", "iex.iexoptions.binaryorderentry.sbe.v1.03.defaultoptionaldata", ftypes.STRING, nil, nil, nil, "defaultOptionalData")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.delta = ProtoField.new("Delta", "iex.iexoptions.binaryorderentry.sbe.v1.03.delta", ftypes.FLOAT)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.display_inst = ProtoField.new("Display Inst", "iex.iexoptions.binaryorderentry.sbe.v1.03.displayinst", ftypes.INT8, nil, nil, nil, "displayInst")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.display_price = ProtoField.new("Display Price", "iex.iexoptions.binaryorderentry.sbe.v1.03.displayprice", ftypes.DOUBLE, nil, nil, nil, "displayPrice")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.effective_limit_price = ProtoField.new("Effective Limit Price", "iex.iexoptions.binaryorderentry.sbe.v1.03.effectivelimitprice", ftypes.DOUBLE, nil, nil, nil, "effectiveLimitPrice")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.end_sequence = ProtoField.new("End Sequence", "iex.iexoptions.binaryorderentry.sbe.v1.03.endsequence", ftypes.UINT32, nil, nil, nil, "endSequence")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.exec_id = ProtoField.new("Exec Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.execid", ftypes.UINT64, nil, nil, nil, "execId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.exec_inst = ProtoField.new("Exec Inst", "iex.iexoptions.binaryorderentry.sbe.v1.03.execinst", ftypes.INT8, nil, nil, nil, "execInst")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.fee_code = ProtoField.new("Fee Code", "iex.iexoptions.binaryorderentry.sbe.v1.03.feecode", ftypes.STRING, nil, nil, nil, "feeCode")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_id = ProtoField.new("Instrument Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.instrumentid", ftypes.UINT32, nil, nil, nil, "instrumentId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_id_instrument_id_optional = ProtoField.new("Instrument Id Instrument Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.instrumentidinstrumentidoptional", ftypes.UINT32, nil, nil, nil, "instrumentId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ioc_attribution = ProtoField.new("Ioc Attribution", "iex.iexoptions.binaryorderentry.sbe.v1.03.iocattribution", ftypes.INT8, nil, nil, nil, "iocAttribution")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.joined = ProtoField.new("Joined", "iex.iexoptions.binaryorderentry.sbe.v1.03.joined", ftypes.UINT8)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.keep_alive = ProtoField.new("Keep Alive", "iex.iexoptions.binaryorderentry.sbe.v1.03.keepalive", ftypes.UINT8, nil, nil, nil, "keepAlive")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.last_px = ProtoField.new("Last Px", "iex.iexoptions.binaryorderentry.sbe.v1.03.lastpx", ftypes.DOUBLE, nil, nil, nil, "lastPx")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.last_qty = ProtoField.new("Last Qty", "iex.iexoptions.binaryorderentry.sbe.v1.03.lastqty", ftypes.UINT32, nil, nil, nil, "lastQty")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.leaves_qty = ProtoField.new("Leaves Qty", "iex.iexoptions.binaryorderentry.sbe.v1.03.leavesqty", ftypes.UINT32, nil, nil, nil, "leavesQty")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.logon_id = ProtoField.new("Logon Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.logonid", ftypes.STRING, nil, nil, nil, "logonId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_participant_id = ProtoField.new("Market Participant Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.marketparticipantid", ftypes.STRING, nil, nil, nil, "marketParticipantId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_participant_id_optional = ProtoField.new("Market Participant Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.marketparticipantidoptional", ftypes.STRING, nil, nil, nil, "marketParticipantId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.matching_unit = ProtoField.new("Matching Unit", "iex.iexoptions.binaryorderentry.sbe.v1.03.matchingunit", ftypes.INT16, nil, nil, nil, "matchingUnit")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.maturity_date = ProtoField.new("Maturity Date", "iex.iexoptions.binaryorderentry.sbe.v1.03.maturitydate", ftypes.STRING, nil, nil, nil, "maturityDate")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_allowable_width = ProtoField.new("Max Allowable Width", "iex.iexoptions.binaryorderentry.sbe.v1.03.maxallowablewidth", ftypes.UINT32, nil, nil, nil, "maxAllowableWidth")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_duplicative = ProtoField.new("Max Duplicative", "iex.iexoptions.binaryorderentry.sbe.v1.03.maxduplicative", ftypes.UINT32, nil, nil, nil, "maxDuplicative")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_notional = ProtoField.new("Max Notional", "iex.iexoptions.binaryorderentry.sbe.v1.03.maxnotional", ftypes.DOUBLE, nil, nil, nil, "maxNotional")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_qty = ProtoField.new("Max Qty", "iex.iexoptions.binaryorderentry.sbe.v1.03.maxqty", ftypes.UINT32, nil, nil, nil, "maxQty")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.member = ProtoField.new("Member", "iex.iexoptions.binaryorderentry.sbe.v1.03.member", ftypes.STRING)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mic = ProtoField.new("Mic", "iex.iexoptions.binaryorderentry.sbe.v1.03.mic", ftypes.STRING)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_filter = ProtoField.new("Mpid Filter", "iex.iexoptions.binaryorderentry.sbe.v1.03.mpidfilter", ftypes.UINT8, nil, nil, nil, "mpidFilter")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_status = ProtoField.new("Mpid Status", "iex.iexoptions.binaryorderentry.sbe.v1.03.mpidstatus", ftypes.INT8, nil, nil, nil, "mpidStatus")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpv_group = ProtoField.new("Mpv Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.mpvgroup", ftypes.INT8, nil, nil, nil, "mpvGroup")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_group = ProtoField.new("New Bulk Quote Message Quote Updates Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.newbulkquotemessagequoteupdatesgroup", ftypes.STRING, nil, nil, nil, "quoteUpdates")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_groups = ProtoField.new("New Bulk Quote Message Quote Updates Groups", "iex.iexoptions.binaryorderentry.sbe.v1.03.newbulkquotemessagequoteupdatesgroups", ftypes.STRING, nil, nil, nil, "quoteUpdates Block")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.next_seq_no = ProtoField.new("Next Seq No", "iex.iexoptions.binaryorderentry.sbe.v1.03.nextseqno", ftypes.UINT32, nil, nil, nil, "nextSeqNo")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.notification_reason = ProtoField.new("Notification Reason", "iex.iexoptions.binaryorderentry.sbe.v1.03.notificationreason", ftypes.INT8, nil, nil, nil, "notificationReason")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.num_in_group = ProtoField.new("Num In Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.occ_id = ProtoField.new("Occ Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.occid", ftypes.STRING, nil, nil, nil, "occId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.open_close = ProtoField.new("Open Close", "iex.iexoptions.binaryorderentry.sbe.v1.03.openclose", ftypes.INT8, nil, nil, nil, "openClose")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.open_close_optional = ProtoField.new("Open Close Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.opencloseoptional", ftypes.INT8, nil, nil, nil, "openClose")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.option_type = ProtoField.new("Option Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.optiontype", ftypes.INT8, nil, nil, nil, "optionType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.optional_data = ProtoField.new("Optional Data", "iex.iexoptions.binaryorderentry.sbe.v1.03.optionaldata", ftypes.STRING, nil, nil, nil, "optionalData")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ord_type = ProtoField.new("Ord Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.ordtype", ftypes.INT8, nil, nil, nil, "ordType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ord_type_optional = ProtoField.new("Ord Type Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.ordtypeoptional", ftypes.INT8, nil, nil, nil, "ordType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_id = ProtoField.new("Order Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderid", ftypes.UINT64, nil, nil, nil, "orderId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_id_optional = ProtoField.new("Order Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderidoptional", ftypes.UINT64, nil, nil, nil, "orderId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_qty = ProtoField.new("Order Qty", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderqty", ftypes.UINT32, nil, nil, nil, "orderQty")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_qty_optional = ProtoField.new("Order Qty Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderqtyoptional", ftypes.UINT32, nil, nil, nil, "Order quantity")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_unsolicited_ack_subscription = ProtoField.new("Order Unsolicited Ack Subscription", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderunsolicitedacksubscription", ftypes.UINT8, nil, nil, nil, "orderUnsolicitedAckSubscription")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.origclordid", ftypes.UINT64, nil, nil, nil, "origClOrdId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orig_cl_ord_id_optional = ProtoField.new("Orig Cl Ord Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.origclordidoptional", ftypes.UINT64, nil, nil, nil, "origClOrdId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orp_enabled = ProtoField.new("Orp Enabled", "iex.iexoptions.binaryorderentry.sbe.v1.03.orpenabled", ftypes.UINT8, nil, nil, nil, "ORPEnabled")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.osi_symbol = ProtoField.new("Osi Symbol", "iex.iexoptions.binaryorderentry.sbe.v1.03.osisymbol", ftypes.STRING, nil, nil, nil, "osiSymbol")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.packet_length = ProtoField.new("Packet Length", "iex.iexoptions.binaryorderentry.sbe.v1.03.packetlength", ftypes.UINT16, nil, nil, nil, "Number of bytes after this field until the next packet")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.percentage_limit = ProtoField.new("Percentage Limit", "iex.iexoptions.binaryorderentry.sbe.v1.03.percentagelimit", ftypes.UINT32, nil, nil, nil, "percentageLimit")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_4 = ProtoField.new("Price Price 4", "iex.iexoptions.binaryorderentry.sbe.v1.03.priceprice4", ftypes.DOUBLE, nil, nil, nil, "price")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_4_optional = ProtoField.new("Price Price 4 Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.priceprice4optional", ftypes.DOUBLE, nil, nil, nil, "price")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_8 = ProtoField.new("Price Price 8", "iex.iexoptions.binaryorderentry.sbe.v1.03.priceprice8", ftypes.DOUBLE, nil, nil, nil, "price")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_8_optional = ProtoField.new("Price Price 8 Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.priceprice8optional", ftypes.DOUBLE, nil, nil, nil, "price")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_group = ProtoField.new("Purge Ack Message Custom Group Ids Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgeackmessagecustomgroupidsgroup", ftypes.STRING, nil, nil, nil, "customGroupIds")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_groups = ProtoField.new("Purge Ack Message Custom Group Ids Groups", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgeackmessagecustomgroupidsgroups", ftypes.STRING, nil, nil, nil, "customGroupIds Block")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_group = ProtoField.new("Purge Request Message Custom Group Ids Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgerequestmessagecustomgroupidsgroup", ftypes.STRING, nil, nil, nil, "customGroupIds")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_groups = ProtoField.new("Purge Request Message Custom Group Ids Groups", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgerequestmessagecustomgroupidsgroups", ftypes.STRING, nil, nil, nil, "customGroupIds Block")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_acks_group_encoding = ProtoField.new("Quote Acks Group Encoding", "iex.iexoptions.binaryorderentry.sbe.v1.03.quoteacksgroupencoding", ftypes.STRING, nil, nil, nil, "quoteAcksGroupEncoding")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_relief_mult = ProtoField.new("Quote Relief Mult", "iex.iexoptions.binaryorderentry.sbe.v1.03.quotereliefmult", ftypes.UINT32, nil, nil, nil, "quoteReliefMult")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_type = ProtoField.new("Quote Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.quotetype", ftypes.INT8, nil, nil, nil, "Type of quote")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_unsolicited_ack_subscription = ProtoField.new("Quote Unsolicited Ack Subscription", "iex.iexoptions.binaryorderentry.sbe.v1.03.quoteunsolicitedacksubscription", ftypes.UINT8, nil, nil, nil, "quoteUnsolicitedAckSubscription")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_updates_group_encoding = ProtoField.new("Quote Updates Group Encoding", "iex.iexoptions.binaryorderentry.sbe.v1.03.quoteupdatesgroupencoding", ftypes.STRING, nil, nil, nil, "quoteUpdatesGroupEncoding")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason = ProtoField.new("Reason", "iex.iexoptions.binaryorderentry.sbe.v1.03.reason", ftypes.UINT8)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason_code = ProtoField.new("Reason Code", "iex.iexoptions.binaryorderentry.sbe.v1.03.reasoncode", ftypes.UINT8, nil, nil, nil, "reasonCode")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason_code_optional = ProtoField.new("Reason Code Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.reasoncodeoptional", ftypes.UINT8, nil, nil, nil, "reasonCode")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reject_type = ProtoField.new("Reject Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.rejecttype", ftypes.INT8, nil, nil, nil, "rejectType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reserved = ProtoField.new("Reserved", "iex.iexoptions.binaryorderentry.sbe.v1.03.reserved", ftypes.INT8, nil, nil, nil, "Scratchpad – not validated.")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.restatement_reason = ProtoField.new("Restatement Reason", "iex.iexoptions.binaryorderentry.sbe.v1.03.restatementreason", ftypes.INT8, nil, nil, nil, "restatementReason")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_ack_type = ProtoField.new("Risk Ack Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskacktype", ftypes.INT8, nil, nil, nil, "riskAckType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action = ProtoField.new("Risk Action", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskaction", ftypes.INT8, nil, nil, nil, "riskAction")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action_optional = ProtoField.new("Risk Action Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskactionoptional", ftypes.INT8, nil, nil, nil, "riskAction")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control = ProtoField.new("Risk Control", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskcontrol", ftypes.INT8, nil, nil, nil, "riskControl")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_optional = ProtoField.new("Risk Control Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskcontroloptional", ftypes.INT8, nil, nil, nil, "riskControl")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_status = ProtoField.new("Risk Control Status", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskcontrolstatus", ftypes.INT8, nil, nil, nil, "riskControlStatus")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.routing_firm_id = ProtoField.new("Routing Firm Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.routingfirmid", ftypes.STRING, nil, nil, nil, "routingFirmId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.schema_id = ProtoField.new("Schema Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message (10000 market data, 20000 session, 20001 order entry business)")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.send_time_utc = ProtoField.new("Send Time", "iex.iexoptions.binaryorderentry.sbe.v1.03.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "sendTime")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.send_time = ProtoField.new("Send Time", "iex.iexoptions.binaryorderentry.sbe.v1.03.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "sendTime")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sequence = ProtoField.new("Sequence", "iex.iexoptions.binaryorderentry.sbe.v1.03.sequence", ftypes.UINT32)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_sbe_message = ProtoField.new("Server Sbe Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.serversbemessage", ftypes.STRING, nil, nil, nil, "Iex Options length-framed Sbe Message sent by Iex Options to the User")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.session_info_group_encoding = ProtoField.new("Session Info Group Encoding", "iex.iexoptions.binaryorderentry.sbe.v1.03.sessioninfogroupencoding", ftypes.STRING, nil, nil, nil, "sessionInfoGroupEncoding")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.side = ProtoField.new("Side", "iex.iexoptions.binaryorderentry.sbe.v1.03.side", ftypes.INT8)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.side_optional = ProtoField.new("Side Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.sideoptional", ftypes.INT8, nil, nil, nil, "side")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.start_sequence = ProtoField.new("Start Sequence", "iex.iexoptions.binaryorderentry.sbe.v1.03.startsequence", ftypes.UINT32, nil, nil, nil, "startSequence")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.status = ProtoField.new("Status", "iex.iexoptions.binaryorderentry.sbe.v1.03.status", ftypes.UINT8)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.strike_price = ProtoField.new("Strike Price", "iex.iexoptions.binaryorderentry.sbe.v1.03.strikeprice", ftypes.DOUBLE, nil, nil, nil, "strikePrice")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_group = ProtoField.new("Sub Sessions Group", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionsgroup", ftypes.STRING, nil, nil, nil, "SubSessions")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_groups = ProtoField.new("Sub Sessions Groups", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionsgroups", ftypes.STRING, nil, nil, nil, "SubSessions Block")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_id = ProtoField.new("Subsession Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionid", ftypes.UINT64, nil, nil, nil, "subsessionId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_type = ProtoField.new("Subsession Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessiontype", ftypes.INT8, nil, nil, nil, "subsessionType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.target_party_id = ProtoField.new("Target Party Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.targetpartyid", ftypes.STRING, nil, nil, nil, "targetPartyId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.template_id = ProtoField.new("Template Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.throttle_indicator = ProtoField.new("Throttle Indicator", "iex.iexoptions.binaryorderentry.sbe.v1.03.throttleindicator", ftypes.INT8, nil, nil, nil, "throttleIndicator")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.throttle_indicator_optional = ProtoField.new("Throttle Indicator Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.throttleindicatoroptional", ftypes.INT8, nil, nil, nil, "throttleIndicator")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_in_force = ProtoField.new("Time In Force", "iex.iexoptions.binaryorderentry.sbe.v1.03.timeinforce", ftypes.INT8, nil, nil, nil, "timeInForce")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_in_force_optional = ProtoField.new("Time In Force Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.timeinforceoptional", ftypes.INT8, nil, nil, nil, "timeInForce")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_limit = ProtoField.new("Time Limit", "iex.iexoptions.binaryorderentry.sbe.v1.03.timelimit", ftypes.UINT64, nil, nil, nil, "timeLimit")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.timestamp_utc = ProtoField.new("Timestamp", "iex.iexoptions.binaryorderentry.sbe.v1.03.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.timestamp = ProtoField.new("Timestamp", "iex.iexoptions.binaryorderentry.sbe.v1.03.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.token = ProtoField.new("Token", "iex.iexoptions.binaryorderentry.sbe.v1.03.token", ftypes.STRING)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_id = ProtoField.new("Trade Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradeid", ftypes.UINT64, nil, nil, nil, "tradeId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_id_optional = ProtoField.new("Trade Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradeidoptional", ftypes.UINT64, nil, nil, nil, "tradeId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_liquidity_indicator = ProtoField.new("Trade Liquidity Indicator", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradeliquidityindicator", ftypes.INT8, nil, nil, nil, "tradeLiquidityIndicator")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_ref_id = ProtoField.new("Trade Ref Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.traderefid", ftypes.UINT64, nil, nil, nil, "tradeRefId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trading_ring = ProtoField.new("Trading Ring", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradingring", ftypes.INT8, nil, nil, nil, "tradingRing")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trading_ring_optional = ProtoField.new("Trading Ring Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradingringoptional", ftypes.INT8, nil, nil, nil, "tradingRing")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.transact_time_utc = ProtoField.new("Transact Time", "iex.iexoptions.binaryorderentry.sbe.v1.03.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "transactTime")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.transact_time = ProtoField.new("Transact Time", "iex.iexoptions.binaryorderentry.sbe.v1.03.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "transactTime")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_id = ProtoField.new("Underlying Id", "iex.iexoptions.binaryorderentry.sbe.v1.03.underlyingid", ftypes.UINT32, nil, nil, nil, "underlyingId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_id_optional = ProtoField.new("Underlying Id Optional", "iex.iexoptions.binaryorderentry.sbe.v1.03.underlyingidoptional", ftypes.UINT32, nil, nil, nil, "underlyingId")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "iex.iexoptions.binaryorderentry.sbe.v1.03.underlyingsymbol", ftypes.STRING, nil, nil, nil, "underlyingSymbol")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.user_session_status = ProtoField.new("User Session Status", "iex.iexoptions.binaryorderentry.sbe.v1.03.usersessionstatus", ftypes.INT8, nil, nil, nil, "userSessionStatus")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.user_session_type = ProtoField.new("User Session Type", "iex.iexoptions.binaryorderentry.sbe.v1.03.usersessiontype", ftypes.INT8, nil, nil, nil, "userSessionType")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.version = ProtoField.new("Version", "iex.iexoptions.binaryorderentry.sbe.v1.03.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Framing
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_packet = ProtoField.new("Client Packet", "iex.iexoptions.binaryorderentry.sbe.v1.03.clientpacket", ftypes.STRING, nil, nil, nil, "Iex Options Binary Session Tcp Packet sent by the User to Iex Options")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.message_header = ProtoField.new("Message Header", "iex.iexoptions.binaryorderentry.sbe.v1.03.messageheader", ftypes.STRING, nil, nil, nil, "Iex Options Sbe message header — message identifiers and length of message root")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_packet = ProtoField.new("Server Packet", "iex.iexoptions.binaryorderentry.sbe.v1.03.serverpacket", ftypes.STRING, nil, nil, nil, "Iex Options Binary Session Tcp Packet sent by Iex Options to the User")

-- Iex IexOptions BinaryOrderEntry 1.03 Application Messages
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.application_layer_reject_message = ProtoField.new("Application Layer Reject Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.applicationlayerrejectmessage", ftypes.STRING, nil, nil, nil, "ApplicationLayerRejectMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message = ProtoField.new("Bulk Quote Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.bulkquoteackmessage", ftypes.STRING, nil, nil, nil, "BulkQuoteAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.execution_report_message = ProtoField.new("Execution Report Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.executionreportmessage", ftypes.STRING, nil, nil, nil, "ExecutionReportMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.gateway_heartbeat_message = ProtoField.new("Gateway Heartbeat Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.gatewayheartbeatmessage", ftypes.STRING, nil, nil, nil, "GatewayHeartbeatMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_ref_data_message = ProtoField.new("Instrument Ref Data Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.instrumentrefdatamessage", ftypes.STRING, nil, nil, nil, "InstrumentRefDataMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.login_request_message = ProtoField.new("Login Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.loginrequestmessage", ftypes.STRING, nil, nil, nil, "LoginRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.login_response_message = ProtoField.new("Login Response Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.loginresponsemessage", ftypes.STRING, nil, nil, nil, "LoginResponseMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_maker_symbol_appointment_message = ProtoField.new("Market Maker Symbol Appointment Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.marketmakersymbolappointmentmessage", ftypes.STRING, nil, nil, nil, "MarketMakerSymbolAppointmentMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mass_cancel_ack_message = ProtoField.new("Mass Cancel Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.masscancelackmessage", ftypes.STRING, nil, nil, nil, "MassCancelAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mass_cancel_request_message = ProtoField.new("Mass Cancel Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.masscancelrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_configuration_acknowledgement_message = ProtoField.new("Mpid Configuration Acknowledgement Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.mpidconfigurationacknowledgementmessage", ftypes.STRING, nil, nil, nil, "MPIDConfigurationAcknowledgementMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message = ProtoField.new("New Bulk Quote Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.newbulkquotemessage", ftypes.STRING, nil, nil, nil, "NewBulkQuoteMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_ioc_quote_ack_message = ProtoField.new("New Ioc Quote Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.newiocquoteackmessage", ftypes.STRING, nil, nil, nil, "NewIocQuoteAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_order_single_message = ProtoField.new("New Order Single Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.newordersinglemessage", ftypes.STRING, nil, nil, nil, "NewOrderSingleMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_ack_message = ProtoField.new("Order Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.orderackmessage", ftypes.STRING, nil, nil, nil, "OrderAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_ack_message = ProtoField.new("Order Cancel Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.ordercancelackmessage", ftypes.STRING, nil, nil, nil, "OrderCancelAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_replace_request_message = ProtoField.new("Order Cancel Replace Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.ordercancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelReplaceRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message = ProtoField.new("Purge Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgeackmessage", ftypes.STRING, nil, nil, nil, "PurgeAckMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message = ProtoField.new("Purge Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgerequestmessage", ftypes.STRING, nil, nil, nil, "PurgeRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_canceled_message = ProtoField.new("Quote Canceled Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.quotecanceledmessage", ftypes.STRING, nil, nil, nil, "QuoteCanceledMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_restated_message = ProtoField.new("Quote Restated Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.quoterestatedmessage", ftypes.STRING, nil, nil, nil, "QuoteRestatedMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action_request_message = ProtoField.new("Risk Action Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskactionrequestmessage", ftypes.STRING, nil, nil, nil, "RiskActionRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_acknowledgment_message = ProtoField.new("Risk Control Acknowledgment Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskcontrolacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "RiskControlAcknowledgmentMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_alert_message = ProtoField.new("Risk Control Alert Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.riskcontrolalertmessage", ftypes.STRING, nil, nil, nil, "RiskControlAlertMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_limit_update_request_message = ProtoField.new("Risk Limit Update Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.risklimitupdaterequestmessage", ftypes.STRING, nil, nil, nil, "RiskLimitUpdateRequestMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sequenced_message_header_message = ProtoField.new("Sequenced Message Header Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.sequencedmessageheadermessage", ftypes.STRING, nil, nil, nil, "SequencedMessageHeaderMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.session_configuration_acknowledgement_message = ProtoField.new("Session Configuration Acknowledgement Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.sessionconfigurationacknowledgementmessage", ftypes.STRING, nil, nil, nil, "SessionConfigurationAcknowledgementMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_join_message = ProtoField.new("Subsession Join Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionjoinmessage", ftypes.STRING, nil, nil, nil, "SubsessionJoinMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_join_response_message = ProtoField.new("Subsession Join Response Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionjoinresponsemessage", ftypes.STRING, nil, nil, nil, "SubsessionJoinResponseMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_leave_message = ProtoField.new("Subsession Leave Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionleavemessage", ftypes.STRING, nil, nil, nil, "SubsessionLeaveMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_leave_response_message = ProtoField.new("Subsession Leave Response Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionleaveresponsemessage", ftypes.STRING, nil, nil, nil, "SubsessionLeaveResponseMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.terminate_message = ProtoField.new("Terminate Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.terminatemessage", ftypes.STRING, nil, nil, nil, "TerminateMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_bust_correct_message = ProtoField.new("Trade Bust Correct Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.tradebustcorrectmessage", ftypes.STRING, nil, nil, nil, "TradeBustCorrectMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_ref_data_message = ProtoField.new("Underlying Ref Data Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.underlyingrefdatamessage", ftypes.STRING, nil, nil, nil, "UnderlyingRefDataMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.unsolicited_modify_ack_message = ProtoField.new("Unsolicited Modify Ack Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.unsolicitedmodifyackmessage", ftypes.STRING, nil, nil, nil, "UnsolicitedModifyAckMessage")

-- Iex IexOptions BinaryOrderEntry 1.03 Schema Messages
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_business_message = ProtoField.new("Client Business Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.clientbusinessmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.business (schema id 20001)")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_session_message = ProtoField.new("Client Session Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.clientsessionmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.session (schema id 20000)")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_business_message = ProtoField.new("Server Business Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.serverbusinessmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.business (schema id 20001)")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_session_message = ProtoField.new("Server Session Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.serversessionmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.session (schema id 20000)")

-- Iex IexOptions BinaryOrderEntry 1.03 Session Messages
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_heartbeat_message = ProtoField.new("Client Heartbeat Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.clientheartbeatmessage", ftypes.BYTES, nil, nil, nil, "ClientHeartbeatMessage")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.logout_request_message = ProtoField.new("Logout Request Message", "iex.iexoptions.binaryorderentry.sbe.v1.03.logoutrequestmessage", ftypes.BYTES, nil, nil, nil, "LogoutRequestMessage")

-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Generated Fields
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_group_index = ProtoField.new("Bulk Quote Ack Message Quote Acks Group Index", "iex.iexoptions.binaryorderentry.sbe.v1.03.bulkquoteackmessagequoteacksgroupindex", ftypes.UINT16)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_group_index = ProtoField.new("New Bulk Quote Message Quote Updates Group Index", "iex.iexoptions.binaryorderentry.sbe.v1.03.newbulkquotemessagequoteupdatesgroupindex", ftypes.UINT16)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_group_index = ProtoField.new("Purge Ack Message Custom Group Ids Group Index", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgeackmessagecustomgroupidsgroupindex", ftypes.UINT16)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_group_index = ProtoField.new("Purge Request Message Custom Group Ids Group Index", "iex.iexoptions.binaryorderentry.sbe.v1.03.purgerequestmessagecustomgroupidsgroupindex", ftypes.UINT16)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_group_index = ProtoField.new("Sub Sessions Group Index", "iex.iexoptions.binaryorderentry.sbe.v1.03.subsessionsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.undecoded = ProtoExpert.new("iex.iexoptions.binaryorderentry.sbe.v1.03.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.trailing_bytes = ProtoExpert.new("iex.iexoptions.binaryorderentry.sbe.v1.03.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.packet_length_too_small = ProtoExpert.new("iex.iexoptions.binaryorderentry.sbe.v1.03.packetlengthtoosmall", "Packet Length too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format = 3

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

-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.schema_messages = true
show.structs = true
show.indexes = true

-- Register Iex IexOptions BinaryOrderEntry Sbe 1.03 Show Options
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_schema_messages = Pref.bool("Show Schema Messages", show.schema_messages, "Parse and add Schema Messages to protocol tree")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_application_messages then
    show.application_messages = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_application_messages
  end
  if show.headers ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_headers then
    show.headers = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_headers
  end
  if show.repeating_groups ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_repeating_groups then
    show.repeating_groups = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_repeating_groups
  end
  if show.schema_messages ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_schema_messages then
    show.schema_messages = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_schema_messages
  end
  if show.structs ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_structs then
    show.structs = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_structs
  end
  if show.indexes ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_indexes then
    show.indexes = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.show_indexes
  end
  if iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format ~= omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.timestamp_format then
    iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.timestamp_format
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
-- Iex IexOptions BinaryOrderEntry Sbe 1.03 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account Account Optional: account

iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional = {}

-- Size: Account Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size = 16

-- Display: Account Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Account Optional: No Value"
  end

  return "Account Account Optional: "..value
end

-- Dissect: Account Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account Account Optional: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.account_account_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account String 16 Optional: account

iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional = {}

-- Size: Account String 16 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.size = 16

-- Display: Account String 16 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account String 16 Optional: No Value"
  end

  return "Account String 16 Optional: "..value
end

-- Dissect: Account String 16 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account String 16 Optional: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.account_string_16_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ack Style Mass Cancel Ack Style: ackStyle

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style = {}

-- Size: Ack Style Mass Cancel Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.size = 1

-- Parse: Ack Style Mass Cancel Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.parse = TvbRange.uint

-- Display: Ack Style Mass Cancel Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.labels = {
  [0] = "Ack Style Mass Cancel Ack Style: Single Ack (0)",
  [1] = "Ack Style Mass Cancel Ack Style: Per Order Ack And Single Ack (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.labels[value] or "Ack Style Mass Cancel Ack Style: Unknown("..value..")"
end

-- Dissect: Ack Style Mass Cancel Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_style_mass_cancel_ack_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ack Style Purge Request Ack Style: ackStyle

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style = {}

-- Size: Ack Style Purge Request Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.size = 1

-- Parse: Ack Style Purge Request Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.parse = TvbRange.uint

-- Display: Ack Style Purge Request Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.labels = {
  [0] = "Ack Style Purge Request Ack Style: Single Ack (0)",
  [1] = "Ack Style Purge Request Ack Style: Single Ack With Mmqs (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.labels[value] or "Ack Style Purge Request Ack Style: Unknown("..value..")"
end

-- Dissect: Ack Style Purge Request Ack Style
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_style_purge_request_ack_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ack Type

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type = {}

-- Size: Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size = 1

-- Parse: Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.parse = TvbRange.int

-- Display: Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.labels = {
  [1] = "Ack Type: New Interest (1)",
  [2] = "Ack Type: Pending Cancel (2)",
  [3] = "Ack Type: Canceled (3)",
  [4] = "Ack Type: Pending Replace (4)",
  [5] = "Ack Type: Replaced (5)",
  [6] = "Ack Type: Individual Market Maker Quote Reject (6)",
  [7] = "Ack Type: Unsolicited Reprice Price Adjust (7)",
  [8] = "Ack Type: Unsolicited Reprice Orp (8)",
  [9] = "Ack Type: Unsolicited Cancel Orp (9)",
  [10] = "Ack Type: Market Maker Quote Not Modified (10)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.labels[value] or "Ack Type: Unknown("..value..")"
end

-- Dissect: Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ack_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aiq

iex_iexoptions_binaryorderentry_sbe_v1_03.aiq = {}

-- Size: Aiq
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size = 3

-- Display: Aiq
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Aiq: No Value"
  end

  return "Aiq: "..value
end

-- Dissect: Aiq
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Aiq: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.aiq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aiq Default

iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default = {}

-- Size: Aiq Default
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.size = 3

-- Display: Aiq Default
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Aiq Default: No Value"
  end

  return "Aiq Default: "..value
end

-- Dissect: Aiq Default
iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Aiq Default: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.aiq_default, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Allow Iso Day

iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day = {}

-- Size: Allow Iso Day
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.size = 1

-- Parse: Allow Iso Day
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.parse = TvbRange.uint

-- Display: Allow Iso Day
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.display = function(value)
  if value == 0 then
    return "Allow Iso Day: False (0)"
  end
  if value == 1 then
    return "Allow Iso Day: True (1)"
  end
  if value == 255 then
    return "Allow Iso Day: No Value"
  end

  return "Allow Iso Day: Unknown("..value..")"
end

-- Dissect: Allow Iso Day
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_iso_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Allow Isoioc

iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc = {}

-- Size: Allow Isoioc
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.size = 1

-- Parse: Allow Isoioc
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.parse = TvbRange.uint

-- Display: Allow Isoioc
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.display = function(value)
  if value == 0 then
    return "Allow Isoioc: False (0)"
  end
  if value == 1 then
    return "Allow Isoioc: True (1)"
  end
  if value == 255 then
    return "Allow Isoioc: No Value"
  end

  return "Allow Isoioc: Unknown("..value..")"
end

-- Dissect: Allow Isoioc
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_isoioc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Allow Market Orders

iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders = {}

-- Size: Allow Market Orders
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.size = 1

-- Parse: Allow Market Orders
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.parse = TvbRange.uint

-- Display: Allow Market Orders
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.display = function(value)
  if value == 0 then
    return "Allow Market Orders: False (0)"
  end
  if value == 1 then
    return "Allow Market Orders: True (1)"
  end
  if value == 255 then
    return "Allow Market Orders: No Value"
  end

  return "Allow Market Orders: Unknown("..value..")"
end

-- Dissect: Allow Market Orders
iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.allow_market_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appointment Status

iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status = {}

-- Size: Appointment Status
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.size = 1

-- Parse: Appointment Status
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.parse = TvbRange.int

-- Display: Appointment Status
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.labels = {
  [0] = "Appointment Status: Not Appointed (0)",
  [1] = "Appointment Status: Appointed (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.labels[value] or "Appointment Status: Unknown("..value..")"
end

-- Dissect: Appointment Status
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.appointment_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appointment Type

iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type = {}

-- Size: Appointment Type
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.size = 1

-- Parse: Appointment Type
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.parse = TvbRange.int

-- Display: Appointment Type
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.labels = {
  [1] = "Appointment Type: Registered Market Maker (1)",
  [2] = "Appointment Type: Directed Market Maker (2)",
  [3] = "Appointment Type: Specialist (3)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.labels[value] or "Appointment Type: Unknown("..value..")"
end

-- Dissect: Appointment Type
iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.appointment_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attributed Quote

iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote = {}

-- Size: Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.size = 1

-- Parse: Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.parse = TvbRange.int

-- Display: Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.labels = {
  [1] = "Attributed Quote: Sum (1)",
  [2] = "Attributed Quote: Order Info Capacity (2)",
  [3] = "Attributed Quote: Order Info Mpid (3)",
  [4] = "Attributed Quote: Order Info Capacity Mpid (4)",
  [5] = "Attributed Quote: Do Not Use Sum (5)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.labels[value] or "Attributed Quote: Unknown("..value..")"
end

-- Dissect: Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.attributed_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attributed Quote Optional: attributedQuote

iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional = {}

-- Size: Attributed Quote Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.size = 1

-- Parse: Attributed Quote Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.parse = TvbRange.int

-- Display: Attributed Quote Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.display = function(value)
  if value == 1 then
    return "Attributed Quote Optional: Sum (1)"
  end
  if value == 2 then
    return "Attributed Quote Optional: Order Info Capacity (2)"
  end
  if value == 3 then
    return "Attributed Quote Optional: Order Info Mpid (3)"
  end
  if value == 4 then
    return "Attributed Quote Optional: Order Info Capacity Mpid (4)"
  end
  if value == 5 then
    return "Attributed Quote Optional: Do Not Use Sum (5)"
  end
  if value == -128 then
    return "Attributed Quote Optional: No Value"
  end

  return "Attributed Quote Optional: Unknown("..value..")"
end

-- Dissect: Attributed Quote Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.attributed_quote_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id

iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id = {}

-- Size: Auction Id
iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size = 4

-- Parse: Auction Id
iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.parse = TvbRange.le_uint

-- Display: Auction Id
iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Auction Id: No Value"
  end

  return "Auction Id: "..value
end

-- Dissect: Auction Id
iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of the message root before repeating groups or variable-length fields

iex_iexoptions_binaryorderentry_sbe_v1_03.block_length = {}

-- Size: Block Length
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.size = 2

-- Parse: Block Length
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.parse = TvbRange.le_uint

-- Display: Block Length
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length Short: blockLength

iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short = {}

-- Size: Block Length Short
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size = 1

-- Parse: Block Length Short
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.block_length_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Blocked By Breach Indicator

iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator = {}

-- Size: Blocked By Breach Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.size = 1

-- Parse: Blocked By Breach Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.parse = TvbRange.int

-- Display: Blocked By Breach Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.display = function(value)
  if value == 0 then
    return "Blocked By Breach Indicator: Not Blocked (0)"
  end
  if value == 1 then
    return "Blocked By Breach Indicator: Blocked (1)"
  end
  if value == -128 then
    return "Blocked By Breach Indicator: No Value"
  end

  return "Blocked By Breach Indicator: Unknown("..value..")"
end

-- Dissect: Blocked By Breach Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.blocked_by_breach_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulk Action

iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action = {}

-- Size: Bulk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size = 1

-- Parse: Bulk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.parse = TvbRange.uint

-- Display: Bulk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.labels = {
  [0] = "Bulk Action: Cancel (0)",
  [1] = "Bulk Action: Cancel And Block (1)",
  [2] = "Bulk Action: Unblock (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.labels[value] or "Bulk Action: Unknown("..value..")"
end

-- Dissect: Bulk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bust Or Correction

iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction = {}

-- Size: Bust Or Correction
iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.size = 1

-- Parse: Bust Or Correction
iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.parse = TvbRange.int

-- Display: Bust Or Correction
iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.labels = {
  [0] = "Bust Or Correction: Trade Bust (0)",
  [1] = "Bust Or Correction: Trade Correction (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.labels[value] or "Bust Or Correction: Unknown("..value..")"
end

-- Dissect: Bust Or Correction
iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bust_or_correction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Count

iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count = {}

-- Size: Cancel Count
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.size = 4

-- Parse: Cancel Count
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.parse = TvbRange.le_uint

-- Display: Cancel Count
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.display = function(value)
  return "Cancel Count: "..value
end

-- Dissect: Cancel Count
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Instead Of Slide

iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide = {}

-- Size: Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.size = 1

-- Parse: Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.parse = TvbRange.int

-- Display: Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.labels = {
  [0] = "Cancel Instead Of Slide: Slide (0)",
  [1] = "Cancel Instead Of Slide: Cancel (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.labels[value] or "Cancel Instead Of Slide: Unknown("..value..")"
end

-- Dissect: Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_instead_of_slide, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Instead Of Slide Optional: cancelInsteadOfSlide

iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional = {}

-- Size: Cancel Instead Of Slide Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.size = 1

-- Parse: Cancel Instead Of Slide Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.parse = TvbRange.int

-- Display: Cancel Instead Of Slide Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.display = function(value)
  if value == 0 then
    return "Cancel Instead Of Slide Optional: Slide (0)"
  end
  if value == 1 then
    return "Cancel Instead Of Slide Optional: Cancel (1)"
  end
  if value == -128 then
    return "Cancel Instead Of Slide Optional: No Value"
  end

  return "Cancel Instead Of Slide Optional: Unknown("..value..")"
end

-- Dissect: Cancel Instead Of Slide Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_instead_of_slide_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel On Disconnect

iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect = {}

-- Size: Cancel On Disconnect
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.size = 1

-- Parse: Cancel On Disconnect
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.parse = TvbRange.int

-- Display: Cancel On Disconnect
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.display = function(value)
  if value == 0 then
    return "Cancel On Disconnect: Off (0)"
  end
  if value == 1 then
    return "Cancel On Disconnect: On (1)"
  end
  if value == -128 then
    return "Cancel On Disconnect: No Value"
  end

  return "Cancel On Disconnect: Unknown("..value..")"
end

-- Dissect: Cancel On Disconnect
iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cancel_on_disconnect, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id

iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id = {}

-- Size: Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size = 8

-- Parse: Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.parse = TvbRange.le_uint64

-- Display: Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id Optional: clOrdId

iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional = {}

-- Size: Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.size = 8

-- Parse: Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.parse = TvbRange.le_uint64

-- Display: Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Cl Ord Id Optional: No Value"
  end

  return "Cl Ord Id Optional: "..value
end

-- Dissect: Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cl_ord_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account

iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account = {}

-- Size: Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.size = 4

-- Display: Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account Optional: clearingAccount

iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional = {}

-- Size: Clearing Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size = 4

-- Display: Clearing Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account Optional: No Value"
  end

  return "Clearing Account Optional: "..value
end

-- Dissect: Clearing Account Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account Optional: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_account_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Firm

iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm = {}

-- Size: Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size = 4

-- Parse: Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.parse = TvbRange.le_uint

-- Display: Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only

iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only = {}

-- Size: Closing Only
iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.size = 1

-- Parse: Closing Only
iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.parse = TvbRange.uint

-- Display: Closing Only
iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.labels = {
  [0] = "Closing Only: False (0)",
  [1] = "Closing Only: True (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.labels[value] or "Closing Only: Unknown("..value..")"
end

-- Dissect: Closing Only
iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.closing_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Clearing Account

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account = {}

-- Size: Contra Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.size = 4

-- Display: Contra Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Clearing Account: No Value"
  end

  return "Contra Clearing Account: "..value
end

-- Dissect: Contra Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Clearing Account: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Clearing Firm

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm = {}

-- Size: Contra Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.size = 4

-- Parse: Contra Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.parse = TvbRange.le_uint

-- Display: Contra Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Contra Clearing Firm: No Value"
  end

  return "Contra Clearing Firm: "..value
end

-- Dissect: Contra Clearing Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_clearing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Customer Or Firm

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm = {}

-- Size: Contra Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.size = 1

-- Parse: Contra Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.parse = TvbRange.int

-- Display: Contra Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.labels = {
  [0] = "Contra Customer Or Firm: Customer (0)",
  [1] = "Contra Customer Or Firm: Firm (1)",
  [2] = "Contra Customer Or Firm: Broker Dealer (2)",
  [3] = "Contra Customer Or Firm: Market Maker (3)",
  [4] = "Contra Customer Or Firm: Away Market Maker (4)",
  [5] = "Contra Customer Or Firm: Prof Customer (5)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.labels[value] or "Contra Customer Or Firm: Unknown("..value..")"
end

-- Dissect: Contra Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_customer_or_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Mpid

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid = {}

-- Size: Contra Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.size = 4

-- Display: Contra Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Mpid: No Value"
  end

  return "Contra Mpid: "..value
end

-- Dissect: Contra Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Occ Id

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id = {}

-- Size: Contra Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.size = 5

-- Display: Contra Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Occ Id: No Value"
  end

  return "Contra Occ Id: "..value
end

-- Dissect: Contra Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_occ_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Open Close

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close = {}

-- Size: Contra Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.size = 1

-- Parse: Contra Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.parse = TvbRange.int

-- Display: Contra Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.labels = {
  [0] = "Contra Open Close: Open (0)",
  [1] = "Contra Open Close: Close (1)",
  [2] = "Contra Open Close: Not Applicable (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.labels[value] or "Contra Open Close: Unknown("..value..")"
end

-- Dissect: Contra Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.contra_open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Limit

iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit = {}

-- Size: Count Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.size = 4

-- Parse: Count Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.parse = TvbRange.le_uint

-- Display: Count Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Count Limit: No Value"
  end

  return "Count Limit: "..value
end

-- Dissect: Count Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.count_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty

iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty = {}

-- Size: Cum Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.size = 4

-- Parse: Cum Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.parse = TvbRange.le_uint

-- Display: Cum Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Capacity Weight

iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight = {}

-- Size: Cust Capacity Weight
iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.size = 1

-- Parse: Cust Capacity Weight
iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.parse = TvbRange.uint

-- Display: Cust Capacity Weight
iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Cust Capacity Weight: No Value"
  end

  return "Cust Capacity Weight: "..value
end

-- Dissect: Cust Capacity Weight
iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.cust_capacity_weight, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Custom Group Id: Custom group identifier

iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id = {}

-- Size: Custom Group Id
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.size = 2

-- Parse: Custom Group Id
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.parse = TvbRange.le_uint

-- Display: Custom Group Id
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.display = function(value)
  return "Custom Group Id: "..value
end

-- Dissect: Custom Group Id
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Custom Group Id Optional: customGroupId

iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional = {}

-- Size: Custom Group Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size = 2

-- Parse: Custom Group Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.parse = TvbRange.le_uint

-- Display: Custom Group Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Custom Group Id Optional: No Value"
  end

  return "Custom Group Id Optional: "..value
end

-- Dissect: Custom Group Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Or Firm

iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm = {}

-- Size: Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.size = 1

-- Parse: Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.parse = TvbRange.int

-- Display: Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.labels = {
  [0] = "Customer Or Firm: Customer (0)",
  [1] = "Customer Or Firm: Firm (1)",
  [2] = "Customer Or Firm: Broker Dealer (2)",
  [3] = "Customer Or Firm: Market Maker (3)",
  [4] = "Customer Or Firm: Away Market Maker (4)",
  [5] = "Customer Or Firm: Prof Customer (5)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.labels[value] or "Customer Or Firm: Unknown("..value..")"
end

-- Dissect: Customer Or Firm
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.customer_or_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Or Firm Optional: customerOrFirm

iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional = {}

-- Size: Customer Or Firm Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.size = 1

-- Parse: Customer Or Firm Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.parse = TvbRange.int

-- Display: Customer Or Firm Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.display = function(value)
  if value == 0 then
    return "Customer Or Firm Optional: Customer (0)"
  end
  if value == 1 then
    return "Customer Or Firm Optional: Firm (1)"
  end
  if value == 2 then
    return "Customer Or Firm Optional: Broker Dealer (2)"
  end
  if value == 3 then
    return "Customer Or Firm Optional: Market Maker (3)"
  end
  if value == 4 then
    return "Customer Or Firm Optional: Away Market Maker (4)"
  end
  if value == 5 then
    return "Customer Or Firm Optional: Prof Customer (5)"
  end
  if value == -128 then
    return "Customer Or Firm Optional: No Value"
  end

  return "Customer Or Firm Optional: Unknown("..value..")"
end

-- Dissect: Customer Or Firm Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.customer_or_firm_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Account

iex_iexoptions_binaryorderentry_sbe_v1_03.default_account = {}

-- Size: Default Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.size = 16

-- Display: Default Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Account: No Value"
  end

  return "Default Account: "..value
end

-- Dissect: Default Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Account: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Attributed Quote

iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote = {}

-- Size: Default Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.size = 1

-- Parse: Default Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.parse = TvbRange.int

-- Display: Default Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.display = function(value)
  if value == 1 then
    return "Default Attributed Quote: Sum (1)"
  end
  if value == 2 then
    return "Default Attributed Quote: Order Info Capacity (2)"
  end
  if value == 3 then
    return "Default Attributed Quote: Order Info Mpid (3)"
  end
  if value == 4 then
    return "Default Attributed Quote: Order Info Capacity Mpid (4)"
  end
  if value == 5 then
    return "Default Attributed Quote: Do Not Use Sum (5)"
  end
  if value == -128 then
    return "Default Attributed Quote: No Value"
  end

  return "Default Attributed Quote: Unknown("..value..")"
end

-- Dissect: Default Attributed Quote
iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_attributed_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Cancel Instead Of Slide

iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide = {}

-- Size: Default Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.size = 1

-- Parse: Default Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.parse = TvbRange.uint

-- Display: Default Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.display = function(value)
  if value == 0 then
    return "Default Cancel Instead Of Slide: False (0)"
  end
  if value == 1 then
    return "Default Cancel Instead Of Slide: True (1)"
  end
  if value == 255 then
    return "Default Cancel Instead Of Slide: No Value"
  end

  return "Default Cancel Instead Of Slide: Unknown("..value..")"
end

-- Dissect: Default Cancel Instead Of Slide
iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_cancel_instead_of_slide, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Clearing Account

iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account = {}

-- Size: Default Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.size = 4

-- Display: Default Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Clearing Account: No Value"
  end

  return "Default Clearing Account: "..value
end

-- Dissect: Default Clearing Account
iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Clearing Account: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Mpid

iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid = {}

-- Size: Default Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.size = 4

-- Display: Default Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Mpid: No Value"
  end

  return "Default Mpid: "..value
end

-- Dissect: Default Mpid
iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Mpid: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Optional Data

iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data = {}

-- Size: Default Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.size = 16

-- Display: Default Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Optional Data: No Value"
  end

  return "Default Optional Data: "..value
end

-- Dissect: Default Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Optional Data: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.default_optional_data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delta

iex_iexoptions_binaryorderentry_sbe_v1_03.delta = {}

-- Size: Delta
iex_iexoptions_binaryorderentry_sbe_v1_03.delta.size = 4

-- Parse: Delta
iex_iexoptions_binaryorderentry_sbe_v1_03.delta.parse = TvbRange.le_float

-- Display: Delta
iex_iexoptions_binaryorderentry_sbe_v1_03.delta.display = function(value)
  return "Delta: "..value
end

-- Dissect: Delta
iex_iexoptions_binaryorderentry_sbe_v1_03.delta.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.delta.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.delta.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Inst

iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst = {}

-- Size: Display Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.size = 1

-- Parse: Display Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.parse = TvbRange.int

-- Display: Display Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.display = function(value)
  if value == 1 then
    return "Display Inst: Post Only (1)"
  end
  if value == -128 then
    return "Display Inst: No Value"
  end

  return "Display Inst: Unknown("..value..")"
end

-- Dissect: Display Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.display_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Price

iex_iexoptions_binaryorderentry_sbe_v1_03.display_price = {}

-- Size: Display Price
iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.size = 8

-- Parse: Display Price
iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.parse = TvbRange.le_int64

-- Display: Display Price
iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Display Price: No Value"
  end

  return "Display Price: "..value
end

-- Translate: Display Price
iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Display Price
iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.display_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Effective Limit Price

iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price = {}

-- Size: Effective Limit Price
iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.size = 8

-- Parse: Effective Limit Price
iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.parse = TvbRange.le_int64

-- Display: Effective Limit Price
iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Effective Limit Price: No Value"
  end

  return "Effective Limit Price: "..value
end

-- Translate: Effective Limit Price
iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Effective Limit Price
iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.effective_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence

iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence = {}

-- Size: End Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.size = 4

-- Parse: End Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.parse = TvbRange.le_uint

-- Display: End Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.display = function(value)
  return "End Sequence: "..value
end

-- Dissect: End Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.end_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id

iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id = {}

-- Size: Exec Id
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.size = 8

-- Parse: Exec Id
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Inst

iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst = {}

-- Size: Exec Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.size = 1

-- Parse: Exec Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.parse = TvbRange.int

-- Display: Exec Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.display = function(value)
  if value == 1 then
    return "Exec Inst: Iso (1)"
  end
  if value == 2 then
    return "Exec Inst: Do Not Route (2)"
  end
  if value == -128 then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fee Code

iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code = {}

-- Size: Fee Code
iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.size = 2

-- Display: Fee Code
iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.fee_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id

iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id = {}

-- Size: Instrument Id
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size = 4

-- Parse: Instrument Id
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id Instrument Id Optional: instrumentId

iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional = {}

-- Size: Instrument Id Instrument Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.size = 4

-- Parse: Instrument Id Instrument Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.parse = TvbRange.le_uint

-- Display: Instrument Id Instrument Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Instrument Id Instrument Id Optional: No Value"
  end

  return "Instrument Id Instrument Id Optional: "..value
end

-- Dissect: Instrument Id Instrument Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_id_instrument_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ioc Attribution

iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution = {}

-- Size: Ioc Attribution
iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.size = 1

-- Parse: Ioc Attribution
iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.parse = TvbRange.int

-- Display: Ioc Attribution
iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.display = function(value)
  if value == 1 then
    return "Ioc Attribution: Include Ioc (1)"
  end
  if value == 2 then
    return "Ioc Attribution: Exclude Ioc (2)"
  end
  if value == -128 then
    return "Ioc Attribution: No Value"
  end

  return "Ioc Attribution: Unknown("..value..")"
end

-- Dissect: Ioc Attribution
iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ioc_attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Joined

iex_iexoptions_binaryorderentry_sbe_v1_03.joined = {}

-- Size: Joined
iex_iexoptions_binaryorderentry_sbe_v1_03.joined.size = 1

-- Parse: Joined
iex_iexoptions_binaryorderentry_sbe_v1_03.joined.parse = TvbRange.uint

-- Display: Joined
iex_iexoptions_binaryorderentry_sbe_v1_03.joined.labels = {
  [0] = "Joined: False (0)",
  [1] = "Joined: True (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.joined.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.joined.labels[value] or "Joined: Unknown("..value..")"
end

-- Dissect: Joined
iex_iexoptions_binaryorderentry_sbe_v1_03.joined.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.joined.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.joined.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.joined.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.joined, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Keep Alive

iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive = {}

-- Size: Keep Alive
iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.size = 1

-- Parse: Keep Alive
iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.parse = TvbRange.uint

-- Display: Keep Alive
iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.labels = {
  [0] = "Keep Alive: False (0)",
  [1] = "Keep Alive: True (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.labels[value] or "Keep Alive: Unknown("..value..")"
end

-- Dissect: Keep Alive
iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.keep_alive, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px

iex_iexoptions_binaryorderentry_sbe_v1_03.last_px = {}

-- Size: Last Px
iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.size = 8

-- Parse: Last Px
iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.parse = TvbRange.le_int64

-- Display: Last Px
iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Px
iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty

iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty = {}

-- Size: Last Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.size = 4

-- Parse: Last Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.parse = TvbRange.le_uint

-- Display: Last Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty

iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty = {}

-- Size: Leaves Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size = 4

-- Parse: Leaves Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logon Id

iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id = {}

-- Size: Logon Id
iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.size = 16

-- Display: Logon Id
iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logon Id: No Value"
  end

  return "Logon Id: "..value
end

-- Dissect: Logon Id
iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.logon_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant Id

iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id = {}

-- Size: Market Participant Id
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size = 4

-- Display: Market Participant Id
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Participant Id: No Value"
  end

  return "Market Participant Id: "..value
end

-- Dissect: Market Participant Id
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant Id Optional: marketParticipantId

iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional = {}

-- Size: Market Participant Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size = 4

-- Display: Market Participant Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Participant Id Optional: No Value"
  end

  return "Market Participant Id Optional: "..value
end

-- Dissect: Market Participant Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Participant Id Optional: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_participant_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matching Unit

iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit = {}

-- Size: Matching Unit
iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.size = 2

-- Parse: Matching Unit
iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.parse = TvbRange.le_int

-- Display: Matching Unit
iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.matching_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date = {}

-- Size: Maturity Date
iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.size = 8

-- Display: Maturity Date
iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Date: No Value"
  end

  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Allowable Width

iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width = {}

-- Size: Max Allowable Width
iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.size = 4

-- Parse: Max Allowable Width
iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.parse = TvbRange.le_uint

-- Display: Max Allowable Width
iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Max Allowable Width: No Value"
  end

  return "Max Allowable Width: "..value
end

-- Dissect: Max Allowable Width
iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_allowable_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Duplicative

iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative = {}

-- Size: Max Duplicative
iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.size = 4

-- Parse: Max Duplicative
iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.parse = TvbRange.le_uint

-- Display: Max Duplicative
iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Max Duplicative: No Value"
  end

  return "Max Duplicative: "..value
end

-- Dissect: Max Duplicative
iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_duplicative, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Notional

iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional = {}

-- Size: Max Notional
iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.size = 8

-- Parse: Max Notional
iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.parse = TvbRange.le_int64

-- Display: Max Notional
iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Max Notional: No Value"
  end

  return "Max Notional: "..value
end

-- Translate: Max Notional
iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Max Notional
iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_notional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Qty

iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty = {}

-- Size: Max Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.size = 4

-- Parse: Max Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.parse = TvbRange.le_uint

-- Display: Max Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Max Qty: No Value"
  end

  return "Max Qty: "..value
end

-- Dissect: Max Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.max_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Member

iex_iexoptions_binaryorderentry_sbe_v1_03.member = {}

-- Size: Member
iex_iexoptions_binaryorderentry_sbe_v1_03.member.size = 8

-- Display: Member
iex_iexoptions_binaryorderentry_sbe_v1_03.member.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Member: No Value"
  end

  return "Member: "..value
end

-- Dissect: Member
iex_iexoptions_binaryorderentry_sbe_v1_03.member.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.member.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.member.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.member, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic

iex_iexoptions_binaryorderentry_sbe_v1_03.mic = {}

-- Size: Mic
iex_iexoptions_binaryorderentry_sbe_v1_03.mic.size = 4

-- Display: Mic
iex_iexoptions_binaryorderentry_sbe_v1_03.mic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mic: No Value"
  end

  return "Mic: "..value
end

-- Dissect: Mic
iex_iexoptions_binaryorderentry_sbe_v1_03.mic.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.mic.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Filter

iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter = {}

-- Size: Mpid Filter
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.size = 1

-- Parse: Mpid Filter
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.parse = TvbRange.uint

-- Display: Mpid Filter
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.labels = {
  [0] = "Mpid Filter: Explicit Mpid (0)",
  [1] = "Mpid Filter: Across Mpi Ds (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.labels[value] or "Mpid Filter: Unknown("..value..")"
end

-- Dissect: Mpid Filter
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_filter, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Status

iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status = {}

-- Size: Mpid Status
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.size = 1

-- Parse: Mpid Status
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.parse = TvbRange.int

-- Display: Mpid Status
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.labels = {
  [1] = "Mpid Status: Active (1)",
  [2] = "Mpid Status: Inactive (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.labels[value] or "Mpid Status: Unknown("..value..")"
end

-- Dissect: Mpid Status
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Group

iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group = {}

-- Size: Mpv Group
iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.size = 1

-- Parse: Mpv Group
iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.parse = TvbRange.int

-- Display: Mpv Group
iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.labels = {
  [0] = "Mpv Group: All Penny (0)",
  [1] = "Mpv Group: Penny Nickel (1)",
  [2] = "Mpv Group: Nickel Dime (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.labels[value] or "Mpv Group: Unknown("..value..")"
end

-- Dissect: Mpv Group
iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpv_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Seq No

iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no = {}

-- Size: Next Seq No
iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.size = 4

-- Parse: Next Seq No
iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.parse = TvbRange.le_uint

-- Display: Next Seq No
iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.display = function(value)
  return "Next Seq No: "..value
end

-- Dissect: Next Seq No
iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.next_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notification Reason

iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason = {}

-- Size: Notification Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.size = 1

-- Parse: Notification Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.parse = TvbRange.int

-- Display: Notification Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.labels = {
  [0] = "Notification Reason: Threshold Exceeded (0)",
  [1] = "Notification Reason: Check Failure (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.labels[value] or "Notification Reason: Unknown("..value..")"
end

-- Dissect: Notification Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.notification_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group = {}

-- Size: Num In Group
iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size = 1

-- Parse: Num In Group
iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occ Id

iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id = {}

-- Size: Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.size = 5

-- Display: Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Occ Id: No Value"
  end

  return "Occ Id: "..value
end

-- Dissect: Occ Id
iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.occ_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close

iex_iexoptions_binaryorderentry_sbe_v1_03.open_close = {}

-- Size: Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.size = 1

-- Parse: Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.parse = TvbRange.int

-- Display: Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.labels = {
  [0] = "Open Close: Open (0)",
  [1] = "Open Close: Close (1)",
  [2] = "Open Close: Not Applicable (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Optional: openClose

iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional = {}

-- Size: Open Close Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.size = 1

-- Parse: Open Close Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.parse = TvbRange.int

-- Display: Open Close Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.display = function(value)
  if value == 0 then
    return "Open Close Optional: Open (0)"
  end
  if value == 1 then
    return "Open Close Optional: Close (1)"
  end
  if value == 2 then
    return "Open Close Optional: Not Applicable (2)"
  end
  if value == -128 then
    return "Open Close Optional: No Value"
  end

  return "Open Close Optional: Unknown("..value..")"
end

-- Dissect: Open Close Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.open_close_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

iex_iexoptions_binaryorderentry_sbe_v1_03.option_type = {}

-- Size: Option Type
iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.size = 1

-- Parse: Option Type
iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.parse = TvbRange.int

-- Display: Option Type
iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.labels = {
  [0] = "Option Type: Put (0)",
  [1] = "Option Type: Call (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Optional Data

iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data = {}

-- Size: Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size = 16

-- Display: Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Optional Data: No Value"
  end

  return "Optional Data: "..value
end

-- Dissect: Optional Data
iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Optional Data: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.optional_data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type = {}

-- Size: Ord Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.size = 1

-- Parse: Ord Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.parse = TvbRange.int

-- Display: Ord Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.labels = {
  [1] = "Ord Type: Market (1)",
  [2] = "Ord Type: Limit (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.labels[value] or "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type Optional: ordType

iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional = {}

-- Size: Ord Type Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.size = 1

-- Parse: Ord Type Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.parse = TvbRange.int

-- Display: Ord Type Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.display = function(value)
  if value == 1 then
    return "Ord Type Optional: Market (1)"
  end
  if value == 2 then
    return "Ord Type Optional: Limit (2)"
  end
  if value == -128 then
    return "Ord Type Optional: No Value"
  end

  return "Ord Type Optional: Unknown("..value..")"
end

-- Dissect: Ord Type Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.ord_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

iex_iexoptions_binaryorderentry_sbe_v1_03.order_id = {}

-- Size: Order Id
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size = 8

-- Parse: Order Id
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id Optional: orderId

iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional = {}

-- Size: Order Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.size = 8

-- Parse: Order Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.parse = TvbRange.le_uint64

-- Display: Order Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty

iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty = {}

-- Size: Order Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size = 4

-- Parse: Order Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty Optional: Order quantity

iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional = {}

-- Size: Order Qty Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.size = 4

-- Parse: Order Qty Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.parse = TvbRange.le_uint

-- Display: Order Qty Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Order Qty Optional: No Value"
  end

  return "Order Qty Optional: "..value
end

-- Dissect: Order Qty Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Unsolicited Ack Subscription

iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription = {}

-- Size: Order Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.size = 1

-- Parse: Order Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.parse = TvbRange.uint

-- Display: Order Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.display = function(value)
  if value == 0 then
    return "Order Unsolicited Ack Subscription: False (0)"
  end
  if value == 1 then
    return "Order Unsolicited Ack Subscription: True (1)"
  end
  if value == 255 then
    return "Order Unsolicited Ack Subscription: No Value"
  end

  return "Order Unsolicited Ack Subscription: Unknown("..value..")"
end

-- Dissect: Order Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_unsolicited_ack_subscription, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id

iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.display = function(value)
  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id Optional: origClOrdId

iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional = {}

-- Size: Orig Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.size = 8

-- Parse: Orig Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Orig Cl Ord Id Optional: No Value"
  end

  return "Orig Cl Ord Id Optional: "..value
end

-- Dissect: Orig Cl Ord Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orig_cl_ord_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orp Enabled

iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled = {}

-- Size: Orp Enabled
iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.size = 1

-- Parse: Orp Enabled
iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.parse = TvbRange.uint

-- Display: Orp Enabled
iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.labels = {
  [0] = "Orp Enabled: False (0)",
  [1] = "Orp Enabled: True (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.labels[value] or "Orp Enabled: Unknown("..value..")"
end

-- Dissect: Orp Enabled
iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.orp_enabled, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol = {}

-- Size: Osi Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.size = 21

-- Display: Osi Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Osi Symbol: No Value"
  end

  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Number of bytes after this field until the next packet

iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length = {}

-- Size: Packet Length
iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.size = 2

-- Parse: Packet Length
iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage Limit

iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit = {}

-- Size: Percentage Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.size = 4

-- Parse: Percentage Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.parse = TvbRange.le_uint

-- Display: Percentage Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Percentage Limit: No Value"
  end

  return "Percentage Limit: "..value
end

-- Dissect: Percentage Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.percentage_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Price 4: price

iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4 = {}

-- Size: Price Price 4
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.size = 4

-- Parse: Price Price 4
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.parse = TvbRange.le_int

-- Display: Price Price 4
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.display = function(value)
  return "Price Price 4: "..value
end

-- Translate: Price Price 4
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Price 4
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Price 4 Optional: price

iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional = {}

-- Size: Price Price 4 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.size = 4

-- Parse: Price Price 4 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.parse = TvbRange.le_int

-- Display: Price Price 4 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == -2147483648 then
    return "Price Price 4 Optional: No Value"
  end

  return "Price Price 4 Optional: "..value
end

-- Translate: Price Price 4 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == -2147483648 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Price Price 4 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_4_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Price 8: price

iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8 = {}

-- Size: Price Price 8
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.size = 8

-- Parse: Price Price 8
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.parse = TvbRange.le_int64

-- Display: Price Price 8
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.display = function(value)
  return "Price Price 8: "..value
end

-- Translate: Price Price 8
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price Price 8
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Price 8 Optional: price

iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional = {}

-- Size: Price Price 8 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size = 8

-- Parse: Price Price 8 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.parse = TvbRange.le_int64

-- Display: Price Price 8 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price Price 8 Optional: No Value"
  end

  return "Price Price 8 Optional: "..value
end

-- Translate: Price Price 8 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Price Price 8 Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.price_price_8_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Relief Mult

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult = {}

-- Size: Quote Relief Mult
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.size = 4

-- Parse: Quote Relief Mult
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.parse = TvbRange.le_uint

-- Display: Quote Relief Mult
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Quote Relief Mult: No Value"
  end

  return "Quote Relief Mult: "..value
end

-- Dissect: Quote Relief Mult
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_relief_mult, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Type: Type of quote

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type = {}

-- Size: Quote Type
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.size = 1

-- Parse: Quote Type
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.parse = TvbRange.int

-- Display: Quote Type
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.labels = {
  [0] = "Quote Type: Standard (0)",
  [1] = "Quote Type: Reprice (1)",
  [2] = "Quote Type: Cancel (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.labels[value] or "Quote Type: Unknown("..value..")"
end

-- Dissect: Quote Type
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Unsolicited Ack Subscription

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription = {}

-- Size: Quote Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.size = 1

-- Parse: Quote Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.parse = TvbRange.uint

-- Display: Quote Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.display = function(value)
  if value == 0 then
    return "Quote Unsolicited Ack Subscription: False (0)"
  end
  if value == 1 then
    return "Quote Unsolicited Ack Subscription: True (1)"
  end
  if value == 255 then
    return "Quote Unsolicited Ack Subscription: No Value"
  end

  return "Quote Unsolicited Ack Subscription: Unknown("..value..")"
end

-- Dissect: Quote Unsolicited Ack Subscription
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_unsolicited_ack_subscription, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason

iex_iexoptions_binaryorderentry_sbe_v1_03.reason = {}

-- Size: Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.reason.size = 1

-- Parse: Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.reason.parse = TvbRange.uint

-- Display: Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.reason.labels = {
  [0] = "Reason: Success (0)",
  [1] = "Reason: Session Level Reject (1)",
  [2] = "Reason: Logout Requested (2)",
  [3] = "Reason: Unknown (3)",
  [4] = "Reason: Invalid Logon Id (4)",
  [5] = "Reason: Invalid Token (5)",
  [6] = "Reason: Already Logged In (6)",
  [7] = "Reason: Login Timeout (7)",
  [8] = "Reason: Invalid Packet Length (8)",
  [9] = "Reason: Invalid Message (9)",
  [10] = "Reason: Join Revoked (10)",
  [11] = "Reason: Heartbeat Timeout (11)",
  [12] = "Reason: Message Out Of Sequence (12)",
  [13] = "Reason: Invalid Subsession Id (13)",
  [14] = "Reason: Subsession Not Joined (14)",
  [15] = "Reason: Denial Of Service (15)",
  [16] = "Reason: Invalid Argument (16)",
  [17] = "Reason: Already Joined (17)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.reason.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.reason.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.reason.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code

iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code = {}

-- Size: Reason Code
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.size = 1

-- Parse: Reason Code
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.parse = TvbRange.uint

-- Display: Reason Code
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.labels = {
  [1] = "Reason Code: Unknown Instrument Identifier (1)",
  [2] = "Reason Code: Invalid Ord Type (2)",
  [3] = "Reason Code: Invalid Side (3)",
  [4] = "Reason Code: Invalid Time In Force (4)",
  [5] = "Reason Code: Invalid Open Close (5)",
  [6] = "Reason Code: Invalid Customer Or Firm (6)",
  [7] = "Reason Code: Invalid Display Inst (7)",
  [8] = "Reason Code: Invalid Attributed Quote (8)",
  [9] = "Reason Code: Invalid Exec Inst (9)",
  [10] = "Reason Code: Invalid Cancel Instead Of Slide (10)",
  [11] = "Reason Code: Invalid Order Qty (11)",
  [12] = "Reason Code: Closing Only (12)",
  [13] = "Reason Code: Not Appointed (13)",
  [14] = "Reason Code: Invalid Price (14)",
  [15] = "Reason Code: Invalid Tag Combination For Market Order (15)",
  [16] = "Reason Code: Invalid Tag Combination For Ioc (16)",
  [17] = "Reason Code: Invalid Aiq (17)",
  [18] = "Reason Code: Aiq Cancel Newest (18)",
  [19] = "Reason Code: Aiq Cancel Oldest (19)",
  [20] = "Reason Code: Aiq Cancel Smallest (20)",
  [21] = "Reason Code: Aiq Cancel Both (21)",
  [22] = "Reason Code: No Order Found (22)",
  [23] = "Reason Code: Order In Pending State (23)",
  [24] = "Reason Code: Order Terminal (24)",
  [25] = "Reason Code: No Bid (25)",
  [26] = "Reason Code: No Offer (26)",
  [27] = "Reason Code: Order Not Marketable (27)",
  [28] = "Reason Code: Order Would Lock Cross (28)",
  [29] = "Reason Code: Invalid Quote Count (29)",
  [30] = "Reason Code: Inconsistent Underlying (30)",
  [31] = "Reason Code: Duplicate Quote (31)",
  [32] = "Reason Code: Invalid Quote Type (32)",
  [33] = "Reason Code: Invalid Bulk Action (33)",
  [34] = "Reason Code: Invalid Bulk Action Parameters (34)",
  [35] = "Reason Code: Invalid Custom Group Id (35)",
  [36] = "Reason Code: Blocked Underlying Id (36)",
  [37] = "Reason Code: Order Will Be Canceled (37)",
  [38] = "Reason Code: Invalid Ack Style (38)",
  [39] = "Reason Code: Invalid Mpid Filter (39)",
  [40] = "Reason Code: Invalid Block (40)",
  [41] = "Reason Code: Invalid Risk Control (41)",
  [42] = "Reason Code: Invalid Risk Action Type (42)",
  [43] = "Reason Code: Invalid Unblock Parameters (43)",
  [44] = "Reason Code: Invalid Cl Ord Id (44)",
  [45] = "Reason Code: Invalid Market Participant Id (45)",
  [46] = "Reason Code: Invalid Nbbo Width (46)",
  [47] = "Reason Code: Missing Clearing Account (47)",
  [48] = "Reason Code: Invalid Clearing Account (48)",
  [49] = "Reason Code: Invalid Account (49)",
  [50] = "Reason Code: Quote Not Marketable (50)",
  [51] = "Reason Code: Constrained By Drill Through Protection (51)",
  [52] = "Reason Code: Invalid Optional Data (52)",
  [53] = "Reason Code: Drill Through Protection Cancel (53)",
  [54] = "Reason Code: Risk Breach (54)",
  [55] = "Reason Code: Internal Error (55)",
  [56] = "Reason Code: Blocked Custom Group Id (56)",
  [57] = "Reason Code: Orp Reject (57)",
  [58] = "Reason Code: Quote Not Found (58)",
  [59] = "Reason Code: Too Late To Cancel (59)",
  [60] = "Reason Code: Invalid Orp Reprice Check (60)",
  [61] = "Reason Code: Contra Mm Interest (61)",
  [62] = "Reason Code: Market Closed (62)",
  [63] = "Reason Code: Market Suspended (63)",
  [64] = "Reason Code: Invalid Ioc For Non Continuous (64)",
  [65] = "Reason Code: Limit Up Limit Down (65)",
  [66] = "Reason Code: Invalid Risk Control Status (66)",
  [67] = "Reason Code: Invalid Time Limit (67)",
  [68] = "Reason Code: Invalid Percentage Limit (68)",
  [69] = "Reason Code: Invalid Count Limit (69)",
  [70] = "Reason Code: Invalid Ioc Attribution (70)",
  [71] = "Reason Code: Cancel Remaining Ioc (71)",
  [72] = "Reason Code: No Market For Market Order (72)",
  [73] = "Reason Code: Grmp Block (73)",
  [74] = "Reason Code: Fully Filled (74)",
  [75] = "Reason Code: Invalid Auction Id (75)",
  [76] = "Reason Code: Invalid Response Order Qty (76)",
  [77] = "Reason Code: Sum Complete (77)",
  [78] = "Reason Code: Limit Order Price Protection Breach (78)",
  [79] = "Reason Code: Intrinsic Value Breach (79)",
  [80] = "Reason Code: Invalid Underlying Id (80)",
  [81] = "Reason Code: Market Halt (81)",
  [82] = "Reason Code: Market Order Max Notional Breach (82)",
  [83] = "Reason Code: Invalid Target Party Id (83)",
  [84] = "Reason Code: Invalid Routing Firm Id (84)",
  [85] = "Reason Code: Opening Process Cancel (85)",
  [86] = "Reason Code: Quote Would Lock Cross (86)",
  [87] = "Reason Code: Invalid Clearing Firm (87)",
  [88] = "Reason Code: Duplicate Cl Ord Id (88)",
  [89] = "Reason Code: Invalid Orig Cl Ord Id (89)",
  [90] = "Reason Code: Unknown Orig Cl Ord Id (90)",
  [91] = "Reason Code: Invalid On Behalf Of Comp Id (91)",
  [92] = "Reason Code: Disallowed Market Orders (92)",
  [93] = "Reason Code: Disallowed Iso Ioc Orders (93)",
  [94] = "Reason Code: Disallowed Iso Day Orders (94)",
  [95] = "Reason Code: Restricted Symbol (95)",
  [96] = "Reason Code: Cancel On Disconnect (96)",
  [97] = "Reason Code: Invalid Send Time (97)",
  [98] = "Reason Code: Invalid Cust Capacity Weight (98)",
  [99] = "Reason Code: Max Duplicative (99)",
  [100] = "Reason Code: Mpid Blocked (100)",
  [101] = "Reason Code: Quote Canceled (101)",
  [102] = "Reason Code: Invalid Custom Group Id Count (102)",
  [103] = "Reason Code: Grmp Trip (103)",
  [104] = "Reason Code: Max Qty Exceeded (104)",
  [105] = "Reason Code: Max Notional Exceeded (105)",
  [106] = "Reason Code: Occ Identifier Not Configured (106)",
  [107] = "Reason Code: Arbitrage Breach (107)",
  [108] = "Reason Code: Abrc Breach (108)",
  [109] = "Reason Code: Admin Cancel (109)",
  [110] = "Reason Code: Invalid Reserved (110)",
  [111] = "Reason Code: Nbbo Fade (111)",
  [112] = "Reason Code: Locked Or Crossed By Away (112)",
  [113] = "Reason Code: Sum Timeout (113)",
  [114] = "Reason Code: Portal Cancel External (114)",
  [115] = "Reason Code: Portal Cancel Internal (115)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.labels[value] or "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code Optional: reasonCode

iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional = {}

-- Size: Reason Code Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size = 1

-- Parse: Reason Code Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.parse = TvbRange.uint

-- Display: Reason Code Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.display = function(value)
  if value == 1 then
    return "Reason Code Optional: Unknown Instrument Identifier (1)"
  end
  if value == 2 then
    return "Reason Code Optional: Invalid Ord Type (2)"
  end
  if value == 3 then
    return "Reason Code Optional: Invalid Side (3)"
  end
  if value == 4 then
    return "Reason Code Optional: Invalid Time In Force (4)"
  end
  if value == 5 then
    return "Reason Code Optional: Invalid Open Close (5)"
  end
  if value == 6 then
    return "Reason Code Optional: Invalid Customer Or Firm (6)"
  end
  if value == 7 then
    return "Reason Code Optional: Invalid Display Inst (7)"
  end
  if value == 8 then
    return "Reason Code Optional: Invalid Attributed Quote (8)"
  end
  if value == 9 then
    return "Reason Code Optional: Invalid Exec Inst (9)"
  end
  if value == 10 then
    return "Reason Code Optional: Invalid Cancel Instead Of Slide (10)"
  end
  if value == 11 then
    return "Reason Code Optional: Invalid Order Qty (11)"
  end
  if value == 12 then
    return "Reason Code Optional: Closing Only (12)"
  end
  if value == 13 then
    return "Reason Code Optional: Not Appointed (13)"
  end
  if value == 14 then
    return "Reason Code Optional: Invalid Price (14)"
  end
  if value == 15 then
    return "Reason Code Optional: Invalid Tag Combination For Market Order (15)"
  end
  if value == 16 then
    return "Reason Code Optional: Invalid Tag Combination For Ioc (16)"
  end
  if value == 17 then
    return "Reason Code Optional: Invalid Aiq (17)"
  end
  if value == 18 then
    return "Reason Code Optional: Aiq Cancel Newest (18)"
  end
  if value == 19 then
    return "Reason Code Optional: Aiq Cancel Oldest (19)"
  end
  if value == 20 then
    return "Reason Code Optional: Aiq Cancel Smallest (20)"
  end
  if value == 21 then
    return "Reason Code Optional: Aiq Cancel Both (21)"
  end
  if value == 22 then
    return "Reason Code Optional: No Order Found (22)"
  end
  if value == 23 then
    return "Reason Code Optional: Order In Pending State (23)"
  end
  if value == 24 then
    return "Reason Code Optional: Order Terminal (24)"
  end
  if value == 25 then
    return "Reason Code Optional: No Bid (25)"
  end
  if value == 26 then
    return "Reason Code Optional: No Offer (26)"
  end
  if value == 27 then
    return "Reason Code Optional: Order Not Marketable (27)"
  end
  if value == 28 then
    return "Reason Code Optional: Order Would Lock Cross (28)"
  end
  if value == 29 then
    return "Reason Code Optional: Invalid Quote Count (29)"
  end
  if value == 30 then
    return "Reason Code Optional: Inconsistent Underlying (30)"
  end
  if value == 31 then
    return "Reason Code Optional: Duplicate Quote (31)"
  end
  if value == 32 then
    return "Reason Code Optional: Invalid Quote Type (32)"
  end
  if value == 33 then
    return "Reason Code Optional: Invalid Bulk Action (33)"
  end
  if value == 34 then
    return "Reason Code Optional: Invalid Bulk Action Parameters (34)"
  end
  if value == 35 then
    return "Reason Code Optional: Invalid Custom Group Id (35)"
  end
  if value == 36 then
    return "Reason Code Optional: Blocked Underlying Id (36)"
  end
  if value == 37 then
    return "Reason Code Optional: Order Will Be Canceled (37)"
  end
  if value == 38 then
    return "Reason Code Optional: Invalid Ack Style (38)"
  end
  if value == 39 then
    return "Reason Code Optional: Invalid Mpid Filter (39)"
  end
  if value == 40 then
    return "Reason Code Optional: Invalid Block (40)"
  end
  if value == 41 then
    return "Reason Code Optional: Invalid Risk Control (41)"
  end
  if value == 42 then
    return "Reason Code Optional: Invalid Risk Action Type (42)"
  end
  if value == 43 then
    return "Reason Code Optional: Invalid Unblock Parameters (43)"
  end
  if value == 44 then
    return "Reason Code Optional: Invalid Cl Ord Id (44)"
  end
  if value == 45 then
    return "Reason Code Optional: Invalid Market Participant Id (45)"
  end
  if value == 46 then
    return "Reason Code Optional: Invalid Nbbo Width (46)"
  end
  if value == 47 then
    return "Reason Code Optional: Missing Clearing Account (47)"
  end
  if value == 48 then
    return "Reason Code Optional: Invalid Clearing Account (48)"
  end
  if value == 49 then
    return "Reason Code Optional: Invalid Account (49)"
  end
  if value == 50 then
    return "Reason Code Optional: Quote Not Marketable (50)"
  end
  if value == 51 then
    return "Reason Code Optional: Constrained By Drill Through Protection (51)"
  end
  if value == 52 then
    return "Reason Code Optional: Invalid Optional Data (52)"
  end
  if value == 53 then
    return "Reason Code Optional: Drill Through Protection Cancel (53)"
  end
  if value == 54 then
    return "Reason Code Optional: Risk Breach (54)"
  end
  if value == 55 then
    return "Reason Code Optional: Internal Error (55)"
  end
  if value == 56 then
    return "Reason Code Optional: Blocked Custom Group Id (56)"
  end
  if value == 57 then
    return "Reason Code Optional: Orp Reject (57)"
  end
  if value == 58 then
    return "Reason Code Optional: Quote Not Found (58)"
  end
  if value == 59 then
    return "Reason Code Optional: Too Late To Cancel (59)"
  end
  if value == 60 then
    return "Reason Code Optional: Invalid Orp Reprice Check (60)"
  end
  if value == 61 then
    return "Reason Code Optional: Contra Mm Interest (61)"
  end
  if value == 62 then
    return "Reason Code Optional: Market Closed (62)"
  end
  if value == 63 then
    return "Reason Code Optional: Market Suspended (63)"
  end
  if value == 64 then
    return "Reason Code Optional: Invalid Ioc For Non Continuous (64)"
  end
  if value == 65 then
    return "Reason Code Optional: Limit Up Limit Down (65)"
  end
  if value == 66 then
    return "Reason Code Optional: Invalid Risk Control Status (66)"
  end
  if value == 67 then
    return "Reason Code Optional: Invalid Time Limit (67)"
  end
  if value == 68 then
    return "Reason Code Optional: Invalid Percentage Limit (68)"
  end
  if value == 69 then
    return "Reason Code Optional: Invalid Count Limit (69)"
  end
  if value == 70 then
    return "Reason Code Optional: Invalid Ioc Attribution (70)"
  end
  if value == 71 then
    return "Reason Code Optional: Cancel Remaining Ioc (71)"
  end
  if value == 72 then
    return "Reason Code Optional: No Market For Market Order (72)"
  end
  if value == 73 then
    return "Reason Code Optional: Grmp Block (73)"
  end
  if value == 74 then
    return "Reason Code Optional: Fully Filled (74)"
  end
  if value == 75 then
    return "Reason Code Optional: Invalid Auction Id (75)"
  end
  if value == 76 then
    return "Reason Code Optional: Invalid Response Order Qty (76)"
  end
  if value == 77 then
    return "Reason Code Optional: Sum Complete (77)"
  end
  if value == 78 then
    return "Reason Code Optional: Limit Order Price Protection Breach (78)"
  end
  if value == 79 then
    return "Reason Code Optional: Intrinsic Value Breach (79)"
  end
  if value == 80 then
    return "Reason Code Optional: Invalid Underlying Id (80)"
  end
  if value == 81 then
    return "Reason Code Optional: Market Halt (81)"
  end
  if value == 82 then
    return "Reason Code Optional: Market Order Max Notional Breach (82)"
  end
  if value == 83 then
    return "Reason Code Optional: Invalid Target Party Id (83)"
  end
  if value == 84 then
    return "Reason Code Optional: Invalid Routing Firm Id (84)"
  end
  if value == 85 then
    return "Reason Code Optional: Opening Process Cancel (85)"
  end
  if value == 86 then
    return "Reason Code Optional: Quote Would Lock Cross (86)"
  end
  if value == 87 then
    return "Reason Code Optional: Invalid Clearing Firm (87)"
  end
  if value == 88 then
    return "Reason Code Optional: Duplicate Cl Ord Id (88)"
  end
  if value == 89 then
    return "Reason Code Optional: Invalid Orig Cl Ord Id (89)"
  end
  if value == 90 then
    return "Reason Code Optional: Unknown Orig Cl Ord Id (90)"
  end
  if value == 91 then
    return "Reason Code Optional: Invalid On Behalf Of Comp Id (91)"
  end
  if value == 92 then
    return "Reason Code Optional: Disallowed Market Orders (92)"
  end
  if value == 93 then
    return "Reason Code Optional: Disallowed Iso Ioc Orders (93)"
  end
  if value == 94 then
    return "Reason Code Optional: Disallowed Iso Day Orders (94)"
  end
  if value == 95 then
    return "Reason Code Optional: Restricted Symbol (95)"
  end
  if value == 96 then
    return "Reason Code Optional: Cancel On Disconnect (96)"
  end
  if value == 97 then
    return "Reason Code Optional: Invalid Send Time (97)"
  end
  if value == 98 then
    return "Reason Code Optional: Invalid Cust Capacity Weight (98)"
  end
  if value == 99 then
    return "Reason Code Optional: Max Duplicative (99)"
  end
  if value == 100 then
    return "Reason Code Optional: Mpid Blocked (100)"
  end
  if value == 101 then
    return "Reason Code Optional: Quote Canceled (101)"
  end
  if value == 102 then
    return "Reason Code Optional: Invalid Custom Group Id Count (102)"
  end
  if value == 103 then
    return "Reason Code Optional: Grmp Trip (103)"
  end
  if value == 104 then
    return "Reason Code Optional: Max Qty Exceeded (104)"
  end
  if value == 105 then
    return "Reason Code Optional: Max Notional Exceeded (105)"
  end
  if value == 106 then
    return "Reason Code Optional: Occ Identifier Not Configured (106)"
  end
  if value == 107 then
    return "Reason Code Optional: Arbitrage Breach (107)"
  end
  if value == 108 then
    return "Reason Code Optional: Abrc Breach (108)"
  end
  if value == 109 then
    return "Reason Code Optional: Admin Cancel (109)"
  end
  if value == 110 then
    return "Reason Code Optional: Invalid Reserved (110)"
  end
  if value == 111 then
    return "Reason Code Optional: Nbbo Fade (111)"
  end
  if value == 112 then
    return "Reason Code Optional: Locked Or Crossed By Away (112)"
  end
  if value == 113 then
    return "Reason Code Optional: Sum Timeout (113)"
  end
  if value == 114 then
    return "Reason Code Optional: Portal Cancel External (114)"
  end
  if value == 115 then
    return "Reason Code Optional: Portal Cancel Internal (115)"
  end
  if value == 255 then
    return "Reason Code Optional: No Value"
  end

  return "Reason Code Optional: Unknown("..value..")"
end

-- Dissect: Reason Code Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reason_code_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Type

iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type = {}

-- Size: Reject Type
iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.size = 1

-- Parse: Reject Type
iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.parse = TvbRange.int

-- Display: Reject Type
iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.labels = {
  [0] = "Reject Type: New Order Reject (0)",
  [1] = "Reject Type: Cancel Replace Request Reject (1)",
  [2] = "Reject Type: Cancel Request Reject (2)",
  [3] = "Reject Type: Mass Cancel Request Reject (3)",
  [4] = "Reject Type: New Bulk Quote Reject (4)",
  [5] = "Reject Type: Risk Limit Update Request Reject (5)",
  [6] = "Reject Type: Risk Action Request Reject (6)",
  [7] = "Reject Type: Purge Request Reject (7)",
  [8] = "Reject Type: New Ioc Quote Reject (8)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.labels[value] or "Reject Type: Unknown("..value..")"
end

-- Dissect: Reject Type
iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reject_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Scratchpad – not validated.

iex_iexoptions_binaryorderentry_sbe_v1_03.reserved = {}

-- Size: Reserved
iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.size = 1

-- Parse: Reserved
iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.parse = TvbRange.int

-- Display: Reserved
iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Reserved: No Value"
  end

  return "Reserved: "..value
end

-- Dissect: Reserved
iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Restatement Reason

iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason = {}

-- Size: Restatement Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.size = 1

-- Parse: Restatement Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.parse = TvbRange.int

-- Display: Restatement Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.labels = {
  [1] = "Restatement Reason: Price Adjust Repricing (1)",
  [2] = "Restatement Reason: Drill Through Protection Repricing (2)",
  [3] = "Restatement Reason: Trading Halt (3)",
  [4] = "Restatement Reason: Sum Conclusion (4)",
  [5] = "Restatement Reason: Book Resubmission (5)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.labels[value] or "Restatement Reason: Unknown("..value..")"
end

-- Dissect: Restatement Reason
iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Ack Type

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type = {}

-- Size: Risk Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.size = 1

-- Parse: Risk Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.parse = TvbRange.int

-- Display: Risk Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.labels = {
  [0] = "Risk Ack Type: Solicited (0)",
  [1] = "Risk Ack Type: Unsolicited (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.labels[value] or "Risk Ack Type: Unknown("..value..")"
end

-- Dissect: Risk Ack Type
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_ack_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Action

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action = {}

-- Size: Risk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.size = 1

-- Parse: Risk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.parse = TvbRange.int

-- Display: Risk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.labels = {
  [1] = "Risk Action: Query Risk Control (1)",
  [2] = "Risk Action: Unblock (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.labels[value] or "Risk Action: Unknown("..value..")"
end

-- Dissect: Risk Action
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Action Optional: riskAction

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional = {}

-- Size: Risk Action Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.size = 1

-- Parse: Risk Action Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.parse = TvbRange.int

-- Display: Risk Action Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.display = function(value)
  if value == 1 then
    return "Risk Action Optional: Query Risk Control (1)"
  end
  if value == 2 then
    return "Risk Action Optional: Unblock (2)"
  end
  if value == -128 then
    return "Risk Action Optional: No Value"
  end

  return "Risk Action Optional: Unknown("..value..")"
end

-- Dissect: Risk Action Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Control

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control = {}

-- Size: Risk Control
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.size = 1

-- Parse: Risk Control
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.parse = TvbRange.int

-- Display: Risk Control
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.labels = {
  [1] = "Risk Control: Transaction Based (1)",
  [2] = "Risk Control: Volume Based (2)",
  [3] = "Risk Control: Percentage Based (3)",
  [4] = "Risk Control: Grmp (4)",
  [5] = "Risk Control: Purge Lockout Reset (5)",
  [6] = "Risk Control: Intrinsic Value And Arbitrage (6)",
  [7] = "Risk Control: All Blocks For Underlying (7)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.labels[value] or "Risk Control: Unknown("..value..")"
end

-- Dissect: Risk Control
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Control Optional: riskControl

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional = {}

-- Size: Risk Control Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.size = 1

-- Parse: Risk Control Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.parse = TvbRange.int

-- Display: Risk Control Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.display = function(value)
  if value == 1 then
    return "Risk Control Optional: Transaction Based (1)"
  end
  if value == 2 then
    return "Risk Control Optional: Volume Based (2)"
  end
  if value == 3 then
    return "Risk Control Optional: Percentage Based (3)"
  end
  if value == 4 then
    return "Risk Control Optional: Grmp (4)"
  end
  if value == 5 then
    return "Risk Control Optional: Purge Lockout Reset (5)"
  end
  if value == 6 then
    return "Risk Control Optional: Intrinsic Value And Arbitrage (6)"
  end
  if value == 7 then
    return "Risk Control Optional: All Blocks For Underlying (7)"
  end
  if value == -128 then
    return "Risk Control Optional: No Value"
  end

  return "Risk Control Optional: Unknown("..value..")"
end

-- Dissect: Risk Control Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Control Status

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status = {}

-- Size: Risk Control Status
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.size = 1

-- Parse: Risk Control Status
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.parse = TvbRange.int

-- Display: Risk Control Status
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.display = function(value)
  if value == 0 then
    return "Risk Control Status: Disabled (0)"
  end
  if value == 1 then
    return "Risk Control Status: Enabled (1)"
  end
  if value == -128 then
    return "Risk Control Status: No Value"
  end

  return "Risk Control Status: Unknown("..value..")"
end

-- Dissect: Risk Control Status
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Routing Firm Id

iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id = {}

-- Size: Routing Firm Id
iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size = 4

-- Display: Routing Firm Id
iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Routing Firm Id: No Value"
  end

  return "Routing Firm Id: "..value
end

-- Dissect: Routing Firm Id
iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Firm Id: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.routing_firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message (10000 market data, 20000 session,
-- 20001 order entry business)

iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id = {}

-- Size: Schema Id
iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.size = 2

-- Parse: Schema Id
iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.labels = {
  [20000] = "Schema Id: Session (20000)",
  [20001] = "Schema Id: Business (20001)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.labels[value] or "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time

iex_iexoptions_binaryorderentry_sbe_v1_03.send_time = {}

-- Size: Send Time
iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.size = 8

-- Parse: Send Time
iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.send_time
  if iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format == 3 then field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence

iex_iexoptions_binaryorderentry_sbe_v1_03.sequence = {}

-- Size: Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.size = 4

-- Parse: Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.parse = TvbRange.le_uint

-- Display: Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

iex_iexoptions_binaryorderentry_sbe_v1_03.side = {}

-- Size: Side
iex_iexoptions_binaryorderentry_sbe_v1_03.side.size = 1

-- Parse: Side
iex_iexoptions_binaryorderentry_sbe_v1_03.side.parse = TvbRange.int

-- Display: Side
iex_iexoptions_binaryorderentry_sbe_v1_03.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.side.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.side.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.side.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Optional: side

iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional = {}

-- Size: Side Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.size = 1

-- Parse: Side Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.parse = TvbRange.int

-- Display: Side Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.display = function(value)
  if value == 1 then
    return "Side Optional: Buy (1)"
  end
  if value == 2 then
    return "Side Optional: Sell (2)"
  end
  if value == -128 then
    return "Side Optional: No Value"
  end

  return "Side Optional: Unknown("..value..")"
end

-- Dissect: Side Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.side_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence

iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence = {}

-- Size: Start Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.size = 4

-- Parse: Start Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.parse = TvbRange.le_uint

-- Display: Start Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.display = function(value)
  return "Start Sequence: "..value
end

-- Dissect: Start Sequence
iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.start_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status

iex_iexoptions_binaryorderentry_sbe_v1_03.status = {}

-- Size: Status
iex_iexoptions_binaryorderentry_sbe_v1_03.status.size = 1

-- Parse: Status
iex_iexoptions_binaryorderentry_sbe_v1_03.status.parse = TvbRange.uint

-- Display: Status
iex_iexoptions_binaryorderentry_sbe_v1_03.status.labels = {
  [0] = "Status: Success (0)",
  [1] = "Status: Session Level Reject (1)",
  [2] = "Status: Logout Requested (2)",
  [3] = "Status: Unknown (3)",
  [4] = "Status: Invalid Logon Id (4)",
  [5] = "Status: Invalid Token (5)",
  [6] = "Status: Already Logged In (6)",
  [7] = "Status: Login Timeout (7)",
  [8] = "Status: Invalid Packet Length (8)",
  [9] = "Status: Invalid Message (9)",
  [10] = "Status: Join Revoked (10)",
  [11] = "Status: Heartbeat Timeout (11)",
  [12] = "Status: Message Out Of Sequence (12)",
  [13] = "Status: Invalid Subsession Id (13)",
  [14] = "Status: Subsession Not Joined (14)",
  [15] = "Status: Denial Of Service (15)",
  [16] = "Status: Invalid Argument (16)",
  [17] = "Status: Already Joined (17)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.status.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
iex_iexoptions_binaryorderentry_sbe_v1_03.status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.status.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price = {}

-- Size: Strike Price
iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.size = 8

-- Parse: Strike Price
iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.parse(range)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.translate(raw)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subsession Id

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id = {}

-- Size: Subsession Id
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size = 8

-- Parse: Subsession Id
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.parse = TvbRange.le_uint64

-- Display: Subsession Id
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.display = function(value)
  return "Subsession Id: "..value
end

-- Dissect: Subsession Id
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subsession Type

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type = {}

-- Size: Subsession Type
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.size = 1

-- Parse: Subsession Type
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.parse = TvbRange.int

-- Display: Subsession Type
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.labels = {
  [0] = "Subsession Type: Client To Gateway (0)",
  [1] = "Subsession Type: Gateway To Client (1)",
  [2] = "Subsession Type: Reference Data (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.labels[value] or "Subsession Type: Unknown("..value..")"
end

-- Dissect: Subsession Type
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Party Id

iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id = {}

-- Size: Target Party Id
iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size = 4

-- Display: Target Party Id
iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Target Party Id: No Value"
  end

  return "Target Party Id: "..value
end

-- Dissect: Target Party Id
iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Target Party Id: No Value"
  end

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.target_party_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

iex_iexoptions_binaryorderentry_sbe_v1_03.template_id = {}

-- Size: Template Id
iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.size = 2

-- Parse: Template Id
iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.parse = TvbRange.le_uint

-- Display: Template Id
iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.labels = {
  [1] = "Template Id: Login Request Message (1)",
  [2] = "Template Id: Login Response Message (2)",
  [3] = "Template Id: Gateway Heartbeat Message (3)",
  [4] = "Template Id: Client Heartbeat Message (4)",
  [5] = "Template Id: Logout Request Message (5)",
  [6] = "Template Id: Terminate Message (6)",
  [7] = "Template Id: Sequenced Message Header Message (7)",
  [8] = "Template Id: Subsession Join Message (8)",
  [9] = "Template Id: Subsession Join Response Message (9)",
  [10] = "Template Id: Subsession Leave Message (10)",
  [11] = "Template Id: Subsession Leave Response Message (11)",
  [1] = "Template Id: New Order Single Message (1)",
  [2] = "Template Id: Order Cancel Replace Request Message (2)",
  [3] = "Template Id: Order Cancel Request Message (3)",
  [4] = "Template Id: New Bulk Quote Message (4)",
  [5] = "Template Id: Mass Cancel Request Message (5)",
  [6] = "Template Id: Purge Request Message (6)",
  [101] = "Template Id: Order Ack Message (101)",
  [102] = "Template Id: Unsolicited Modify Ack Message (102)",
  [103] = "Template Id: Order Cancel Ack Message (103)",
  [104] = "Template Id: Mass Cancel Ack Message (104)",
  [105] = "Template Id: Bulk Quote Ack Message (105)",
  [106] = "Template Id: New Ioc Quote Ack Message (106)",
  [107] = "Template Id: Quote Restated Message (107)",
  [108] = "Template Id: Quote Canceled Message (108)",
  [109] = "Template Id: Purge Ack Message (109)",
  [110] = "Template Id: Execution Report Message (110)",
  [111] = "Template Id: Trade Bust Correct Message (111)",
  [112] = "Template Id: Application Layer Reject Message (112)",
  [51] = "Template Id: Risk Limit Update Request Message (51)",
  [52] = "Template Id: Risk Action Request Message (52)",
  [151] = "Template Id: Underlying Ref Data Message (151)",
  [152] = "Template Id: Instrument Ref Data Message (152)",
  [153] = "Template Id: Mpid Configuration Acknowledgement Message (153)",
  [154] = "Template Id: Market Maker Symbol Appointment Message (154)",
  [155] = "Template Id: Session Configuration Acknowledgement Message (155)",
  [156] = "Template Id: Risk Control Acknowledgment Message (156)",
  [157] = "Template Id: Risk Control Alert Message (157)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Indicator

iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator = {}

-- Size: Throttle Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size = 1

-- Parse: Throttle Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.parse = TvbRange.int

-- Display: Throttle Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.labels = {
  [0] = "Throttle Indicator: Not Throttled (0)",
  [1] = "Throttle Indicator: Throttled (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.labels[value] or "Throttle Indicator: Unknown("..value..")"
end

-- Dissect: Throttle Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.throttle_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Indicator Optional: throttleIndicator

iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional = {}

-- Size: Throttle Indicator Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.size = 1

-- Parse: Throttle Indicator Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.parse = TvbRange.int

-- Display: Throttle Indicator Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.display = function(value)
  if value == 0 then
    return "Throttle Indicator Optional: Not Throttled (0)"
  end
  if value == 1 then
    return "Throttle Indicator Optional: Throttled (1)"
  end
  if value == -128 then
    return "Throttle Indicator Optional: No Value"
  end

  return "Throttle Indicator Optional: Unknown("..value..")"
end

-- Dissect: Throttle Indicator Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.throttle_indicator_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force = {}

-- Size: Time In Force
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.size = 1

-- Parse: Time In Force
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.parse = TvbRange.int

-- Display: Time In Force
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [1] = "Time In Force: Ioc (1)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force Optional: timeInForce

iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional = {}

-- Size: Time In Force Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.size = 1

-- Parse: Time In Force Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.parse = TvbRange.int

-- Display: Time In Force Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.display = function(value)
  if value == 0 then
    return "Time In Force Optional: Day (0)"
  end
  if value == 1 then
    return "Time In Force Optional: Ioc (1)"
  end
  if value == -128 then
    return "Time In Force Optional: No Value"
  end

  return "Time In Force Optional: Unknown("..value..")"
end

-- Dissect: Time In Force Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_in_force_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Limit

iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit = {}

-- Size: Time Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.size = 8

-- Parse: Time Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.parse = TvbRange.le_uint64

-- Display: Time Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Time Limit: No Value"
  end

  return "Time Limit: "..value
end

-- Dissect: Time Limit
iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.time_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp = {}

-- Size: Timestamp
iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.size = 8

-- Parse: Timestamp
iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.timestamp
  if iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format == 3 then field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Token

iex_iexoptions_binaryorderentry_sbe_v1_03.token = {}

-- Size: Token
iex_iexoptions_binaryorderentry_sbe_v1_03.token.size = 32

-- Display: Token
iex_iexoptions_binaryorderentry_sbe_v1_03.token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Token: No Value"
  end

  return "Token: "..value
end

-- Dissect: Token
iex_iexoptions_binaryorderentry_sbe_v1_03.token.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.token.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id = {}

-- Size: Trade Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.size = 8

-- Parse: Trade Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id Optional: tradeId

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional = {}

-- Size: Trade Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.size = 8

-- Parse: Trade Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.parse = TvbRange.le_uint64

-- Display: Trade Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Trade Id Optional: No Value"
  end

  return "Trade Id Optional: "..value
end

-- Dissect: Trade Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Liquidity Indicator

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator = {}

-- Size: Trade Liquidity Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.size = 1

-- Parse: Trade Liquidity Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.parse = TvbRange.int

-- Display: Trade Liquidity Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.labels = {
  [1] = "Trade Liquidity Indicator: Added Liquidity (1)",
  [2] = "Trade Liquidity Indicator: Removed Liquidity (2)",
  [3] = "Trade Liquidity Indicator: Routed (3)",
  [4] = "Trade Liquidity Indicator: Opening Process (4)",
  [5] = "Trade Liquidity Indicator: Re Opening Process (5)",
  [6] = "Trade Liquidity Indicator: Sum Initiating (6)",
  [7] = "Trade Liquidity Indicator: Sum Response (7)",
  [8] = "Trade Liquidity Indicator: Sum Unrelated (8)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.labels[value] or "Trade Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Trade Liquidity Indicator
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Ref Id

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id = {}

-- Size: Trade Ref Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.size = 8

-- Parse: Trade Ref Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.parse = TvbRange.le_uint64

-- Display: Trade Ref Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.display = function(value)
  return "Trade Ref Id: "..value
end

-- Dissect: Trade Ref Id
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Ring

iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring = {}

-- Size: Trading Ring
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.size = 1

-- Parse: Trading Ring
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.parse = TvbRange.int

-- Display: Trading Ring
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.display = function(value)
  return "Trading Ring: "..value
end

-- Dissect: Trading Ring
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trading_ring, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Ring Optional: tradingRing

iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional = {}

-- Size: Trading Ring Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.size = 1

-- Parse: Trading Ring Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.parse = TvbRange.int

-- Display: Trading Ring Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Trading Ring Optional: No Value"
  end

  return "Trading Ring Optional: "..value
end

-- Dissect: Trading Ring Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trading_ring_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time = {}

-- Size: Transact Time
iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size = 8

-- Parse: Transact Time
iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.transact_time
  if iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp_format == 3 then field = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Id

iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id = {}

-- Size: Underlying Id
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.size = 4

-- Parse: Underlying Id
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.parse = TvbRange.le_uint

-- Display: Underlying Id
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.display = function(value)
  return "Underlying Id: "..value
end

-- Dissect: Underlying Id
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Id Optional: underlyingId

iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional = {}

-- Size: Underlying Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size = 4

-- Parse: Underlying Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.parse = TvbRange.le_uint

-- Display: Underlying Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Underlying Id Optional: No Value"
  end

  return "Underlying Id Optional: "..value
end

-- Dissect: Underlying Id Optional
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol

iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol = {}

-- Size: Underlying Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.size = 8

-- Display: Underlying Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.size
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

  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Session Status

iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status = {}

-- Size: User Session Status
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.size = 1

-- Parse: User Session Status
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.parse = TvbRange.int

-- Display: User Session Status
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.labels = {
  [1] = "User Session Status: Active (1)",
  [2] = "User Session Status: Inactive (2)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.labels[value] or "User Session Status: Unknown("..value..")"
end

-- Dissect: User Session Status
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.user_session_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Session Type

iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type = {}

-- Size: User Session Type
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.size = 1

-- Parse: User Session Type
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.parse = TvbRange.int

-- Display: User Session Type
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.labels = {
  [1] = "User Session Type: Binary Order Entry (1)",
  [2] = "User Session Type: Mm Quoting (2)",
  [3] = "User Session Type: Purge (3)",
}

iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.display = function(value)
  return iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.labels[value] or "User Session Type: Unknown("..value..")"
end

-- Dissect: User Session Type
iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.user_session_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

iex_iexoptions_binaryorderentry_sbe_v1_03.version = {}

-- Size: Version
iex_iexoptions_binaryorderentry_sbe_v1_03.version.size = 2

-- Parse: Version
iex_iexoptions_binaryorderentry_sbe_v1_03.version.parse = TvbRange.le_uint

-- Display: Version
iex_iexoptions_binaryorderentry_sbe_v1_03.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
iex_iexoptions_binaryorderentry_sbe_v1_03.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_binaryorderentry_sbe_v1_03.version.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_binaryorderentry_sbe_v1_03.version.parse(range)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexOptions BinaryOrderEntry Sbe 1.03
-----------------------------------------------------------------------

-- ***********************************************************************
-- Risk Control Alert Message

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message = {}

-- Size: Risk Control Alert Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.size

-- Display: Risk Control Alert Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Control Alert Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Risk Control: RiskControl
  index, risk_control = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.dissect(buffer, index, packet, parent)

  -- Time Limit: uint64
  index, time_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: Percentage
  index, percentage_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: uint32
  index, count_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.dissect(buffer, index, packet, parent)

  -- Notification Reason: NotificationReason
  index, notification_reason = iex_iexoptions_binaryorderentry_sbe_v1_03.notification_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Risk Control Alert Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_alert_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Risk Control Acknowledgment Message

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message = {}

-- Size: Risk Control Acknowledgment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

-- Display: Risk Control Acknowledgment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Control Acknowledgment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id Optional: uint16
  index, custom_group_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.dissect(buffer, index, packet, parent)

  -- Risk Ack Type: RiskAckType
  index, risk_ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_ack_type.dissect(buffer, index, packet, parent)

  -- Risk Control Status: RiskControlStatus
  index, risk_control_status = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.dissect(buffer, index, packet, parent)

  -- Risk Control: RiskControl
  index, risk_control = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.dissect(buffer, index, packet, parent)

  -- Risk Action Optional: RiskActionType
  index, risk_action_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_optional.dissect(buffer, index, packet, parent)

  -- Time Limit: uint64
  index, time_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: Percentage
  index, percentage_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: uint32
  index, count_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.dissect(buffer, index, packet, parent)

  -- Ioc Attribution: IOCAttribution
  index, ioc_attribution = iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.dissect(buffer, index, packet, parent)

  -- Blocked By Breach Indicator: BlockedByBreachIndicator
  index, blocked_by_breach_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.blocked_by_breach_indicator.dissect(buffer, index, packet, parent)

  -- Cust Capacity Weight: uint8
  index, cust_capacity_weight = iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Risk Control Acknowledgment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_control_acknowledgment_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Configuration Acknowledgement Message

iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message = {}

-- Size: Session Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.member.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mic.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.size

-- Display: Session Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- User Session Type: ClientSessionType
  index, user_session_type = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_type.dissect(buffer, index, packet, parent)

  -- User Session Status: UserSessionStatus
  index, user_session_status = iex_iexoptions_binaryorderentry_sbe_v1_03.user_session_status.dissect(buffer, index, packet, parent)

  -- Member: string8
  index, member = iex_iexoptions_binaryorderentry_sbe_v1_03.member.dissect(buffer, index, packet, parent)

  -- Default Mpid: MPID
  index, default_mpid = iex_iexoptions_binaryorderentry_sbe_v1_03.default_mpid.dissect(buffer, index, packet, parent)

  -- Mic: string4
  index, mic = iex_iexoptions_binaryorderentry_sbe_v1_03.mic.dissect(buffer, index, packet, parent)

  -- Cancel On Disconnect: CancelOnDisconnect
  index, cancel_on_disconnect = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_on_disconnect.dissect(buffer, index, packet, parent)

  -- Aiq Default: string3
  index, aiq_default = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq_default.dissect(buffer, index, packet, parent)

  -- Order Unsolicited Ack Subscription: Boolean
  index, order_unsolicited_ack_subscription = iex_iexoptions_binaryorderentry_sbe_v1_03.order_unsolicited_ack_subscription.dissect(buffer, index, packet, parent)

  -- Quote Unsolicited Ack Subscription: Boolean
  index, quote_unsolicited_ack_subscription = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_unsolicited_ack_subscription.dissect(buffer, index, packet, parent)

  -- Default Attributed Quote: AttributedQuote
  index, default_attributed_quote = iex_iexoptions_binaryorderentry_sbe_v1_03.default_attributed_quote.dissect(buffer, index, packet, parent)

  -- Default Cancel Instead Of Slide: Boolean
  index, default_cancel_instead_of_slide = iex_iexoptions_binaryorderentry_sbe_v1_03.default_cancel_instead_of_slide.dissect(buffer, index, packet, parent)

  -- Trading Ring Optional: int8
  index, trading_ring_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.session_configuration_acknowledgement_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Maker Symbol Appointment Message

iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message = {}

-- Size: Market Maker Symbol Appointment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.size

-- Display: Market Maker Symbol Appointment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Maker Symbol Appointment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id: InstrumentId
  index, underlying_id = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Appointment Type: AppointmentType
  index, appointment_type = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_type.dissect(buffer, index, packet, parent)

  -- Appointment Status: AppointmentStatus
  index, appointment_status = iex_iexoptions_binaryorderentry_sbe_v1_03.appointment_status.dissect(buffer, index, packet, parent)

  -- Max Allowable Width: uint32
  index, max_allowable_width = iex_iexoptions_binaryorderentry_sbe_v1_03.max_allowable_width.dissect(buffer, index, packet, parent)

  -- Quote Relief Mult: uint32
  index, quote_relief_mult = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_relief_mult.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Maker Symbol Appointment Message
iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.market_maker_symbol_appointment_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mpid Configuration Acknowledgement Message

iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message = {}

-- Size: Mpid Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.member.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.size

-- Display: Mpid Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mpid Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Mpid Status: MPIDStatus
  index, mpid_status = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_status.dissect(buffer, index, packet, parent)

  -- Member: string8
  index, member = iex_iexoptions_binaryorderentry_sbe_v1_03.member.dissect(buffer, index, packet, parent)

  -- Max Qty: QuantityZero
  index, max_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.max_qty.dissect(buffer, index, packet, parent)

  -- Max Notional: Price8
  index, max_notional = iex_iexoptions_binaryorderentry_sbe_v1_03.max_notional.dissect(buffer, index, packet, parent)

  -- Default Account: Account
  index, default_account = iex_iexoptions_binaryorderentry_sbe_v1_03.default_account.dissect(buffer, index, packet, parent)

  -- Default Optional Data: string16
  index, default_optional_data = iex_iexoptions_binaryorderentry_sbe_v1_03.default_optional_data.dissect(buffer, index, packet, parent)

  -- Default Clearing Account: ClearingAccount
  index, default_clearing_account = iex_iexoptions_binaryorderentry_sbe_v1_03.default_clearing_account.dissect(buffer, index, packet, parent)

  -- Allow Market Orders: Boolean
  index, allow_market_orders = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_market_orders.dissect(buffer, index, packet, parent)

  -- Allow Isoioc: Boolean
  index, allow_isoioc = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_isoioc.dissect(buffer, index, packet, parent)

  -- Allow Iso Day: Boolean
  index, allow_iso_day = iex_iexoptions_binaryorderentry_sbe_v1_03.allow_iso_day.dissect(buffer, index, packet, parent)

  -- Max Duplicative: uint32
  index, max_duplicative = iex_iexoptions_binaryorderentry_sbe_v1_03.max_duplicative.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mpid Configuration Acknowledgement Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mpid_configuration_acknowledgement_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Ref Data Message

iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message = {}

-- Size: Instrument Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.size

-- Display: Instrument Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Id: InstrumentId
  index, underlying_id = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.dissect(buffer, index, packet, parent)

  -- Osi Symbol: string21
  index, osi_symbol = iex_iexoptions_binaryorderentry_sbe_v1_03.osi_symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: string8
  index, maturity_date = iex_iexoptions_binaryorderentry_sbe_v1_03.maturity_date.dissect(buffer, index, packet, parent)

  -- Option Type: OptionType
  index, option_type = iex_iexoptions_binaryorderentry_sbe_v1_03.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: Price8
  index, strike_price = iex_iexoptions_binaryorderentry_sbe_v1_03.strike_price.dissect(buffer, index, packet, parent)

  -- Closing Only: Boolean
  index, closing_only = iex_iexoptions_binaryorderentry_sbe_v1_03.closing_only.dissect(buffer, index, packet, parent)

  -- Orp Enabled: Boolean
  index, orp_enabled = iex_iexoptions_binaryorderentry_sbe_v1_03.orp_enabled.dissect(buffer, index, packet, parent)

  -- Trading Ring: int8
  index, trading_ring = iex_iexoptions_binaryorderentry_sbe_v1_03.trading_ring.dissect(buffer, index, packet, parent)

  -- Matching Unit: MatchingUnit
  index, matching_unit = iex_iexoptions_binaryorderentry_sbe_v1_03.matching_unit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.instrument_ref_data_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Ref Data Message

iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message = {}

-- Size: Underlying Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mic.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.size

-- Display: Underlying Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id: InstrumentId
  index, underlying_id = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: string8
  index, underlying_symbol = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Mic: string4
  index, mic = iex_iexoptions_binaryorderentry_sbe_v1_03.mic.dissect(buffer, index, packet, parent)

  -- Mpv Group: MinimumPriceVariation
  index, mpv_group = iex_iexoptions_binaryorderentry_sbe_v1_03.mpv_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Ref Data Message
iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.underlying_ref_data_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Application Layer Reject Message

iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message = {}

-- Size: Application Layer Reject Message
iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.size

-- Display: Application Layer Reject Message
iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Layer Reject Message
iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Instrument Id Instrument Id Optional: InstrumentId
  index, instrument_id_instrument_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id_instrument_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Account String 16 Optional: string16
  index, account_string_16_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_string_16_optional.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Reject Type: RejectType
  index, reject_type = iex_iexoptions_binaryorderentry_sbe_v1_03.reject_type.dissect(buffer, index, packet, parent)

  -- Throttle Indicator Optional: ThrottleIndicator
  index, throttle_indicator_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Application Layer Reject Message
iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.application_layer_reject_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Bust Correct Message

iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message = {}

-- Size: Trade Bust Correct Message
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.size

-- Display: Trade Bust Correct Message
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Correct Message
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: ExecId
  index, exec_id = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.dissect(buffer, index, packet, parent)

  -- Trade Id Optional: TradeId
  index, trade_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Ref Id: TradeId
  index, trade_ref_id = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_ref_id.dissect(buffer, index, packet, parent)

  -- Last Px: Price8
  index, last_px = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.dissect(buffer, index, packet, parent)

  -- Account Account Optional: Account
  index, account_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Bust Or Correction: BustOrCorrection
  index, bust_or_correction = iex_iexoptions_binaryorderentry_sbe_v1_03.bust_or_correction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Correct Message
iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.trade_bust_correct_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Message

iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message = {}

-- Size: Execution Report Message
iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.size

-- Display: Execution Report Message
iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Account Account Optional: Account
  index, account_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect(buffer, index, packet, parent)

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: ClearingAccount
  index, clearing_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Customer Or Firm: CustomerOrFirm
  index, customer_or_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: ExecId
  index, exec_id = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_id.dissect(buffer, index, packet, parent)

  -- Last Px: Price8
  index, last_px = iex_iexoptions_binaryorderentry_sbe_v1_03.last_px.dissect(buffer, index, packet, parent)

  -- Open Close: OpenClose
  index, open_close = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Target Party Id: MPID
  index, target_party_id = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: AuctionId
  index, auction_id = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: uint32
  index, clearing_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.dissect(buffer, index, packet, parent)

  -- Optional Data: string16
  index, optional_data = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: MPID
  index, routing_firm_id = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Leaves Qty: QuantityZero
  index, leaves_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: QuantityNonZero
  index, cum_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.cum_qty.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.last_qty.dissect(buffer, index, packet, parent)

  -- Trade Liquidity Indicator: TradeLiquidityIndicator
  index, trade_liquidity_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Fee Code: string2
  index, fee_code = iex_iexoptions_binaryorderentry_sbe_v1_03.fee_code.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Occ Id: string5
  index, occ_id = iex_iexoptions_binaryorderentry_sbe_v1_03.occ_id.dissect(buffer, index, packet, parent)

  -- Contra Clearing Account: ClearingAccount
  index, contra_clearing_account = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_account.dissect(buffer, index, packet, parent)

  -- Contra Clearing Firm: uint32
  index, contra_clearing_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_clearing_firm.dissect(buffer, index, packet, parent)

  -- Contra Mpid: MPID
  index, contra_mpid = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_mpid.dissect(buffer, index, packet, parent)

  -- Contra Open Close: OpenClose
  index, contra_open_close = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_open_close.dissect(buffer, index, packet, parent)

  -- Contra Customer Or Firm: CustomerOrFirm
  index, contra_customer_or_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_customer_or_firm.dissect(buffer, index, packet, parent)

  -- Contra Occ Id: string5
  index, contra_occ_id = iex_iexoptions_binaryorderentry_sbe_v1_03.contra_occ_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Message
iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.execution_report_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purge Ack Message Custom Group Ids Group: customGroupIds

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group = {}

-- Size: Purge Ack Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.size

-- Display: Purge Ack Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Ack Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.fields = function(buffer, offset, packet, parent, purge_ack_message_custom_group_ids_group_index)
  local index = offset

  -- Implicit Purge Ack Message Custom Group Ids Group Index
  if purge_ack_message_custom_group_ids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_group_index, purge_ack_message_custom_group_ids_group_index)
    tree.set_generated(iteration)
  end

  -- Custom Group Id: uint16
  index, custom_group_id = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Ack Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.dissect = function(buffer, offset, packet, parent, purge_ack_message_custom_group_ids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_group, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.fields(buffer, offset, packet, parent, purge_ack_message_custom_group_ids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.fields(buffer, offset, packet, parent, purge_ack_message_custom_group_ids_group_index)
  end
end

-- ***********************************************************************
-- Custom Group Ids Group Encoding

iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding = {}

-- Size: Custom Group Ids Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size

-- Display: Custom Group Ids Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Group Ids Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Custom Group Ids Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.custom_group_ids_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purge Ack Message Custom Group Ids Groups: customGroupIds Block

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups = {}

-- Calculate size of: Purge Ack Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.size

  -- Calculate field size from count
  local purge_ack_message_custom_group_ids_group_count = buffer(offset + index - 1, 1):uint()
  index = index + purge_ack_message_custom_group_ids_group_count * 2

  return index
end

-- Display: Purge Ack Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Ack Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Custom Group Ids Group Encoding: Struct of 2 fields
  index, custom_group_ids_group_encoding = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Purge Ack Message Custom Group Ids Group
  for purge_ack_message_custom_group_ids_group_index = 1, num_in_group do
    index, purge_ack_message_custom_group_ids_group = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_group.dissect(buffer, index, packet, parent, purge_ack_message_custom_group_ids_group_index)
  end

  return index
end

-- Dissect: Purge Ack Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message_custom_group_ids_groups, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purge Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message = {}

-- Calculate size of: Purge Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.size(buffer, offset + index)

  return index
end

-- Display: Purge Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Ack Style Purge Request Ack Style: PurgeRequestAckStyle
  index, ack_style_purge_request_ack_style = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.dissect(buffer, index, packet, parent)

  -- Bulk Action: BulkAction
  index, bulk_action = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.dissect(buffer, index, packet, parent)

  -- Cancel Count: uint32
  index, cancel_count = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  -- Purge Ack Message Custom Group Ids Groups: Struct of 2 fields
  index, purge_ack_message_custom_group_ids_groups = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message_custom_group_ids_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Canceled Message

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message = {}

-- Size: Quote Canceled Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.delta.size

-- Display: Quote Canceled Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Canceled Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Reason Code: ReasonCode
  index, reason_code = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Delta: Delta
  index, delta = iex_iexoptions_binaryorderentry_sbe_v1_03.delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Canceled Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_canceled_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Restated Message

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message = {}

-- Size: Quote Restated Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.delta.size

-- Display: Quote Restated Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Restated Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Price Price 4: Price4
  index, price_price_4 = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Delta: Delta
  index, delta = iex_iexoptions_binaryorderentry_sbe_v1_03.delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Restated Message
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_restated_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Ioc Quote Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message = {}

-- Size: New Ioc Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

-- Display: New Ioc Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Ioc Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account: ClearingAccount
  index, clearing_account = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Price Price 4 Optional: Price4
  index, price_price_4_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: QuantityNonZero
  index, order_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Ioc Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_ioc_quote_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Ack Message Quote Acks Group: quoteAcks

iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group = {}

-- Size: Bulk Quote Ack Message Quote Acks Group
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size

-- Display: Bulk Quote Ack Message Quote Acks Group
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Ack Message Quote Acks Group
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.fields = function(buffer, offset, packet, parent, bulk_quote_ack_message_quote_acks_group_index)
  local index = offset

  -- Implicit Bulk Quote Ack Message Quote Acks Group Index
  if bulk_quote_ack_message_quote_acks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_group_index, bulk_quote_ack_message_quote_acks_group_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Order Id Optional: OrderId
  index, order_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Price Price 4 Optional: Price4
  index, price_price_4_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.dissect(buffer, index, packet, parent)

  -- Order Qty Optional: QuantityZero
  index, order_qty_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Ack Message Quote Acks Group
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.dissect = function(buffer, offset, packet, parent, bulk_quote_ack_message_quote_acks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_group, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.fields(buffer, offset, packet, parent, bulk_quote_ack_message_quote_acks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.fields(buffer, offset, packet, parent, bulk_quote_ack_message_quote_acks_group_index)
  end
end

-- ***********************************************************************
-- Quote Acks Group Encoding

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding = {}

-- Size: Quote Acks Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size

-- Display: Quote Acks Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Acks Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Acks Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_acks_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Ack Message Quote Acks Groups: quoteAcks Block

iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups = {}

-- Calculate size of: Bulk Quote Ack Message Quote Acks Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.size

  -- Calculate field size from count
  local bulk_quote_ack_message_quote_acks_group_count = buffer(offset + index - 1, 1):uint()
  index = index + bulk_quote_ack_message_quote_acks_group_count * 23

  return index
end

-- Display: Bulk Quote Ack Message Quote Acks Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Ack Message Quote Acks Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Acks Group Encoding: Struct of 2 fields
  index, quote_acks_group_encoding = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_acks_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Bulk Quote Ack Message Quote Acks Group
  for bulk_quote_ack_message_quote_acks_group_index = 1, num_in_group do
    index, bulk_quote_ack_message_quote_acks_group = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_group.dissect(buffer, index, packet, parent, bulk_quote_ack_message_quote_acks_group_index)
  end

  return index
end

-- Dissect: Bulk Quote Ack Message Quote Acks Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message_quote_acks_groups, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulk Quote Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message = {}

-- Calculate size of: Bulk Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.size(buffer, offset + index)

  return index
end

-- Display: Bulk Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id Optional: uint16
  index, custom_group_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account: ClearingAccount
  index, clearing_account = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  -- Bulk Quote Ack Message Quote Acks Groups: Struct of 2 fields
  index, bulk_quote_ack_message_quote_acks_groups = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message_quote_acks_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bulk Quote Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.bulk_quote_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message = {}

-- Size: Mass Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

-- Display: Mass Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Ack Style Mass Cancel Ack Style: MassCancelAckStyle
  index, ack_style_mass_cancel_ack_style = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.dissect(buffer, index, packet, parent)

  -- Mpid Filter: MPIDFilter
  index, mpid_filter = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.dissect(buffer, index, packet, parent)

  -- Bulk Action: BulkAction
  index, bulk_action = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.dissect(buffer, index, packet, parent)

  -- Cancel Count: uint32
  index, cancel_count = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_count.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mass_cancel_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message = {}

-- Size: Order Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

-- Display: Order Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id Optional: ClOrdId
  index, cl_ord_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id_optional.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: ClOrdId
  index, orig_cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id Optional: OrderId
  index, order_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id_optional.dissect(buffer, index, packet, parent)

  -- Price Price 8 Optional: Price8
  index, price_price_8_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: QuantityZero
  index, leaves_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsolicited Modify Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message = {}

-- Size: Unsolicited Modify Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size

-- Display: Unsolicited Modify Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsolicited Modify Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: ClOrdId
  index, orig_cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Price Price 8: Price8
  index, price_price_8 = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8.dissect(buffer, index, packet, parent)

  -- Order Qty: QuantityNonZero
  index, order_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: QuantityZero
  index, leaves_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.dissect(buffer, index, packet, parent)

  -- Effective Limit Price: Price8
  index, effective_limit_price = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.dissect(buffer, index, packet, parent)

  -- Display Price: Price8
  index, display_price = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.dissect(buffer, index, packet, parent)

  -- Restatement Reason: RestatementReason
  index, restatement_reason = iex_iexoptions_binaryorderentry_sbe_v1_03.restatement_reason.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unsolicited Modify Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.unsolicited_modify_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Ack Message

iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message = {}

-- Size: Order Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.size

-- Display: Order Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Account Account Optional: Account
  index, account_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect(buffer, index, packet, parent)

  -- Transact Time: EpochNanos
  index, transact_time = iex_iexoptions_binaryorderentry_sbe_v1_03.transact_time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id: MPID
  index, market_participant_id = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: ClearingAccount
  index, clearing_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id Optional: ClOrdId
  index, orig_cl_ord_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id_optional.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_binaryorderentry_sbe_v1_03.order_id.dissect(buffer, index, packet, parent)

  -- Customer Or Firm: CustomerOrFirm
  index, customer_or_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.dissect(buffer, index, packet, parent)

  -- Open Close: OpenClose
  index, open_close = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.dissect(buffer, index, packet, parent)

  -- Attributed Quote: AttributedQuote
  index, attributed_quote = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce
  index, time_in_force = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.dissect(buffer, index, packet, parent)

  -- Cancel Instead Of Slide: CancelInsteadOfSlide
  index, cancel_instead_of_slide = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide.dissect(buffer, index, packet, parent)

  -- Display Inst: DisplayInst
  index, display_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInst
  index, exec_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.dissect(buffer, index, packet, parent)

  -- Target Party Id: MPID
  index, target_party_id = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: AuctionId
  index, auction_id = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: uint32
  index, clearing_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.dissect(buffer, index, packet, parent)

  -- Optional Data: string16
  index, optional_data = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: MPID
  index, routing_firm_id = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Price Price 8 Optional: Price8
  index, price_price_8_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: QuantityNonZero
  index, order_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: QuantityZero
  index, leaves_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.leaves_qty.dissect(buffer, index, packet, parent)

  -- Effective Limit Price: Price8
  index, effective_limit_price = iex_iexoptions_binaryorderentry_sbe_v1_03.effective_limit_price.dissect(buffer, index, packet, parent)

  -- Display Price: Price8
  index, display_price = iex_iexoptions_binaryorderentry_sbe_v1_03.display_price.dissect(buffer, index, packet, parent)

  -- Reason Code Optional: ReasonCode
  index, reason_code_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.reason_code_optional.dissect(buffer, index, packet, parent)

  -- Ack Type: AckType
  index, ack_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_type.dissect(buffer, index, packet, parent)

  -- Throttle Indicator: ThrottleIndicator
  index, throttle_indicator = iex_iexoptions_binaryorderentry_sbe_v1_03.throttle_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Ack Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_ack_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Business Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload = {}

-- Dispatch: Server Business Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload.dispatch = {
  [101] = iex_iexoptions_binaryorderentry_sbe_v1_03.order_ack_message.dissect,
  [102] = iex_iexoptions_binaryorderentry_sbe_v1_03.unsolicited_modify_ack_message.dissect,
  [103] = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_ack_message.dissect,
  [104] = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_ack_message.dissect,
  [105] = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_quote_ack_message.dissect,
  [106] = iex_iexoptions_binaryorderentry_sbe_v1_03.new_ioc_quote_ack_message.dissect,
  [107] = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_restated_message.dissect,
  [108] = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_canceled_message.dissect,
  [109] = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_ack_message.dissect,
  [110] = iex_iexoptions_binaryorderentry_sbe_v1_03.execution_report_message.dissect,
  [111] = iex_iexoptions_binaryorderentry_sbe_v1_03.trade_bust_correct_message.dissect,
  [112] = iex_iexoptions_binaryorderentry_sbe_v1_03.application_layer_reject_message.dissect,
  [151] = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_ref_data_message.dissect,
  [152] = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_ref_data_message.dissect,
  [153] = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_configuration_acknowledgement_message.dissect,
  [154] = iex_iexoptions_binaryorderentry_sbe_v1_03.market_maker_symbol_appointment_message.dissect,
  [155] = iex_iexoptions_binaryorderentry_sbe_v1_03.session_configuration_acknowledgement_message.dissect,
  [156] = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_acknowledgment_message.dissect,
  [157] = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_alert_message.dissect,
}

-- Dissect: Server Business Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Business Message: Message of sbe schema iex.options.boe.business (schema id 20001)

iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message = {}

-- Calculate size of: Server Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Server Business Payload field
  local server_business_payload_offset = offset + index
  local server_business_payload_type = buffer(server_business_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload.size(buffer, server_business_payload_offset, server_business_payload_type)

  return index
end

-- Display: Server Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Server Business Payload: Runtime Type with 19 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_business_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Leave Response Message

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message = {}

-- Size: Subsession Leave Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason.size

-- Display: Subsession Leave Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Leave Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  -- Reason: Status
  index, reason = iex_iexoptions_binaryorderentry_sbe_v1_03.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Leave Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_leave_response_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Join Response Message

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message = {}

-- Size: Subsession Join Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.status.size

-- Display: Subsession Join Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Join Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = iex_iexoptions_binaryorderentry_sbe_v1_03.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Join Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_join_response_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message Header Message

iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message = {}

-- Size: Sequenced Message Header Message
iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.size

-- Display: Sequenced Message Header Message
iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header Message
iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  -- Sequence: SequenceNumber
  index, sequence = iex_iexoptions_binaryorderentry_sbe_v1_03.sequence.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexoptions_binaryorderentry_sbe_v1_03.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header Message
iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sequenced_message_header_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Terminate Message

iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message = {}

-- Size: Terminate Message
iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.reason.size

-- Display: Terminate Message
iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Terminate Message
iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: Status
  index, reason = iex_iexoptions_binaryorderentry_sbe_v1_03.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Terminate Message
iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.terminate_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Sessions Group: SubSessions

iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group = {}

-- Size: Sub Sessions Group
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.joined.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.size

-- Display: Sub Sessions Group
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Sessions Group
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.fields = function(buffer, offset, packet, parent, sub_sessions_group_index)
  local index = offset

  -- Implicit Sub Sessions Group Index
  if sub_sessions_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_group_index, sub_sessions_group_index)
    tree.set_generated(iteration)
  end

  -- Subsession Type: Subsession
  index, subsession_type = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_type.dissect(buffer, index, packet, parent)

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  -- Joined: Boolean
  index, joined = iex_iexoptions_binaryorderentry_sbe_v1_03.joined.dissect(buffer, index, packet, parent)

  -- Next Seq No: SequenceNumber
  index, next_seq_no = iex_iexoptions_binaryorderentry_sbe_v1_03.next_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sub Sessions Group
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.dissect = function(buffer, offset, packet, parent, sub_sessions_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_group, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.fields(buffer, offset, packet, parent, sub_sessions_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.fields(buffer, offset, packet, parent, sub_sessions_group_index)
  end
end

-- ***********************************************************************
-- Session Info Group Encoding

iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding = {}

-- Size: Session Info Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size

-- Display: Session Info Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Info Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Info Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.session_info_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Sessions Groups: SubSessions Block

iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups = {}

-- Calculate size of: Sub Sessions Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.size

  -- Calculate field size from count
  local sub_sessions_group_count = buffer(offset + index - 1, 1):uint()
  index = index + sub_sessions_group_count * 14

  return index
end

-- Display: Sub Sessions Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Sessions Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Info Group Encoding: Struct of 2 fields
  index, session_info_group_encoding = iex_iexoptions_binaryorderentry_sbe_v1_03.session_info_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Sub Sessions Group
  for sub_sessions_group_index = 1, num_in_group do
    index, sub_sessions_group = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_group.dissect(buffer, index, packet, parent, sub_sessions_group_index)
  end

  return index
end

-- Dissect: Sub Sessions Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.sub_sessions_groups, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gateway Heartbeat Message

iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message = {}

-- Calculate size of: Gateway Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.size(buffer, offset + index)

  return index
end

-- Display: Gateway Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Keep Alive: Boolean
  index, keep_alive = iex_iexoptions_binaryorderentry_sbe_v1_03.keep_alive.dissect(buffer, index, packet, parent)

  -- Sub Sessions Groups: Struct of 2 fields
  index, sub_sessions_groups = iex_iexoptions_binaryorderentry_sbe_v1_03.sub_sessions_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gateway Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.gateway_heartbeat_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message

iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message = {}

-- Size: Login Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.status.size

-- Display: Login Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = iex_iexoptions_binaryorderentry_sbe_v1_03.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.login_response_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Session Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload = {}

-- Dispatch: Server Session Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload.dispatch = {
  [2] = iex_iexoptions_binaryorderentry_sbe_v1_03.login_response_message.dissect,
  [3] = iex_iexoptions_binaryorderentry_sbe_v1_03.gateway_heartbeat_message.dissect,
  [6] = iex_iexoptions_binaryorderentry_sbe_v1_03.terminate_message.dissect,
  [7] = iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.dissect,
  [9] = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_response_message.dissect,
  [11] = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_response_message.dissect,
}

-- Dissect: Server Session Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Session Message: Message of sbe schema iex.options.boe.session (schema id 20000)

iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message = {}

-- Calculate size of: Server Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Server Session Payload field
  local server_session_payload_offset = offset + index
  local server_session_payload_type = buffer(server_session_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload.size(buffer, server_session_payload_offset, server_session_payload_type)

  return index
end

-- Display: Server Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Server Session Payload: Runtime Type with 6 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_session_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.server_payload = {}

-- Dispatch: Server Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_payload.dispatch = {
  [20000] = iex_iexoptions_binaryorderentry_sbe_v1_03.server_session_message.dissect,
  [20001] = iex_iexoptions_binaryorderentry_sbe_v1_03.server_business_message.dissect,
}

-- Dissect: Server Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.server_payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.server_payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Iex Options Sbe message header — message identifiers and length of message root

iex_iexoptions_binaryorderentry_sbe_v1_03.message_header = {}

-- Size: Message Header
iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.version.size

-- Display: Message Header
iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = iex_iexoptions_binaryorderentry_sbe_v1_03.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = iex_iexoptions_binaryorderentry_sbe_v1_03.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = iex_iexoptions_binaryorderentry_sbe_v1_03.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.message_header, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Sbe Message: Iex Options length-framed Sbe Message sent by Iex Options to the User

iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message = {}

-- Display: Server Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.fields = function(buffer, offset, packet, parent, size_of_server_sbe_message)
  local index = offset

  -- Packet Length: uint16
  index, packet_length = iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Server Payload: Runtime Type with 2 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_payload.dissect(buffer, index, packet, parent, schema_id)

  return index
end

-- Dissect: Server Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.dissect = function(buffer, offset, packet, parent, size_of_server_sbe_message)
  local index = offset + size_of_server_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.server_sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.fields, bounded, offset, packet, parent, size_of_server_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.undecoded, "Server Sbe Message does not decode within its "..size_of_server_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sbe Message reads "..(failure - offset).." of its "..size_of_server_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_server_sbe_message)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.fields, bounded, offset, packet, parent, size_of_server_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.undecoded, "Server Sbe Message does not decode within its "..size_of_server_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sbe Message reads "..(failure - offset).." of its "..size_of_server_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Sbe Message
local server_sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.size then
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

-- ***********************************************************************
-- Server Packet: Iex Options Binary Session Tcp Packet sent by Iex Options to the User

iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet = {}

-- Verify required size of Tcp packet
iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.size + iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.size
end

-- Dissect Server Packet
iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Sbe Message
  local end_of_payload = buffer:len()

  -- Server Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_sbe_message = server_sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_sbe_message < 2 then
      parent:add_proto_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.packet_length_too_small, "Server Sbe Message of "..size_of_server_sbe_message.." bytes ends inside its Packet Length")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_sbe_message):tvb()
      index = iex_iexoptions_binaryorderentry_sbe_v1_03.server_sbe_message.dissect(frame, index, packet, parent, size_of_server_sbe_message)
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
-- Risk Action Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message = {}

-- Size: Risk Action Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size

-- Display: Risk Action Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Action Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Risk Control: RiskControl
  index, risk_control = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control.dissect(buffer, index, packet, parent)

  -- Risk Action: RiskActionType
  index, risk_action = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action.dissect(buffer, index, packet, parent)

  -- Custom Group Id Optional: uint16
  index, custom_group_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Risk Action Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_action_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Risk Limit Update Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message = {}

-- Size: Risk Limit Update Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.size

-- Display: Risk Limit Update Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Limit Update Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Risk Control Optional: RiskControl
  index, risk_control_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_optional.dissect(buffer, index, packet, parent)

  -- Risk Control Status: RiskControlStatus
  index, risk_control_status = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_control_status.dissect(buffer, index, packet, parent)

  -- Time Limit: uint64
  index, time_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.time_limit.dissect(buffer, index, packet, parent)

  -- Percentage Limit: Percentage
  index, percentage_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.percentage_limit.dissect(buffer, index, packet, parent)

  -- Count Limit: uint32
  index, count_limit = iex_iexoptions_binaryorderentry_sbe_v1_03.count_limit.dissect(buffer, index, packet, parent)

  -- Ioc Attribution: IOCAttribution
  index, ioc_attribution = iex_iexoptions_binaryorderentry_sbe_v1_03.ioc_attribution.dissect(buffer, index, packet, parent)

  -- Cust Capacity Weight: uint8
  index, cust_capacity_weight = iex_iexoptions_binaryorderentry_sbe_v1_03.cust_capacity_weight.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Risk Limit Update Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.risk_limit_update_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purge Request Message Custom Group Ids Group: customGroupIds

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group = {}

-- Size: Purge Request Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.size

-- Display: Purge Request Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Request Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.fields = function(buffer, offset, packet, parent, purge_request_message_custom_group_ids_group_index)
  local index = offset

  -- Implicit Purge Request Message Custom Group Ids Group Index
  if purge_request_message_custom_group_ids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_group_index, purge_request_message_custom_group_ids_group_index)
    tree.set_generated(iteration)
  end

  -- Custom Group Id: uint16
  index, custom_group_id = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Request Message Custom Group Ids Group
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.dissect = function(buffer, offset, packet, parent, purge_request_message_custom_group_ids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_group, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.fields(buffer, offset, packet, parent, purge_request_message_custom_group_ids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.fields(buffer, offset, packet, parent, purge_request_message_custom_group_ids_group_index)
  end
end

-- ***********************************************************************
-- Purge Request Message Custom Group Ids Groups: customGroupIds Block

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups = {}

-- Calculate size of: Purge Request Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.size

  -- Calculate field size from count
  local purge_request_message_custom_group_ids_group_count = buffer(offset + index - 1, 1):uint()
  index = index + purge_request_message_custom_group_ids_group_count * 2

  return index
end

-- Display: Purge Request Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Request Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Custom Group Ids Group Encoding: Struct of 2 fields
  index, custom_group_ids_group_encoding = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_ids_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Purge Request Message Custom Group Ids Group
  for purge_request_message_custom_group_ids_group_index = 1, num_in_group do
    index, purge_request_message_custom_group_ids_group = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_group.dissect(buffer, index, packet, parent, purge_request_message_custom_group_ids_group_index)
  end

  return index
end

-- Dissect: Purge Request Message Custom Group Ids Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message_custom_group_ids_groups, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purge Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message = {}

-- Calculate size of: Purge Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.size(buffer, offset + index)

  return index
end

-- Display: Purge Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Send Time: EpochNanos
  index, send_time = iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.dissect(buffer, index, packet, parent)

  -- Ack Style Purge Request Ack Style: PurgeRequestAckStyle
  index, ack_style_purge_request_ack_style = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_purge_request_ack_style.dissect(buffer, index, packet, parent)

  -- Bulk Action: BulkAction
  index, bulk_action = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.dissect(buffer, index, packet, parent)

  -- Purge Request Message Custom Group Ids Groups: Struct of 2 fields
  index, purge_request_message_custom_group_ids_groups = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message_custom_group_ids_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.purge_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message = {}

-- Size: Mass Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.size

-- Display: Mass Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Id Optional: InstrumentId
  index, underlying_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.underlying_id_optional.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Send Time: EpochNanos
  index, send_time = iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.dissect(buffer, index, packet, parent)

  -- Ack Style Mass Cancel Ack Style: MassCancelAckStyle
  index, ack_style_mass_cancel_ack_style = iex_iexoptions_binaryorderentry_sbe_v1_03.ack_style_mass_cancel_ack_style.dissect(buffer, index, packet, parent)

  -- Mpid Filter: MPIDFilter
  index, mpid_filter = iex_iexoptions_binaryorderentry_sbe_v1_03.mpid_filter.dissect(buffer, index, packet, parent)

  -- Bulk Action: BulkAction
  index, bulk_action = iex_iexoptions_binaryorderentry_sbe_v1_03.bulk_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.mass_cancel_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Bulk Quote Message Quote Updates Group: quoteUpdates

iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group = {}

-- Size: New Bulk Quote Message Quote Updates Group
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.size

-- Display: New Bulk Quote Message Quote Updates Group
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Bulk Quote Message Quote Updates Group
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.fields = function(buffer, offset, packet, parent, new_bulk_quote_message_quote_updates_group_index)
  local index = offset

  -- Implicit New Bulk Quote Message Quote Updates Group Index
  if new_bulk_quote_message_quote_updates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_group_index, new_bulk_quote_message_quote_updates_group_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Price Price 4 Optional: Price4
  index, price_price_4_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_4_optional.dissect(buffer, index, packet, parent)

  -- Order Qty Optional: QuantityZero
  index, order_qty_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty_optional.dissect(buffer, index, packet, parent)

  -- Quote Type: QuoteType
  index, quote_type = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_type.dissect(buffer, index, packet, parent)

  -- Reserved: int8
  index, reserved = iex_iexoptions_binaryorderentry_sbe_v1_03.reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Bulk Quote Message Quote Updates Group
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.dissect = function(buffer, offset, packet, parent, new_bulk_quote_message_quote_updates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_group, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.fields(buffer, offset, packet, parent, new_bulk_quote_message_quote_updates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.fields(buffer, offset, packet, parent, new_bulk_quote_message_quote_updates_group_index)
  end
end

-- ***********************************************************************
-- Quote Updates Group Encoding

iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding = {}

-- Size: Quote Updates Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.size

-- Display: Quote Updates Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Updates Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_binaryorderentry_sbe_v1_03.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_binaryorderentry_sbe_v1_03.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Updates Group Encoding
iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.quote_updates_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Bulk Quote Message Quote Updates Groups: quoteUpdates Block

iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups = {}

-- Calculate size of: New Bulk Quote Message Quote Updates Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.size

  -- Calculate field size from count
  local new_bulk_quote_message_quote_updates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + new_bulk_quote_message_quote_updates_group_count * 15

  return index
end

-- Display: New Bulk Quote Message Quote Updates Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Bulk Quote Message Quote Updates Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Updates Group Encoding: Struct of 2 fields
  index, quote_updates_group_encoding = iex_iexoptions_binaryorderentry_sbe_v1_03.quote_updates_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: New Bulk Quote Message Quote Updates Group
  for new_bulk_quote_message_quote_updates_group_index = 1, num_in_group do
    index, new_bulk_quote_message_quote_updates_group = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_group.dissect(buffer, index, packet, parent, new_bulk_quote_message_quote_updates_group_index)
  end

  return index
end

-- Dissect: New Bulk Quote Message Quote Updates Groups
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message_quote_updates_groups, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Bulk Quote Message

iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message = {}

-- Calculate size of: New Bulk Quote Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.size

  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.size(buffer, offset + index)

  return index
end

-- Display: New Bulk Quote Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Bulk Quote Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Custom Group Id Optional: uint16
  index, custom_group_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.custom_group_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: ClearingAccount
  index, clearing_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Cancel Instead Of Slide Optional: CancelInsteadOfSlide
  index, cancel_instead_of_slide_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.dissect(buffer, index, packet, parent)

  -- Send Time: EpochNanos
  index, send_time = iex_iexoptions_binaryorderentry_sbe_v1_03.send_time.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce
  index, time_in_force = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.dissect(buffer, index, packet, parent)

  -- New Bulk Quote Message Quote Updates Groups: Struct of 2 fields
  index, new_bulk_quote_message_quote_updates_groups = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message_quote_updates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Bulk Quote Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_bulk_quote_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message = {}

-- Size: Order Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size

-- Display: Order Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: ClOrdId
  index, orig_cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Replace Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message = {}

-- Size: Order Cancel Replace Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size

-- Display: Order Cancel Replace Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Replace Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Account Account Optional: Account
  index, account_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: ClearingAccount
  index, clearing_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: ClOrdId
  index, orig_cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Customer Or Firm Optional: CustomerOrFirm
  index, customer_or_firm_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm_optional.dissect(buffer, index, packet, parent)

  -- Open Close Optional: OpenClose
  index, open_close_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close_optional.dissect(buffer, index, packet, parent)

  -- Attributed Quote Optional: AttributedQuote
  index, attributed_quote_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.dissect(buffer, index, packet, parent)

  -- Time In Force Optional: TimeInForce
  index, time_in_force_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force_optional.dissect(buffer, index, packet, parent)

  -- Cancel Instead Of Slide Optional: CancelInsteadOfSlide
  index, cancel_instead_of_slide_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.dissect(buffer, index, packet, parent)

  -- Display Inst: DisplayInst
  index, display_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInst
  index, exec_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type Optional: OrdType
  index, ord_type_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type_optional.dissect(buffer, index, packet, parent)

  -- Target Party Id: MPID
  index, target_party_id = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: AuctionId
  index, auction_id = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: uint32
  index, clearing_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.dissect(buffer, index, packet, parent)

  -- Optional Data: string16
  index, optional_data = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: MPID
  index, routing_firm_id = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Side Optional: Side
  index, side_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.side_optional.dissect(buffer, index, packet, parent)

  -- Price Price 8 Optional: Price8
  index, price_price_8_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: QuantityNonZero
  index, order_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Replace Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.order_cancel_replace_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Single Message

iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message = {}

-- Size: New Order Single Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.side.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.size

-- Display: New Order Single Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Account Account Optional: Account
  index, account_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.account_account_optional.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_binaryorderentry_sbe_v1_03.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Participant Id Optional: MPID
  index, market_participant_id_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.market_participant_id_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: ClOrdId
  index, cl_ord_id = iex_iexoptions_binaryorderentry_sbe_v1_03.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: ClearingAccount
  index, clearing_account_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Customer Or Firm: CustomerOrFirm
  index, customer_or_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.customer_or_firm.dissect(buffer, index, packet, parent)

  -- Open Close: OpenClose
  index, open_close = iex_iexoptions_binaryorderentry_sbe_v1_03.open_close.dissect(buffer, index, packet, parent)

  -- Attributed Quote Optional: AttributedQuote
  index, attributed_quote_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.attributed_quote_optional.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce
  index, time_in_force = iex_iexoptions_binaryorderentry_sbe_v1_03.time_in_force.dissect(buffer, index, packet, parent)

  -- Cancel Instead Of Slide Optional: CancelInsteadOfSlide
  index, cancel_instead_of_slide_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.cancel_instead_of_slide_optional.dissect(buffer, index, packet, parent)

  -- Display Inst: DisplayInst
  index, display_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.display_inst.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInst
  index, exec_inst = iex_iexoptions_binaryorderentry_sbe_v1_03.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = iex_iexoptions_binaryorderentry_sbe_v1_03.ord_type.dissect(buffer, index, packet, parent)

  -- Target Party Id: MPID
  index, target_party_id = iex_iexoptions_binaryorderentry_sbe_v1_03.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: AuctionId
  index, auction_id = iex_iexoptions_binaryorderentry_sbe_v1_03.auction_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: uint32
  index, clearing_firm = iex_iexoptions_binaryorderentry_sbe_v1_03.clearing_firm.dissect(buffer, index, packet, parent)

  -- Optional Data: string16
  index, optional_data = iex_iexoptions_binaryorderentry_sbe_v1_03.optional_data.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: MPID
  index, routing_firm_id = iex_iexoptions_binaryorderentry_sbe_v1_03.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Aiq: string3
  index, aiq = iex_iexoptions_binaryorderentry_sbe_v1_03.aiq.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = iex_iexoptions_binaryorderentry_sbe_v1_03.side.dissect(buffer, index, packet, parent)

  -- Price Price 8 Optional: Price8
  index, price_price_8_optional = iex_iexoptions_binaryorderentry_sbe_v1_03.price_price_8_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: QuantityNonZero
  index, order_qty = iex_iexoptions_binaryorderentry_sbe_v1_03.order_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Single Message
iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.new_order_single_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Business Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload = {}

-- Dispatch: Client Business Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload.dispatch = {
  [1] = iex_iexoptions_binaryorderentry_sbe_v1_03.new_order_single_message.dissect,
  [2] = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_replace_request_message.dissect,
  [3] = iex_iexoptions_binaryorderentry_sbe_v1_03.order_cancel_request_message.dissect,
  [4] = iex_iexoptions_binaryorderentry_sbe_v1_03.new_bulk_quote_message.dissect,
  [5] = iex_iexoptions_binaryorderentry_sbe_v1_03.mass_cancel_request_message.dissect,
  [6] = iex_iexoptions_binaryorderentry_sbe_v1_03.purge_request_message.dissect,
  [51] = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_limit_update_request_message.dissect,
  [52] = iex_iexoptions_binaryorderentry_sbe_v1_03.risk_action_request_message.dissect,
}

-- Dissect: Client Business Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Business Message: Message of sbe schema iex.options.boe.business (schema id 20001)

iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message = {}

-- Calculate size of: Client Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Client Business Payload field
  local client_business_payload_offset = offset + index
  local client_business_payload_type = buffer(client_business_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload.size(buffer, client_business_payload_offset, client_business_payload_type)

  return index
end

-- Display: Client Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Client Business Payload: Runtime Type with 8 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Business Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_business_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Leave Message

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message = {}

-- Size: Subsession Leave Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size

-- Display: Subsession Leave Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Leave Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Leave Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_leave_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Join Message

iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message = {}

-- Size: Subsession Join Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.size

-- Display: Subsession Join Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Join Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_id.dissect(buffer, index, packet, parent)

  -- Start Sequence: SequenceNumber
  index, start_sequence = iex_iexoptions_binaryorderentry_sbe_v1_03.start_sequence.dissect(buffer, index, packet, parent)

  -- End Sequence: SequenceNumber
  index, end_sequence = iex_iexoptions_binaryorderentry_sbe_v1_03.end_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Join Message
iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.subsession_join_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.logout_request_message = {}

-- Display: Logout Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.logout_request_message.display = function(packet, parent, length)
  return "Logout Request Message"
end


-- Dissect: Logout Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.logout_request_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.logout_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Message

iex_iexoptions_binaryorderentry_sbe_v1_03.client_heartbeat_message = {}

-- Display: Client Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_heartbeat_message.display = function(packet, parent, length)
  return "Client Heartbeat Message"
end


-- Dissect: Client Heartbeat Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_binaryorderentry_sbe_v1_03.client_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Request Message

iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message = {}

-- Size: Login Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.size =
  iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.size + 
  iex_iexoptions_binaryorderentry_sbe_v1_03.token.size

-- Display: Login Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_binaryorderentry_sbe_v1_03.logon_id.dissect(buffer, index, packet, parent)

  -- Token: Token
  index, token = iex_iexoptions_binaryorderentry_sbe_v1_03.token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.login_request_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Session Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload = {}

-- Dispatch: Client Session Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload.dispatch = {
  [1] = iex_iexoptions_binaryorderentry_sbe_v1_03.login_request_message.dissect,
  [4] = iex_iexoptions_binaryorderentry_sbe_v1_03.client_heartbeat_message.dissect,
  [5] = iex_iexoptions_binaryorderentry_sbe_v1_03.logout_request_message.dissect,
  [7] = iex_iexoptions_binaryorderentry_sbe_v1_03.sequenced_message_header_message.dissect,
  [8] = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_join_message.dissect,
  [10] = iex_iexoptions_binaryorderentry_sbe_v1_03.subsession_leave_message.dissect,
}

-- Dissect: Client Session Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Session Message: Message of sbe schema iex.options.boe.session (schema id 20000)

iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message = {}

-- Calculate size of: Client Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Client Session Payload field
  local client_session_payload_offset = offset + index
  local client_session_payload_type = buffer(client_session_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload.size(buffer, client_session_payload_offset, client_session_payload_type)

  return index
end

-- Display: Client Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Client Session Payload: Runtime Type with 6 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Session Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_session_message, buffer(offset, 0))
    local index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

iex_iexoptions_binaryorderentry_sbe_v1_03.client_payload = {}

-- Dispatch: Client Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_payload.dispatch = {
  [20000] = iex_iexoptions_binaryorderentry_sbe_v1_03.client_session_message.dissect,
  [20001] = iex_iexoptions_binaryorderentry_sbe_v1_03.client_business_message.dissect,
}

-- Dissect: Client Payload
iex_iexoptions_binaryorderentry_sbe_v1_03.client_payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = iex_iexoptions_binaryorderentry_sbe_v1_03.client_payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Sbe Message: Iex Options length-framed Sbe Message sent by the User to Iex Options

iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message = {}

-- Display: Client Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.fields = function(buffer, offset, packet, parent, size_of_client_sbe_message)
  local index = offset

  -- Packet Length: uint16
  index, packet_length = iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Client Payload: Runtime Type with 2 branches
  index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_payload.dissect(buffer, index, packet, parent, schema_id)

  return index
end

-- Dissect: Client Sbe Message
iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.dissect = function(buffer, offset, packet, parent, size_of_client_sbe_message)
  local index = offset + size_of_client_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.fields.client_sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.fields, bounded, offset, packet, parent, size_of_client_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.undecoded, "Client Sbe Message does not decode within its "..size_of_client_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sbe Message reads "..(failure - offset).." of its "..size_of_client_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_client_sbe_message)
    local display = iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.fields, bounded, offset, packet, parent, size_of_client_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.undecoded, "Client Sbe Message does not decode within its "..size_of_client_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sbe Message reads "..(failure - offset).." of its "..size_of_client_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Sbe Message
local client_sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.size then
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

-- ***********************************************************************
-- Client Packet: Iex Options Binary Session Tcp Packet sent by the User to Iex Options

iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet = {}

-- Verify required size of Tcp packet
iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexoptions_binaryorderentry_sbe_v1_03.packet_length.size + iex_iexoptions_binaryorderentry_sbe_v1_03.message_header.size
end

-- Dissect Client Packet
iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Sbe Message
  local end_of_payload = buffer:len()

  -- Client Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_sbe_message = client_sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_sbe_message < 2 then
      parent:add_proto_expert_info(omi_iex_iexoptions_binaryorderentry_sbe_v1_03.experts.packet_length_too_small, "Client Sbe Message of "..size_of_client_sbe_message.." bytes ends inside its Packet Length")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_sbe_message):tvb()
      index = iex_iexoptions_binaryorderentry_sbe_v1_03.client_sbe_message.dissect(frame, index, packet, parent, size_of_client_sbe_message)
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
function omi_iex_iexoptions_binaryorderentry_sbe_v1_03.init()
end

-- Connection roles for Iex IexOptions BinaryOrderEntry Sbe 1.03: Client is the initiator, Exchange is the acceptor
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
iex_iexoptions_binaryorderentry_sbe_v1_03.role = function(packet, buffer)
  if omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.acceptor_port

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
    if buffer ~= nil and not iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.fingerprint(buffer) and iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_iex_iexoptions_binaryorderentry_sbe_v1_03.prefs.swap_sides then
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
iex_iexoptions_binaryorderentry_sbe_v1_03.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Iex IexOptions BinaryOrderEntry Sbe 1.03
function omi_iex_iexoptions_binaryorderentry_sbe_v1_03.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexoptions_binaryorderentry_sbe_v1_03.name

  local role = iex_iexoptions_binaryorderentry_sbe_v1_03.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03, buffer(), omi_iex_iexoptions_binaryorderentry_sbe_v1_03.description, "("..buffer:len().." Bytes)")
    return iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexoptions_binaryorderentry_sbe_v1_03, buffer(), omi_iex_iexoptions_binaryorderentry_sbe_v1_03.description, "("..buffer:len().." Bytes)")
  return iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.fingerprint = function(buffer)
  if buffer:len() < 8 then
    return false
  end

  local schema_id = buffer(6, 2):le_uint()

  -- Client Session Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20000 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- Login Request Message
    if template_id == 1 then
      return true
    end

    -- Client Heartbeat Message
    if template_id == 4 then
      return true
    end

    -- Logout Request Message
    if template_id == 5 then
      return true
    end

    -- Sequenced Message Header Message
    if template_id == 7 then
      return true
    end

    -- Subsession Join Message
    if template_id == 8 then
      return true
    end

    -- Subsession Leave Message
    if template_id == 10 then
      return true
    end

    return false
  end

  -- Client Business Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20001 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- New Order Single Message
    if template_id == 1 then
      return true
    end

    -- Order Cancel Replace Request Message
    if template_id == 2 then
      return true
    end

    -- Order Cancel Request Message
    if template_id == 3 then
      return true
    end

    -- New Bulk Quote Message
    if template_id == 4 then
      return true
    end

    -- Mass Cancel Request Message
    if template_id == 5 then
      return true
    end

    -- Purge Request Message
    if template_id == 6 then
      return true
    end

    -- Risk Limit Update Request Message
    if template_id == 51 then
      return true
    end

    -- Risk Action Request Message
    if template_id == 52 then
      return true
    end

    return false
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.fingerprint = function(buffer)
  if buffer:len() < 8 then
    return false
  end

  local schema_id = buffer(6, 2):le_uint()

  -- Server Session Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20000 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- Login Response Message
    if template_id == 2 then
      return true
    end

    -- Gateway Heartbeat Message
    if template_id == 3 then
      return true
    end

    -- Terminate Message
    if template_id == 6 then
      return true
    end

    -- Sequenced Message Header Message
    if template_id == 7 then
      return true
    end

    -- Subsession Join Response Message
    if template_id == 9 then
      return true
    end

    -- Subsession Leave Response Message
    if template_id == 11 then
      return true
    end

    return false
  end

  -- Server Business Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20001 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- Order Ack Message
    if template_id == 101 then
      return true
    end

    -- Unsolicited Modify Ack Message
    if template_id == 102 then
      return true
    end

    -- Order Cancel Ack Message
    if template_id == 103 then
      return true
    end

    -- Mass Cancel Ack Message
    if template_id == 104 then
      return true
    end

    -- Bulk Quote Ack Message
    if template_id == 105 then
      return true
    end

    -- New Ioc Quote Ack Message
    if template_id == 106 then
      return true
    end

    -- Quote Restated Message
    if template_id == 107 then
      return true
    end

    -- Quote Canceled Message
    if template_id == 108 then
      return true
    end

    -- Purge Ack Message
    if template_id == 109 then
      return true
    end

    -- Execution Report Message
    if template_id == 110 then
      return true
    end

    -- Trade Bust Correct Message
    if template_id == 111 then
      return true
    end

    -- Application Layer Reject Message
    if template_id == 112 then
      return true
    end

    -- Underlying Ref Data Message
    if template_id == 151 then
      return true
    end

    -- Instrument Ref Data Message
    if template_id == 152 then
      return true
    end

    -- Mpid Configuration Acknowledgement Message
    if template_id == 153 then
      return true
    end

    -- Market Maker Symbol Appointment Message
    if template_id == 154 then
      return true
    end

    -- Session Configuration Acknowledgement Message
    if template_id == 155 then
      return true
    end

    -- Risk Control Acknowledgment Message
    if template_id == 156 then
      return true
    end

    -- Risk Control Alert Message
    if template_id == 157 then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Version Field
iex_iexoptions_binaryorderentry_sbe_v1_03.version.client_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Verify Version Field
iex_iexoptions_binaryorderentry_sbe_v1_03.version.server_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Iex IexOptions BinaryOrderEntry Sbe 1.03 (Tcp)
local function omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.version.client_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexoptions_binaryorderentry_sbe_v1_03
  omi_iex_iexoptions_binaryorderentry_sbe_v1_03.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Iex IexOptions BinaryOrderEntry Sbe 1.03 (Tcp)
local function omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.version.server_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not iex_iexoptions_binaryorderentry_sbe_v1_03.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexoptions_binaryorderentry_sbe_v1_03
  omi_iex_iexoptions_binaryorderentry_sbe_v1_03.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Iex IexOptions BinaryOrderEntry Sbe 1.03 (Tcp): apply the heuristic of the sender's connection role
local function omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_heuristic(buffer, packet, parent)
  local role = iex_iexoptions_binaryorderentry_sbe_v1_03.role(packet)
  local initiator = omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_initiator_heuristic
  local acceptor = omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  iex_iexoptions_binaryorderentry_sbe_v1_03.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  iex_iexoptions_binaryorderentry_sbe_v1_03.swap(packet)

  return false
end

-- Register Heuristics for Iex IexOptions BinaryOrderEntry Sbe 1.03
omi_iex_iexoptions_binaryorderentry_sbe_v1_03:register_heuristic("tcp", omi_iex_iexoptions_binaryorderentry_sbe_v1_03_tcp_heuristic)

-- Register Iex IexOptions BinaryOrderEntry Sbe 1.03 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_iex_iexoptions_binaryorderentry_sbe_v1_03)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.03
--   Date: Tuesday, September 8, 2026
--   Specification: IEX Binary Options Protocol Specification.pdf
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
