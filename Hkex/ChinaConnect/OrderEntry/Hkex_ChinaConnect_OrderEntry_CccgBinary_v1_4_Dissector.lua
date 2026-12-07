-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Protocol
local omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4 = Proto("Omi.Hkex.ChinaConnect.OrderEntry.CccgBinary.v1.4", "Hkex ChinaConnect OrderEntry CccgBinary 1.4")

-- Protocol table
local hkex_chinaconnect_orderentry_cccgbinary_v1_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Fields
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.bcan = ProtoField.new("BCAN", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bcan", ftypes.STRING, nil, nil, nil, "Identifier of the client assigned by CCEP/TTEP for Northbound")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_0 = ProtoField.new("Body Field Bit 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit0", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_1 = ProtoField.new("Body Field Bit 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_10 = ProtoField.new("Body Field Bit 10", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit10", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_11 = ProtoField.new("Body Field Bit 11", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit11", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_12 = ProtoField.new("Body Field Bit 12", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit12", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_13 = ProtoField.new("Body Field Bit 13", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit13", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_14 = ProtoField.new("Body Field Bit 14", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit14", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_15 = ProtoField.new("Body Field Bit 15", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit15", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_16 = ProtoField.new("Body Field Bit 16", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_17 = ProtoField.new("Body Field Bit 17", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit17", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_18 = ProtoField.new("Body Field Bit 18", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit18", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_19 = ProtoField.new("Body Field Bit 19", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit19", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_2 = ProtoField.new("Body Field Bit 2", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_20 = ProtoField.new("Body Field Bit 20", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit20", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_21 = ProtoField.new("Body Field Bit 21", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit21", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_22 = ProtoField.new("Body Field Bit 22", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit22", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_23 = ProtoField.new("Body Field Bit 23", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit23", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_24 = ProtoField.new("Body Field Bit 24", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit24", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_25 = ProtoField.new("Body Field Bit 25", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit25", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_26 = ProtoField.new("Body Field Bit 26", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit26", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_27 = ProtoField.new("Body Field Bit 27", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit27", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_28 = ProtoField.new("Body Field Bit 28", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit28", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_29 = ProtoField.new("Body Field Bit 29", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit29", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_3 = ProtoField.new("Body Field Bit 3", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_30 = ProtoField.new("Body Field Bit 30", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit30", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_31 = ProtoField.new("Body Field Bit 31", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit31", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_32 = ProtoField.new("Body Field Bit 32", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit32", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_33 = ProtoField.new("Body Field Bit 33", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit33", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_34 = ProtoField.new("Body Field Bit 34", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit34", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_35 = ProtoField.new("Body Field Bit 35", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit35", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_36 = ProtoField.new("Body Field Bit 36", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit36", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_37 = ProtoField.new("Body Field Bit 37", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit37", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_38 = ProtoField.new("Body Field Bit 38", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit38", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_39 = ProtoField.new("Body Field Bit 39", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit39", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_4 = ProtoField.new("Body Field Bit 4", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_40 = ProtoField.new("Body Field Bit 40", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit40", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_41 = ProtoField.new("Body Field Bit 41", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit41", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_42 = ProtoField.new("Body Field Bit 42", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit42", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_43 = ProtoField.new("Body Field Bit 43", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit43", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_44 = ProtoField.new("Body Field Bit 44", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit44", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_45 = ProtoField.new("Body Field Bit 45", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit45", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_46 = ProtoField.new("Body Field Bit 46", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit46", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_47 = ProtoField.new("Body Field Bit 47", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit47", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_5 = ProtoField.new("Body Field Bit 5", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_6 = ProtoField.new("Body Field Bit 6", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_7 = ProtoField.new("Body Field Bit 7", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_8 = ProtoField.new("Body Field Bit 8", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_9 = ProtoField.new("Body Field Bit 9", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldbit9", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_0 = ProtoField.new("Body Field Presence Byte 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte0", ftypes.STRING, nil, nil, nil, "Byte 0 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_1 = ProtoField.new("Body Field Presence Byte 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte1", ftypes.STRING, nil, nil, nil, "Byte 1 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_2 = ProtoField.new("Body Field Presence Byte 2", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte2", ftypes.STRING, nil, nil, nil, "Byte 2 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_3 = ProtoField.new("Body Field Presence Byte 3", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte3", ftypes.STRING, nil, nil, nil, "Byte 3 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_4 = ProtoField.new("Body Field Presence Byte 4", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte4", ftypes.STRING, nil, nil, nil, "Byte 4 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_5 = ProtoField.new("Body Field Presence Byte 5", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldpresencebyte5", ftypes.STRING, nil, nil, nil, "Byte 5 of the Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_fields_presence_map = ProtoField.new("Body Fields Presence Map", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.bodyfieldspresencemap", ftypes.STRING, nil, nil, nil, "Bitmap of the fields and repeating blocks present in the body of the message")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.broker_id = ProtoField.new("Broker ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.brokerid", ftypes.STRING, nil, nil, nil, "The Broker ID of the User As allocated by HKEX")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.broker_location_id = ProtoField.new("Broker Location ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.brokerlocationid", ftypes.STRING, nil, nil, nil, "The location ID of the Submitting Broker Limited to maximum 8 digits")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_reject_code = ProtoField.new("Business Reject Code", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.businessrejectcode", ftypes.UINT16, nil, nil, nil, "Code specifying the reason for the rejection of the business")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_reject_reference_id = ProtoField.new("Business Reject Reference ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.businessrejectreferenceid", ftypes.STRING, nil, nil, nil, "The value of the business-level “ID” field in the message being")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cancel_reject_code = ProtoField.new("Cancel Reject Code", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.cancelrejectcode", ftypes.UINT16, nil, nil, nil, "The reject code indicating the reason for the cancel/amend rejects.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.checksum = ProtoField.new("Checksum", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.checksum", ftypes.UINT32, nil, nil, nil, "CRC32C based checksum, polynomial 0x1EDC6F41, over the header and the body")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.client_order_id = ProtoField.new("Client Order ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.clientorderid", ftypes.STRING, nil, nil, nil, "Client specified identifier of the order. Limited to maximum 8 digits")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.comp_id = ProtoField.new("Comp ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.compid", ftypes.STRING, nil, nil, nil, "Comp ID assigned to the sender of the message")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.counterparty_broker_id = ProtoField.new("Counterparty Broker ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.counterpartybrokerid", ftypes.STRING, nil, nil, nil, "The Broker ID of the user sitting on the opposite side of the trade")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cumulative_quantity = ProtoField.new("Cumulative Quantity", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.cumulativequantity", ftypes.DOUBLE, nil, nil, nil, "Cumulative execution quantity")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.disclosure_instructions = ProtoField.new("Disclosure Instructions", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.disclosureinstructions", ftypes.UINT16, nil, nil, nil, "Disclosure Instructions to convey.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.disclosure_instructions_none = ProtoField.new("None", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.disclosureinstructions.none", ftypes.UINT16, {[0]="Not Set", [1]="Set"}, base.DEC, 1, "Bit 0 = None (No specific information to disclose)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.end_sequence = ProtoField.new("End Sequence", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.endsequence", ftypes.UINT32, nil, nil, nil, "Sequence number of the last message expected to be resent.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_0 = ProtoField.new("Entitlement Bit 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit0", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_1 = ProtoField.new("Entitlement Bit 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_10 = ProtoField.new("Entitlement Bit 10", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit10", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_11 = ProtoField.new("Entitlement Bit 11", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit11", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_12 = ProtoField.new("Entitlement Bit 12", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit12", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_13 = ProtoField.new("Entitlement Bit 13", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit13", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_14 = ProtoField.new("Entitlement Bit 14", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit14", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_15 = ProtoField.new("Entitlement Bit 15", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit15", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_2 = ProtoField.new("Entitlement Bit 2", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_3 = ProtoField.new("Entitlement Bit 3", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_4 = ProtoField.new("Entitlement Bit 4", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_5 = ProtoField.new("Entitlement Bit 5", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_6 = ProtoField.new("Entitlement Bit 6", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_7 = ProtoField.new("Entitlement Bit 7", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_8 = ProtoField.new("Entitlement Bit 8", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_9 = ProtoField.new("Entitlement Bit 9", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementbit9", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Entitlements Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_id = ProtoField.new("Entitlement ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementid", ftypes.STRING, nil, nil, nil, "Unique identifier for a specific Entitlement Group instance")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_indicator = ProtoField.new("Entitlement Indicator", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementindicator", ftypes.UINT8, nil, nil, nil, "Determines if the party is entitled for the specified Entitlement")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_presence_byte_0 = ProtoField.new("Entitlement Presence Byte 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementpresencebyte0", ftypes.STRING, nil, nil, nil, "Byte 0 of the No Entitlements Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_presence_byte_1 = ProtoField.new("Entitlement Presence Byte 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementpresencebyte1", ftypes.STRING, nil, nil, nil, "Byte 1 of the No Entitlements Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_report_id = ProtoField.new("Entitlement Report ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementreportid", ftypes.STRING, nil, nil, nil, "A unique ID assigned to the Party Entitlement Report by the")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_request_id = ProtoField.new("Entitlement Request ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementrequestid", ftypes.STRING, nil, nil, nil, "A unique identifier assigned to the Party Entitlement Request")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_type = ProtoField.new("Entitlement Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementtype", ftypes.UINT8, nil, nil, nil, "Absence of this field indicates the meaning of the entitlement is")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlements_group = ProtoField.new("Entitlements Group", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementsgroup", ftypes.STRING, nil, nil, nil, "One entry of the No Entitlements repeating block")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.exec_restatement_reason = ProtoField.new("Exec Restatement Reason", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.execrestatementreason", ftypes.UINT16, nil, nil, nil, "Code to identify the reason for an Execution Report message with")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.exec_type = ProtoField.new("Exec Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.exectype", ftypes.STRING, nil, nil, nil, "Execution Type that indicates the reason for the generation of the")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_id = ProtoField.new("Execution ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.executionid", ftypes.STRING, nil, nil, nil, "Unique Execution ID assigned by the system for each Execution")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_price = ProtoField.new("Execution Price", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.executionprice", ftypes.DOUBLE)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_quantity = ProtoField.new("Execution Quantity", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.executionquantity", ftypes.DOUBLE, nil, nil, nil, "Execution Size")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.gap_fill = ProtoField.new("Gap Fill", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.gapfill", ftypes.STRING, nil, nil, nil, "Indicates whether the sequence number is to be interpreted in a")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.last_fragment = ProtoField.new("Last Fragment", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.lastfragment", ftypes.UINT8, nil, nil, nil, "Indicates whether this message is that last in a sequence of")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.leaves_quantity = ProtoField.new("Leaves Quantity", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.leavesquantity", ftypes.DOUBLE, nil, nil, nil, "Open order quantity")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.length = ProtoField.new("Length", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.length", ftypes.UINT16, nil, nil, nil, "Length of the message including all the fields in the message (i.e.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text = ProtoField.new("Logout Text", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.logouttext", ftypes.STRING, nil, nil, nil, "Textual reason for the logout.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text_data = ProtoField.new("Logout Text Data", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.logouttextdata", ftypes.STRING, nil, nil, nil, "Textual reason for the logout.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text_length = ProtoField.new("Logout Text Length", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.logouttextlength", ftypes.UINT16, nil, nil, nil, "Length in bytes of Logout Text, the null character included")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_reject_code = ProtoField.new("Lookup Reject Code", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.lookuprejectcode", ftypes.UINT8, nil, nil, nil, "Code to identity the lookup request rejection:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lot_type = ProtoField.new("Lot Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.lottype", ftypes.UINT8, nil, nil, nil, "Defines the lot type assigned to the order. The absence of this field")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_0 = ProtoField.new("Market Segment Bit 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit0", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_1 = ProtoField.new("Market Segment Bit 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_10 = ProtoField.new("Market Segment Bit 10", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit10", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_11 = ProtoField.new("Market Segment Bit 11", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit11", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_12 = ProtoField.new("Market Segment Bit 12", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit12", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_13 = ProtoField.new("Market Segment Bit 13", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit13", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_14 = ProtoField.new("Market Segment Bit 14", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit14", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_15 = ProtoField.new("Market Segment Bit 15", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit15", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_2 = ProtoField.new("Market Segment Bit 2", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_3 = ProtoField.new("Market Segment Bit 3", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_4 = ProtoField.new("Market Segment Bit 4", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_5 = ProtoField.new("Market Segment Bit 5", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_6 = ProtoField.new("Market Segment Bit 6", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_7 = ProtoField.new("Market Segment Bit 7", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_8 = ProtoField.new("Market Segment Bit 8", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_9 = ProtoField.new("Market Segment Bit 9", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentbit9", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Market Segment Scope Group Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_id = ProtoField.new("Market Segment ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentid", ftypes.STRING, nil, nil, nil, "Identifies a market / market segment in the entitlement scope:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_presence_byte_0 = ProtoField.new("Market Segment Presence Byte 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentpresencebyte0", ftypes.STRING, nil, nil, nil, "Byte 0 of the No Market Segment Scope Group Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_presence_byte_1 = ProtoField.new("Market Segment Presence Byte 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentpresencebyte1", ftypes.STRING, nil, nil, nil, "Byte 1 of the No Market Segment Scope Group Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segments_group = ProtoField.new("Market Segments Group", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentsgroup", ftypes.STRING, nil, nil, nil, "One entry of the No Market Segments repeating block")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.match_type = ProtoField.new("Match Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.matchtype", ftypes.UINT8, nil, nil, nil, "The point in the matching process at which this trade was")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.max_price_levels = ProtoField.new("Max Price Levels", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.maxpricelevels", ftypes.UINT8, nil, nil, nil, "The maximum number of price levels to trade through")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_reject_code = ProtoField.new("Message Reject Code", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.messagerejectcode", ftypes.UINT16, nil, nil, nil, "Code specifying the reason for the session level rejection:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_type = ProtoField.new("Message Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.messagetype", ftypes.UINT8, nil, nil, nil, "Defines the message type:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_password = ProtoField.new("New Password", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.newpassword", ftypes.STRING, nil, nil, nil, "New password for Comp ID")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_sequence_number = ProtoField.new("New Sequence Number", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.newsequencenumber", ftypes.UINT32, nil, nil, nil, "Indicates the sequence number of the next message to be sent by")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.next_expected_message_sequence = ProtoField.new("Next Expected Message Sequence", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nextexpectedmessagesequence", ftypes.UINT32, nil, nil, nil, "Indicates the next expected message sequence number by the")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements = ProtoField.new("No Entitlements", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.noentitlements", ftypes.UINT16, nil, nil, nil, "The number of entitlements attached to a Broker ID specified in")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements_block = ProtoField.new("No Entitlements Block", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.noentitlementsblock", ftypes.STRING, nil, nil, nil, "No Entitlements and its entries: the count leads, so the entries can read it at a fixed distance")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements_body_fields_presence_map = ProtoField.new("No Entitlements Body Fields Presence Map", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.noentitlementsbodyfieldspresencemap", ftypes.STRING, nil, nil, nil, "Bitmap of the fields and nested repeating blocks present in this entry")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segment_scope_group_presence_map = ProtoField.new("No Market Segment Scope Group Presence Map", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nomarketsegmentscopegrouppresencemap", ftypes.STRING, nil, nil, nil, "Bitmap of the fields and nested repeating blocks present in this entry")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segments = ProtoField.new("No Market Segments", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nomarketsegments", ftypes.UINT16, nil, nil, nil, "Number of market segments in entitlement scope")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segments_block = ProtoField.new("No Market Segments Block", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nomarketsegmentsblock", ftypes.STRING, nil, nil, nil, "No Market Segments and its entries: the count leads, so the entries can read it at a fixed distance")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles = ProtoField.new("No Throttles", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nothrottles", ftypes.UINT16, nil, nil, nil, "The number of Throttles to follow in the User Response message.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles_block = ProtoField.new("No Throttles Block", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nothrottlesblock", ftypes.STRING, nil, nil, nil, "No Throttles and its entries: the count leads, so the entries can read it at a fixed distance")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles_body_fields_presence_map = ProtoField.new("No Throttles Body Fields Presence Map", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.nothrottlesbodyfieldspresencemap", ftypes.STRING, nil, nil, nil, "Bitmap of the fields and nested repeating blocks present in this entry")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_capacity = ProtoField.new("Order Capacity", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.ordercapacity", ftypes.UINT8, nil, nil, nil, "Designates the capacity of the firm placing the order")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_id = ProtoField.new("Order ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.orderid", ftypes.STRING, nil, nil, nil, "Order ID of the order")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_quantity = ProtoField.new("Order Quantity", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.orderquantity", ftypes.DOUBLE, nil, nil, nil, "Total order quantity of the order Limited to maximum")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_reject_code = ProtoField.new("Order Reject Code", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.orderrejectcode", ftypes.UINT16, nil, nil, nil, "Reject code indicating the reason for the order reject:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_status = ProtoField.new("Order Status", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.orderstatus", ftypes.UINT8, nil, nil, nil, "Order status after applying the transaction that is being")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_type = ProtoField.new("Order Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.ordertype", ftypes.UINT8, nil, nil, nil, "Order type applicable to the order.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.original_client_order_id = ProtoField.new("Original Client Order ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.originalclientorderid", ftypes.STRING, nil, nil, nil, "Client Order ID of the order being amended or cancelled Limited to maximum 8 digits")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.owning_broker_id = ProtoField.new("Owning Broker ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.owningbrokerid", ftypes.STRING, nil, nil, nil, "Order owner’s Broker ID as defined within the CCCG.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.password = ProtoField.new("Password", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.password", ftypes.STRING, nil, nil, nil, "Password assigned to the Comp ID.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.position_effect = ProtoField.new("Position Effect", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.positioneffect", ftypes.UINT8, nil, nil, nil, "Indicates whether the resulting position after a trade should be an")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.possdup = ProtoField.new("Possdup", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.possdup", ftypes.UINT8, nil, nil, nil, "Indicates possible retransmission of message with this sequence")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.possresend = ProtoField.new("Possresend", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.possresend", ftypes.UINT8, nil, nil, nil, "Indicates that message may contain information that has been")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.price = ProtoField.new("Price", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.price", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.primary_ip = ProtoField.new("Primary IP", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.primaryip", ftypes.STRING, nil, nil, nil, "The IP of the primary service in case of successful lookup, in x.x.x.x")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.primary_port = ProtoField.new("Primary Port", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.primaryport", ftypes.UINT16, nil, nil, nil, "The port of the primary service in case of successful lookup")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.protocol_type = ProtoField.new("Protocol Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.protocoltype", ftypes.UINT8, nil, nil, nil, "The type of protocol required by the client in order to connect to")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason = ProtoField.new("Reason", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.reason", ftypes.STRING, nil, nil, nil, "Textual description of the transaction that is being communicated")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason_data = ProtoField.new("Reason Data", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.reasondata", ftypes.STRING, nil, nil, nil, "Textual description of the transaction that is being communicated")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason_length = ProtoField.new("Reason Length", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.reasonlength", ftypes.UINT16, nil, nil, nil, "Length in bytes of Reason, the null character included")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_field_name = ProtoField.new("Reference Field Name", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.referencefieldname", ftypes.STRING, nil, nil, nil, "Name of the field (as per the data dictionary) which caused the")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_message_type = ProtoField.new("Reference Message Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.referencemessagetype", ftypes.UINT8, nil, nil, nil, "Type of message rejected.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_sequence_number = ProtoField.new("Reference Sequence Number", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.referencesequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the message which caused the rejection")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_test_request_id = ProtoField.new("Reference Test Request ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.referencetestrequestid", ftypes.UINT16, nil, nil, nil, "Required if the Heat Beat is in response to a Test Request. The")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.request_result = ProtoField.new("Request Result", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.requestresult", ftypes.UINT16, nil, nil, nil, "Conditionally required if the Party Entitlement Report is in")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.secondary_ip = ProtoField.new("Secondary IP", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.secondaryip", ftypes.STRING, nil, nil, nil, "The IP of the mirror service in case of successful lookup")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.secondary_port = ProtoField.new("Secondary Port", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.secondaryport", ftypes.UINT16, nil, nil, nil, "The port of the mirror service in case of successful lookup")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_exchange = ProtoField.new("Security Exchange", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.securityexchange", ftypes.STRING, nil, nil, nil, "The market which is used to identify the security:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_id = ProtoField.new("Security ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.securityid", ftypes.STRING, nil, nil, nil, "Instrument identifier value of security ID source type.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_id_source = ProtoField.new("Security ID Source", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.securityidsource", ftypes.UINT8, nil, nil, nil, "Identifies the source of the security ID:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.sequence_number = ProtoField.new("Sequence Number", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.sequencenumber", ftypes.UINT32, nil, nil, nil, "Message sequence number applicable to the message.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.session_status = ProtoField.new("Session Status", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.sessionstatus", ftypes.UINT8, nil, nil, nil, "Status of the Binary session. Required if the message is generated")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.side = ProtoField.new("Side", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.side", ftypes.UINT8, nil, nil, nil, "Side of the order:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.spsa_investor_id = ProtoField.new("SPSA Investor ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.spsainvestorid", ftypes.STRING, nil, nil, nil, "Investor ID as assigned by CCASS for a Special Segregated Account Limited to maximum 6 digits")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.start_of_message = ProtoField.new("Start Of Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.startofmessage", ftypes.UINT8, nil, nil, nil, "Indicates the starting point of a message.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.start_sequence = ProtoField.new("Start Sequence", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.startsequence", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message expected to be resent")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.status = ProtoField.new("Status", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.status", ftypes.UINT8, nil, nil, nil, "Indicates whether the Lookup Request was accepted or rejected")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.submitting_broker_id = ProtoField.new("Submitting Broker ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.submittingbrokerid", ftypes.STRING, nil, nil, nil, "The Broker ID of the user that is submitting the new order")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_message_indicator = ProtoField.new("Test Message Indicator", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.testmessageindicator", ftypes.UINT8, nil, nil, nil, "The Test Message Indicator field will be used to indicate whether")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_request_id = ProtoField.new("Test Request ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.testrequestid", ftypes.UINT16, nil, nil, nil, "A unique ID applicable to the Test Request.")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text = ProtoField.new("Text", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.text", ftypes.STRING, nil, nil, nil, "Free Text")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text_data = ProtoField.new("Text Data", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.textdata", ftypes.STRING, nil, nil, nil, "Free Text")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text_length = ProtoField.new("Text Length", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.textlength", ftypes.UINT16, nil, nil, nil, "Length in bytes of Text, the null character included")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_action = ProtoField.new("Throttle Action", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttleaction", ftypes.UINT8, nil, nil, nil, "Indicates the action to be taken should the throttle limit be")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_0 = ProtoField.new("Throttle Bit 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit0", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_1 = ProtoField.new("Throttle Bit 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_10 = ProtoField.new("Throttle Bit 10", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit10", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_11 = ProtoField.new("Throttle Bit 11", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit11", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_12 = ProtoField.new("Throttle Bit 12", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit12", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_13 = ProtoField.new("Throttle Bit 13", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit13", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_14 = ProtoField.new("Throttle Bit 14", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit14", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_15 = ProtoField.new("Throttle Bit 15", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit15", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_2 = ProtoField.new("Throttle Bit 2", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_3 = ProtoField.new("Throttle Bit 3", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_4 = ProtoField.new("Throttle Bit 4", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_5 = ProtoField.new("Throttle Bit 5", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_6 = ProtoField.new("Throttle Bit 6", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_7 = ProtoField.new("Throttle Bit 7", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_8 = ProtoField.new("Throttle Bit 8", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_9 = ProtoField.new("Throttle Bit 9", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlebit9", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Presence of the field at this position of the No Throttles Body Fields Presence Map")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_no_messages = ProtoField.new("Throttle No Messages", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlenomessages", ftypes.UINT32, nil, nil, nil, "The maximum number of messages allowed by the throttle")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_presence_byte_0 = ProtoField.new("Throttle Presence Byte 0", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlepresencebyte0", ftypes.STRING, nil, nil, nil, "Byte 0 of the No Throttles Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_presence_byte_1 = ProtoField.new("Throttle Presence Byte 1", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlepresencebyte1", ftypes.STRING, nil, nil, nil, "Byte 1 of the No Throttles Body Fields Presence Map, its most significant bit first")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_time_interval = ProtoField.new("Throttle Time Interval", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttletimeinterval", ftypes.UINT16, nil, nil, nil, "Indicates the interval of time in which the Throttle No Messages")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_time_unit = ProtoField.new("Throttle Time Unit", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttletimeunit", ftypes.UINT8, nil, nil, nil, "Indicates the unit in which Throttle Time Interval is expressed:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_type = ProtoField.new("Throttle Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttletype", ftypes.UINT8, nil, nil, nil, "The type of throttle:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttles_group = ProtoField.new("Throttles Group", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlesgroup", ftypes.STRING, nil, nil, nil, "One entry of the No Throttles repeating block")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.tif = ProtoField.new("TIF", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.tif", ftypes.UINT8, nil, nil, nil, "Time qualifier of the order. Absence of this field is interpreted as")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.time_in_force_tif = ProtoField.new("Time In Force TIF", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.timeinforcetif", ftypes.UINT8, nil, nil, nil, "Time qualifier of the order. Absence of this field is interpreted as")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.total_no_party_list = ProtoField.new("Total No Party List", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.totalnopartylist", ftypes.UINT16, nil, nil, nil, "The total number of Broker IDs to be returned across all fragments")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.trade_date = ProtoField.new("Trade Date", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.tradedate", ftypes.UINT32, nil, nil, nil, "Indicates the date of trading day (Format: YYYYMMDD)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.trade_match_id = ProtoField.new("Trade Match ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.tradematchid", ftypes.STRING, nil, nil, nil, "Identifier assigned to a trade by a matching system")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.transaction_time_utc = ProtoField.new("Transaction Time", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time at which the particular message was generated")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.transaction_time = ProtoField.new("Transaction Time", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time at which the particular message was generated")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.type_of_service = ProtoField.new("Type Of Service", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.typeofservice", ftypes.UINT8, nil, nil, nil, "The type of service required by the client:")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.unassigned_presence_bits = ProtoField.new("Unassigned Presence Bits", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.unassignedpresencebits", ftypes.BYTES, nil, nil, nil, "Bytes of the Body Fields Presence Map past the last position any message assigns")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_name = ProtoField.new("User Name", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.username", ftypes.STRING, nil, nil, nil, "Any free format text for user identification")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_request_id = ProtoField.new("User Request ID", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.userrequestid", ftypes.STRING, nil, nil, nil, "Unique identifier assigned for the User Request message")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_request_type = ProtoField.new("User Request Type", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.userrequesttype", ftypes.UINT8, nil, nil, nil, "Indicates the action required:")

-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Framing
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message = ProtoField.new("Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.message", ftypes.STRING, nil, nil, nil, "One binary message: header, body and trailer")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_header = ProtoField.new("Message Header", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.messageheader", ftypes.STRING, nil, nil, nil, "Header of every message, all of whose fields are mandatory")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.packet = ProtoField.new("Packet", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.packet", ftypes.STRING, nil, nil, nil, "HKEX CCCG Binary Trading Protocol messages carried by a Tcp segment")

-- Hkex ChinaConnect OrderEntry 1.4 Application Messages
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_message_reject_message = ProtoField.new("Business Message Reject Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.businessmessagerejectmessage", ftypes.STRING, nil, nil, nil, "Business Message Reject (9)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.cancelordermessage", ftypes.STRING, nil, nil, nil, "Cancel Order (13)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_report_message = ProtoField.new("Execution Report Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.executionreportmessage", ftypes.STRING, nil, nil, nil, "Execution Report (10)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_order_single_message = ProtoField.new("New Order Single Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.newordersinglemessage", ftypes.STRING, nil, nil, nil, "New Order - Single (11)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.party_entitlement_report_message = ProtoField.new("Party Entitlement Report Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.partyentitlementreportmessage", ftypes.STRING, nil, nil, nil, "Party Entitlement Report (28)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.party_entitlement_request_message = ProtoField.new("Party Entitlement Request Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.partyentitlementrequestmessage", ftypes.STRING, nil, nil, nil, "Party Entitlement Request (27)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_entitlement_request_message = ProtoField.new("Throttle Entitlement Request Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttleentitlementrequestmessage", ftypes.STRING, nil, nil, nil, "Throttle Entitlement Request (25)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_entitlement_response_message = ProtoField.new("Throttle Entitlement Response Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttleentitlementresponsemessage", ftypes.STRING, nil, nil, nil, "Throttle Entitlement Response (26)")

-- Hkex ChinaConnect OrderEntry 1.4 Session Messages
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.heartbeatmessage", ftypes.STRING, nil, nil, nil, "Heartbeat (0)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logon_message = ProtoField.new("Logon Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.logonmessage", ftypes.STRING, nil, nil, nil, "Logon (5)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_message = ProtoField.new("Logout Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.logoutmessage", ftypes.STRING, nil, nil, nil, "Logout (6)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_request_message = ProtoField.new("Lookup Request Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.lookuprequestmessage", ftypes.STRING, nil, nil, nil, "Lookup Request (7)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_response_message = ProtoField.new("Lookup Response Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.lookupresponsemessage", ftypes.STRING, nil, nil, nil, "Lookup Response (8)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reject_message = ProtoField.new("Reject Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.rejectmessage", ftypes.STRING, nil, nil, nil, "Reject (3)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.resend_request_message = ProtoField.new("Resend Request Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.resendrequestmessage", ftypes.STRING, nil, nil, nil, "Resend Request (2)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.sequence_reset_message = ProtoField.new("Sequence Reset Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.sequenceresetmessage", ftypes.STRING, nil, nil, nil, "Sequence Reset (4)")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_request_message = ProtoField.new("Test Request Message", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.testrequestmessage", ftypes.STRING, nil, nil, nil, "Test Request (1)")

-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Generated Fields
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlements_group_index = ProtoField.new("Entitlements Group Index", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.entitlementsgroupindex", ftypes.UINT16)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segments_group_index = ProtoField.new("Market Segments Group Index", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.marketsegmentsgroupindex", ftypes.UINT16)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttles_group_index = ProtoField.new("Throttles Group Index", "hkex.chinaconnect.orderentry.cccgbinary.v1.4.throttlesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.undecoded = ProtoExpert.new("hkex.chinaconnect.orderentry.cccgbinary.v1.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.trailing_bytes = ProtoExpert.new("hkex.chinaconnect.orderentry.cccgbinary.v1.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.length_too_small = ProtoExpert.new("hkex.chinaconnect.orderentry.cccgbinary.v1.4.lengthtoosmall", "Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.checksum_incorrect = ProtoExpert.new("hkex.chinaconnect.orderentry.cccgbinary.v1.4.checksumincorrect", "Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
hkex_chinaconnect_orderentry_cccgbinary_v1_4.timestamp_format = 3

-- Checksums are verified only where the reader asks
hkex_chinaconnect_orderentry_cccgbinary_v1_4.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Element Dissection Options
show.structs = true
show.application_messages = true
show.session_messages = true
show.headers = true
show.indexes = true

-- Register Hkex ChinaConnect OrderEntry CccgBinary 1.4 Show Options
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_application_messages then
    show.application_messages = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_application_messages
  end
  if show.headers ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_headers then
    show.headers = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_headers
  end
  if show.session_messages ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_session_messages then
    show.session_messages = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_session_messages
  end
  if show.structs ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_structs then
    show.structs = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_structs
  end
  if show.indexes ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_indexes then
    show.indexes = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.show_indexes
  end
  if hkex_chinaconnect_orderentry_cccgbinary_v1_4.timestamp_format ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.timestamp_format then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.timestamp_format = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.timestamp_format
  end
  if hkex_chinaconnect_orderentry_cccgbinary_v1_4.verify_checksums ~= omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.verify_checksums then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.verify_checksums = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.prefs.verify_checksums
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


-- Crc32c remainders of each byte value, built on first use
local checksum_crc32c_table = nil

-- Crc32c checksum: the Castagnoli crc of the range, those of the checksum itself left out or counted as zeros
local function checksum_crc32c(range, skip, length, zeroed)
  if checksum_crc32c_table == nil then
    checksum_crc32c_table = {}

    for value = 0, 255 do
      local remainder = value

      for _ = 1, 8 do
        if bit.band(remainder, 1) == 1 then
          remainder = bit.bxor(bit.rshift(remainder, 1), 0x82F63B78)
        else
          remainder = bit.rshift(remainder, 1)
        end
      end

      checksum_crc32c_table[value] = remainder
    end
  end

  local bytes = range:bytes()
  local crc = 0xFFFFFFFF

  for index = 0, bytes:len() - 1 do
    local own = index >= skip and index < skip + length

    if not own or zeroed then
      local byte = own and 0 or bytes:get_index(index)
      crc = bit.bxor(checksum_crc32c_table[bit.band(bit.bxor(crc, byte), 0xFF)], bit.rshift(crc, 8))
    end
  end

  crc = bit.bxor(crc, 0xFFFFFFFF)

  if crc < 0 then
    crc = crc + 4294967296
  end

  return crc
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Hkex ChinaConnect OrderEntry CccgBinary 1.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- BCAN: Identifier of the client assigned by CCEP/TTEP for Northbound

hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan = {}

-- Size: BCAN
hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.size = 21

-- Display: BCAN
hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "BCAN: No Value"
  end

  return "BCAN: "..value
end

-- Dissect: BCAN
hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "BCAN: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.bcan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker ID: The Broker ID of the User As allocated by HKEX

hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id = {}

-- Size: Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.size = 12

-- Display: Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker ID: No Value"
  end

  return "Broker ID: "..value
end

-- Dissect: Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Broker ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Location ID: The location ID of the Submitting Broker Limited to maximum 8 digits

hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id = {}

-- Size: Broker Location ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.size = 11

-- Display: Broker Location ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Location ID: No Value"
  end

  return "Broker Location ID: "..value
end

-- Dissect: Broker Location ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Broker Location ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.broker_location_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Business Reject Code: Code specifying the reason for the rejection of the business

hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code = {}

-- Size: Business Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.size = 2

-- Parse: Business Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.parse = TvbRange.le_uint

-- Display: Business Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.labels = {
  [0] = "Business Reject Code: Other (0)",
  [1] = "Business Reject Code: Unknown ID (1)",
  [2] = "Business Reject Code: Unknown Security (2)",
  [3] = "Business Reject Code: Unspecified Message Type (3)",
  [4] = "Business Reject Code: Application Not Available (4)",
  [5] = "Business Reject Code: Conditionally Required Field Missing (5)",
  [8] = "Business Reject Code: Throttle Limit Exceeded (8)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.labels[value] or "Business Reject Code: Unknown("..value..")"
end

-- Dissect: Business Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Business Reject Reference ID: The value of the business-level “ID” field in the message being

hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id = {}

-- Size: Business Reject Reference ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.size = 21

-- Display: Business Reject Reference ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Business Reject Reference ID: No Value"
  end

  return "Business Reject Reference ID: "..value
end

-- Dissect: Business Reject Reference ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Business Reject Reference ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_reject_reference_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reject Code: The reject code indicating the reason for the cancel/amend rejects.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code = {}

-- Size: Cancel Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.size = 2

-- Parse: Cancel Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.parse = TvbRange.le_uint

-- Display: Cancel Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.labels = {
  [0] = "Cancel Reject Code: Too Late To Cancel (0)",
  [1] = "Cancel Reject Code: Unknown Order (1)",
  [3] = "Cancel Reject Code: Order Already In Pending Cancel Status (3)",
  [6] = "Cancel Reject Code: Duplicate Client Order ID Received (6)",
  [99] = "Cancel Reject Code: Other Default (99)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.labels[value] or "Cancel Reject Code: Unknown("..value..")"
end

-- Dissect: Cancel Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cancel_reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Checksum: CRC32C based checksum, polynomial 0x1EDC6F41, over the header and the body

hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum = {}

-- Size: Checksum
hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.size = 4

-- Parse: Checksum
hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.parse = TvbRange.le_uint

-- Display: Checksum
hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.display = function(value)
  return "Checksum: "..value
end

-- Dissect: Checksum
hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.dissect = function(buffer, offset, packet, parent, span)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.checksum, range, value, display)

  -- Verified only where the reader asks: the Crc32c of the bytes covered, its own left out
  if hkex_chinaconnect_orderentry_cccgbinary_v1_4.verify_checksums then
    local start = span
    local computed = checksum_crc32c(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.checksum_incorrect, "Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Client Order ID: Client specified identifier of the order. Limited to maximum 8 digits

hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id = {}

-- Size: Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size = 21

-- Display: Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Order ID: No Value"
  end

  return "Client Order ID: "..value
end

-- Dissect: Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Client Order ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comp ID: Comp ID assigned to the sender of the message

hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id = {}

-- Size: Comp ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.size = 12

-- Display: Comp ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Comp ID: No Value"
  end

  return "Comp ID: "..value
end

-- Dissect: Comp ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Comp ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.comp_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counterparty Broker ID: The Broker ID of the user sitting on the opposite side of the trade

hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id = {}

-- Size: Counterparty Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.size = 12

-- Display: Counterparty Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Counterparty Broker ID: No Value"
  end

  return "Counterparty Broker ID: "..value
end

-- Dissect: Counterparty Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Counterparty Broker ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.counterparty_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cumulative Quantity: Cumulative execution quantity

hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity = {}

-- Size: Cumulative Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.size = 8

-- Parse: Cumulative Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.parse = TvbRange.le_int64

-- Display: Cumulative Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.display = function(value)
  return "Cumulative Quantity: "..value
end

-- Translate: Cumulative Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Cumulative Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cumulative_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosure Instructions: Disclosure Instructions to convey.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions = {}

-- Size: Disclosure Instructions
hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.size = 2

-- Parse: Disclosure Instructions
hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.parse = TvbRange.le_uint

-- Display: Disclosure Instructions
hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.display = function(value)
  return "Disclosure Instructions: "..value
end

-- Dissect: Disclosure Instructions
hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.disclosure_instructions, range, value, display)
  tree.add(item, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.disclosure_instructions_none, range, value)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence: Sequence number of the last message expected to be resent.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence = {}

-- Size: End Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.size = 4

-- Parse: End Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.parse = TvbRange.le_uint

-- Display: End Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.display = function(value)
  return "End Sequence: "..value
end

-- Dissect: End Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.end_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entitlement ID: Unique identifier for a specific Entitlement Group instance

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id = {}

-- Size: Entitlement ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.size = 21

-- Display: Entitlement ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Entitlement ID: No Value"
  end

  return "Entitlement ID: "..value
end

-- Dissect: Entitlement ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Entitlement ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entitlement Indicator: Determines if the party is entitled for the specified Entitlement

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator = {}

-- Size: Entitlement Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.size = 1

-- Parse: Entitlement Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.parse = TvbRange.uint

-- Display: Entitlement Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.labels = {
  [0] = "Entitlement Indicator: No (0)",
  [1] = "Entitlement Indicator: Yes (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.labels[value] or "Entitlement Indicator: Unknown("..value..")"
end

-- Dissect: Entitlement Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entitlement Report ID: A unique ID assigned to the Party Entitlement Report by the

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id = {}

-- Size: Entitlement Report ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.size = 21

-- Display: Entitlement Report ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Entitlement Report ID: No Value"
  end

  return "Entitlement Report ID: "..value
end

-- Dissect: Entitlement Report ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Entitlement Report ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_report_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entitlement Request ID: A unique identifier assigned to the Party Entitlement Request

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id = {}

-- Size: Entitlement Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.size = 21

-- Display: Entitlement Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Entitlement Request ID: No Value"
  end

  return "Entitlement Request ID: "..value
end

-- Dissect: Entitlement Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Entitlement Request ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entitlement Type: Absence of this field indicates the meaning of the entitlement is

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type = {}

-- Size: Entitlement Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.size = 1

-- Parse: Entitlement Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.parse = TvbRange.uint

-- Display: Entitlement Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.labels = {
  [0] = "Entitlement Type: Trade (0)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.labels[value] or "Entitlement Type: Unknown("..value..")"
end

-- Dissect: Entitlement Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Restatement Reason: Code to identify the reason for an Execution Report message with

hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason = {}

-- Size: Exec Restatement Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.size = 2

-- Parse: Exec Restatement Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.parse = TvbRange.le_uint

-- Display: Exec Restatement Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.labels = {
  [8] = "Exec Restatement Reason: Market Operation (8)",
  [99] = "Exec Restatement Reason: Other Default (99)",
  [105] = "Exec Restatement Reason: Cancel Due To Broker Suspended (105)",
  [106] = "Exec Restatement Reason: Cancel Due To Exchange Participant Suspended (106)",
  [107] = "Exec Restatement Reason: System Cancel (107)",
  [108] = "Exec Restatement Reason: Cancelled By Home Market (108)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.labels[value] or "Exec Restatement Reason: Unknown("..value..")"
end

-- Dissect: Exec Restatement Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.exec_restatement_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type: Execution Type that indicates the reason for the generation of the

hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type = {}

-- Size: Exec Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.size = 1

-- Parse: Exec Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.parse = TvbRange.string

-- Display: Exec Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.labels = {
  ["0"] = "Exec Type: New (0)",
  ["4"] = "Exec Type: Cancel (4)",
  ["6"] = "Exec Type: Pending Cancel (6)",
  ["8"] = "Exec Type: Reject (8)",
  ["A"] = "Exec Type: Pending New (A)",
  ["F"] = "Exec Type: Trade (F)",
  ["X"] = "Exec Type: Cancel Reject (X)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.labels[value] or "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution ID: Unique Execution ID assigned by the system for each Execution

hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id = {}

-- Size: Execution ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.size = 21

-- Display: Execution ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Execution ID: No Value"
  end

  return "Execution ID: "..value
end

-- Dissect: Execution ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Execution ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Price

hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price = {}

-- Size: Execution Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.size = 8

-- Parse: Execution Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.parse = TvbRange.le_int64

-- Display: Execution Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Execution Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Quantity: Execution Size

hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity = {}

-- Size: Execution Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.size = 8

-- Parse: Execution Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.parse = TvbRange.le_int64

-- Display: Execution Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.display = function(value)
  return "Execution Quantity: "..value
end

-- Translate: Execution Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Execution Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Fill: Indicates whether the sequence number is to be interpreted in a

hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill = {}

-- Size: Gap Fill
hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.size = 1

-- Parse: Gap Fill
hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.parse = TvbRange.string

-- Display: Gap Fill
hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.labels = {
  ["N"] = "Gap Fill: Reset (N)",
  ["Y"] = "Gap Fill: Gap Fill (Y)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.labels[value] or "Gap Fill: Unknown("..value..")"
end

-- Dissect: Gap Fill
hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.gap_fill, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Fragment: Indicates whether this message is that last in a sequence of

hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment = {}

-- Size: Last Fragment
hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.size = 1

-- Parse: Last Fragment
hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.parse = TvbRange.uint

-- Display: Last Fragment
hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.labels = {
  [0] = "Last Fragment: No (0)",
  [1] = "Last Fragment: Yes (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.labels[value] or "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.last_fragment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Quantity: Open order quantity

hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity = {}

-- Size: Leaves Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.size = 8

-- Parse: Leaves Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.parse = TvbRange.le_int64

-- Display: Leaves Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.display = function(value)
  return "Leaves Quantity: "..value
end

-- Translate: Leaves Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Leaves Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.leaves_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message including all the fields in the message (i.e.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.length = {}

-- Size: Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.size = 2

-- Parse: Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.parse = TvbRange.le_uint

-- Display: Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text Data: Textual reason for the logout.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_data = {}

-- Display: Logout Text Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_data.display = function(value)
  return "Logout Text Data: "..value
end

-- Dissect runtime sized field: Logout Text Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_data.display(value, packet, parent, size)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Logout Text Length: Length in bytes of Logout Text, the null character included

hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length = {}

-- Size: Logout Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.size = 2

-- Parse: Logout Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.parse = TvbRange.le_uint

-- Display: Logout Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.display = function(value)
  return "Logout Text Length: "..value
end

-- Dissect: Logout Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lookup Reject Code: Code to identity the lookup request rejection:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code = {}

-- Size: Lookup Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.size = 1

-- Parse: Lookup Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.parse = TvbRange.uint

-- Display: Lookup Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.labels = {
  [0] = "Lookup Reject Code: Invalid Client (0)",
  [1] = "Lookup Reject Code: Invalid Service Type (1)",
  [2] = "Lookup Reject Code: Invalid Protocol (2)",
  [3] = "Lookup Reject Code: Client Is Blocked (3)",
  [4] = "Lookup Reject Code: Other (4)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.labels[value] or "Lookup Reject Code: Unknown("..value..")"
end

-- Dissect: Lookup Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type: Defines the lot type assigned to the order. The absence of this field

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type = {}

-- Size: Lot Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.size = 1

-- Parse: Lot Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.parse = TvbRange.uint

-- Display: Lot Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.labels = {
  [2] = "Lot Type: Round Lot (2)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment ID: Identifies a market / market segment in the entitlement scope:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id = {}

-- Size: Market Segment ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.size = 20

-- Display: Market Segment ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.labels = {
  ["ASHR"] = "Market Segment ID: Market Segment For Stocks Listed In Shanghai Under Shanghai Hong Kong Stock Connect (ASHR)",
  ["ASZR"] = "Market Segment ID: Market Segment For Stocks Listed In Shenzhen Under Shenzhen Hong Kong Stock Connect (ASZR)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.labels[value] or "Market Segment ID: Unknown("..value..")"
end

-- Dissect: Market Segment ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Segment ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Type: The point in the matching process at which this trade was

hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type = {}

-- Size: Match Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.size = 1

-- Parse: Match Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.parse = TvbRange.uint

-- Display: Match Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.labels = {
  [4] = "Match Type: Auto Match (4)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.labels[value] or "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.match_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Price Levels: The maximum number of price levels to trade through

hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels = {}

-- Size: Max Price Levels
hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.size = 1

-- Parse: Max Price Levels
hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.parse = TvbRange.uint

-- Display: Max Price Levels
hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.display = function(value)
  return "Max Price Levels: "..value
end

-- Dissect: Max Price Levels
hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.max_price_levels, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Reject Code: Code specifying the reason for the session level rejection:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code = {}

-- Size: Message Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.size = 2

-- Parse: Message Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.parse = TvbRange.le_uint

-- Display: Message Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.labels = {
  [1] = "Message Reject Code: Required Field Missing (1)",
  [2] = "Message Reject Code: Field Not Defined For This Message (2)",
  [3] = "Message Reject Code: Undefined Field (3)",
  [4] = "Message Reject Code: Field Specified Without A Value (4)",
  [5] = "Message Reject Code: Value Is Incorrect Out Of Range For This Field (5)",
  [6] = "Message Reject Code: Incorrect Data Format For Value (6)",
  [9] = "Message Reject Code: Comp ID Problem (9)",
  [11] = "Message Reject Code: Invalid Message Type (11)",
  [13] = "Message Reject Code: Field Appears More Than Once (13)",
  [99] = "Message Reject Code: Other (99)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.labels[value] or "Message Reject Code: Unknown("..value..")"
end

-- Dissect: Message Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Defines the message type:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type = {}

-- Size: Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.size = 1

-- Parse: Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.parse = TvbRange.uint

-- Display: Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.labels = {
  [0] = "Message Type: Heartbeat (0)",
  [1] = "Message Type: Test Request (1)",
  [2] = "Message Type: Resend Request (2)",
  [3] = "Message Type: Reject (3)",
  [4] = "Message Type: Sequence Reset (4)",
  [5] = "Message Type: Logon (5)",
  [6] = "Message Type: Logout (6)",
  [7] = "Message Type: Lookup Request (7)",
  [8] = "Message Type: Lookup Response (8)",
  [9] = "Message Type: Business Message Reject (9)",
  [10] = "Message Type: Execution Report (10)",
  [11] = "Message Type: New Order (11)",
  [13] = "Message Type: Cancel Request (13)",
  [25] = "Message Type: Throttle Entitlement Request (25)",
  [26] = "Message Type: Throttle Entitlement Response (26)",
  [27] = "Message Type: Party Entitlements Request (27)",
  [28] = "Message Type: Party Entitlements Report (28)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Password: New password for Comp ID

hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password = {}

-- Size: New Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.size = 450

-- Display: New Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "New Password: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Sequence Number: Indicates the sequence number of the next message to be sent by

hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number = {}

-- Size: New Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.size = 4

-- Parse: New Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.parse = TvbRange.le_uint

-- Display: New Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.display = function(value)
  return "New Sequence Number: "..value
end

-- Dissect: New Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Expected Message Sequence: Indicates the next expected message sequence number by the

hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence = {}

-- Size: Next Expected Message Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.size = 4

-- Parse: Next Expected Message Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.parse = TvbRange.le_uint

-- Display: Next Expected Message Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.display = function(value)
  return "Next Expected Message Sequence: "..value
end

-- Dissect: Next Expected Message Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.next_expected_message_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Entitlements: The number of entitlements attached to a Broker ID specified in

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements = {}

-- Size: No Entitlements
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.size = 2

-- Parse: No Entitlements
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.parse = TvbRange.le_uint

-- Display: No Entitlements
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.display = function(value)
  return "No Entitlements: "..value
end

-- Dissect: No Entitlements
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Market Segments: Number of market segments in entitlement scope

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments = {}

-- Size: No Market Segments
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.size = 2

-- Parse: No Market Segments
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.parse = TvbRange.le_uint

-- Display: No Market Segments
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.display = function(value)
  return "No Market Segments: "..value
end

-- Dissect: No Market Segments
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segments, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Throttles: The number of Throttles to follow in the User Response message.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles = {}

-- Size: No Throttles
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.size = 2

-- Parse: No Throttles
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.parse = TvbRange.le_uint

-- Display: No Throttles
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.display = function(value)
  return "No Throttles: "..value
end

-- Dissect: No Throttles
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity: Designates the capacity of the firm placing the order

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity = {}

-- Size: Order Capacity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.size = 1

-- Parse: Order Capacity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.parse = TvbRange.uint

-- Display: Order Capacity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.labels = {
  [1] = "Order Capacity: Agency (1)",
  [2] = "Order Capacity: Principal (2)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.labels[value] or "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order ID: Order ID of the order

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id = {}

-- Size: Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.size = 21

-- Display: Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order ID: No Value"
  end

  return "Order ID: "..value
end

-- Dissect: Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Quantity: Total order quantity of the order Limited to maximum

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity = {}

-- Size: Order Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.size = 8

-- Parse: Order Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.parse = TvbRange.le_int64

-- Display: Order Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.display = function(value)
  return "Order Quantity: "..value
end

-- Translate: Order Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Quantity
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reject Code: Reject code indicating the reason for the order reject:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code = {}

-- Size: Order Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.size = 2

-- Parse: Order Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.parse = TvbRange.le_uint

-- Display: Order Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.labels = {
  [3] = "Order Reject Code: Order Exceed Limit (3)",
  [6] = "Order Reject Code: Duplicate Order (6)",
  [13] = "Order Reject Code: Incorrect Qty (13)",
  [22] = "Order Reject Code: Short Sell Not Permitted (22)",
  [99] = "Order Reject Code: Other (99)",
  [101] = "Order Reject Code: Price Exceeds Current Price Band Override Not Allowed (101)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.labels[value] or "Order Reject Code: Unknown("..value..")"
end

-- Dissect: Order Reject Code
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Status: Order status after applying the transaction that is being

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status = {}

-- Size: Order Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.size = 1

-- Parse: Order Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.parse = TvbRange.uint

-- Display: Order Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.labels = {
  [0] = "Order Status: New (0)",
  [1] = "Order Status: Partially Filled (1)",
  [2] = "Order Status: Filled (2)",
  [4] = "Order Status: Cancelled (4)",
  [6] = "Order Status: Pending Cancel (6)",
  [8] = "Order Status: Rejected (8)",
  [10] = "Order Status: Pending New (10)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.labels[value] or "Order Status: Unknown("..value..")"
end

-- Dissect: Order Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Order type applicable to the order.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type = {}

-- Size: Order Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.size = 1

-- Parse: Order Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.parse = TvbRange.uint

-- Display: Order Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.labels = {
  [2] = "Order Type: Limit (2)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Client Order ID: Client Order ID of the order being amended or cancelled Limited to
-- maximum 8 digits

hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id = {}

-- Size: Original Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.size = 21

-- Display: Original Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Original Client Order ID: No Value"
  end

  return "Original Client Order ID: "..value
end

-- Dissect: Original Client Order ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Original Client Order ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.original_client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Owning Broker ID: Order owner’s Broker ID as defined within the CCCG.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id = {}

-- Size: Owning Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.size = 12

-- Display: Owning Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Owning Broker ID: No Value"
  end

  return "Owning Broker ID: "..value
end

-- Dissect: Owning Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Owning Broker ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.owning_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password assigned to the Comp ID.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.password = {}

-- Size: Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.size = 450

-- Display: Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Position Effect: Indicates whether the resulting position after a trade should be an

hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect = {}

-- Size: Position Effect
hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.size = 1

-- Parse: Position Effect
hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.parse = TvbRange.uint

-- Display: Position Effect
hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.labels = {
  [1] = "Position Effect: Close Applicable Only If (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.labels[value] or "Position Effect: Unknown("..value..")"
end

-- Dissect: Position Effect
hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.position_effect, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Possdup: Indicates possible retransmission of message with this sequence

hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup = {}

-- Size: Possdup
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.size = 1

-- Parse: Possdup
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.parse = TvbRange.uint

-- Display: Possdup
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.display = function(value)
  return "Possdup: "..value
end

-- Dissect: Possdup
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.possdup, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Possresend: Indicates that message may contain information that has been

hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend = {}

-- Size: Possresend
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.size = 1

-- Parse: Possresend
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.parse = TvbRange.uint

-- Display: Possresend
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.display = function(value)
  return "Possresend: "..value
end

-- Dissect: Possresend
hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.possresend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price of the order.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.price = {}

-- Size: Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.size = 8

-- Parse: Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.parse = TvbRange.le_int64

-- Display: Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.size
  local range = buffer(offset, length)
  local raw = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.parse(range)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.translate(raw)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary IP: The IP of the primary service in case of successful lookup, in x.x.x.x

hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip = {}

-- Size: Primary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.size = 16

-- Display: Primary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Primary IP: No Value"
  end

  return "Primary IP: "..value
end

-- Dissect: Primary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Primary IP: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.primary_ip, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Port: The port of the primary service in case of successful lookup

hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port = {}

-- Size: Primary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.size = 2

-- Parse: Primary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.parse = TvbRange.le_uint

-- Display: Primary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.display = function(value)
  return "Primary Port: "..value
end

-- Dissect: Primary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.primary_port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Type: The type of protocol required by the client in order to connect to

hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type = {}

-- Size: Protocol Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.size = 1

-- Parse: Protocol Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.parse = TvbRange.uint

-- Display: Protocol Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.labels = {
  [1] = "Protocol Type: Binary (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.labels[value] or "Protocol Type: Unknown("..value..")"
end

-- Dissect: Protocol Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.protocol_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Data: Textual description of the transaction that is being communicated

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_data = {}

-- Display: Reason Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_data.display = function(value)
  return "Reason Data: "..value
end

-- Dissect runtime sized field: Reason Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_data.display(value, packet, parent, size)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Reason Length: Length in bytes of Reason, the null character included

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length = {}

-- Size: Reason Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.size = 2

-- Parse: Reason Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.parse = TvbRange.le_uint

-- Display: Reason Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.display = function(value)
  return "Reason Length: "..value
end

-- Dissect: Reason Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Field Name: Name of the field (as per the data dictionary) which caused the

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name = {}

-- Size: Reference Field Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.size = 50

-- Display: Reference Field Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Field Name: No Value"
  end

  return "Reference Field Name: "..value
end

-- Dissect: Reference Field Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Reference Field Name: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_field_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Message Type: Type of message rejected.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type = {}

-- Size: Reference Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.size = 1

-- Parse: Reference Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.parse = TvbRange.uint

-- Display: Reference Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.display = function(value)
  return "Reference Message Type: "..value
end

-- Dissect: Reference Message Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Sequence Number: Sequence number of the message which caused the rejection

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number = {}

-- Size: Reference Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.size = 4

-- Parse: Reference Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.parse = TvbRange.le_uint

-- Display: Reference Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.display = function(value)
  return "Reference Sequence Number: "..value
end

-- Dissect: Reference Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Test Request ID: Required if the Heat Beat is in response to a Test Request. The

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id = {}

-- Size: Reference Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.size = 2

-- Parse: Reference Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.parse = TvbRange.le_uint

-- Display: Reference Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.display = function(value)
  return "Reference Test Request ID: "..value
end

-- Dissect: Reference Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reference_test_request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Result: Conditionally required if the Party Entitlement Report is in

hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result = {}

-- Size: Request Result
hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.size = 2

-- Parse: Request Result
hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.parse = TvbRange.le_uint

-- Display: Request Result
hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.labels = {
  [0] = "Request Result: Valid Request (0)",
  [1] = "Request Result: Invalid Or Unsupported Request (1)",
  [2] = "Request Result: No Data Found That Match Selection Criteria (2)",
  [3] = "Request Result: Not Authorized To Retrieve Data (3)",
  [4] = "Request Result: Data Temporarily Unavailable (4)",
  [5] = "Request Result: Request For Data Not Supported (5)",
  [99] = "Request Result: Other (99)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.labels[value] or "Request Result: Unknown("..value..")"
end

-- Dissect: Request Result
hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.request_result, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary IP: The IP of the mirror service in case of successful lookup

hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip = {}

-- Size: Secondary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.size = 16

-- Display: Secondary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Secondary IP: No Value"
  end

  return "Secondary IP: "..value
end

-- Dissect: Secondary IP
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Secondary IP: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.secondary_ip, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Port: The port of the mirror service in case of successful lookup

hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port = {}

-- Size: Secondary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.size = 2

-- Parse: Secondary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.parse = TvbRange.le_uint

-- Display: Secondary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.display = function(value)
  return "Secondary Port: "..value
end

-- Dissect: Secondary Port
hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.secondary_port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange: The market which is used to identify the security:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange = {}

-- Size: Security Exchange
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.size = 5

-- Display: Security Exchange
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.labels = {
  ["XSSC"] = "Security Exchange: Stocks Listed In Shanghai Stock Exchange Under Shanghai Hong Kong Stock Connect (XSSC)",
  ["XSEC"] = "Security Exchange: Stocks Listed In Shenzhen Stock Exchange Under Shenzhen Hong Kong Stock Connect (XSEC)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.labels[value] or "Security Exchange: Unknown("..value..")"
end

-- Dissect: Security Exchange
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Exchange: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security ID: Instrument identifier value of security ID source type.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id = {}

-- Size: Security ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.size = 21

-- Display: Security ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security ID: No Value"
  end

  return "Security ID: "..value
end

-- Dissect: Security ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security ID Source: Identifies the source of the security ID:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source = {}

-- Size: Security ID Source
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.size = 1

-- Parse: Security ID Source
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.parse = TvbRange.uint

-- Display: Security ID Source
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.labels = {
  [8] = "Security ID Source: Exchange Symbol (8)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.labels[value] or "Security ID Source: Unknown("..value..")"
end

-- Dissect: Security ID Source
hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.security_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Message sequence number applicable to the message.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number = {}

-- Size: Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.size = 4

-- Parse: Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Status: Status of the Binary session. Required if the message is generated

hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status = {}

-- Size: Session Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.size = 1

-- Parse: Session Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.parse = TvbRange.uint

-- Display: Session Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.labels = {
  [0] = "Session Status: Session Active (0)",
  [1] = "Session Status: Session Password Change (1)",
  [2] = "Session Status: Session Password Due To Expire (2)",
  [3] = "Session Status: New Session Password Does Not Comply With The Policy (3)",
  [4] = "Session Status: Session Logout Complete (4)",
  [5] = "Session Status: Invalid Username Or Password (5)",
  [6] = "Session Status: Account Locked (6)",
  [7] = "Session Status: Logons Are Not Allowed At This Time (7)",
  [8] = "Session Status: Password Expired (8)",
  [100] = "Session Status: Password Change Is Required (100)",
  [101] = "Session Status: Other (101)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.labels[value] or "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.session_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of the order:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.side = {}

-- Size: Side
hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.size = 1

-- Parse: Side
hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.parse = TvbRange.uint

-- Display: Side
hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
  [5] = "Side: Sell Short (5)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- SPSA Investor ID: Investor ID as assigned by CCASS for a Special Segregated Account Limited to
-- maximum 6 digits

hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id = {}

-- Size: SPSA Investor ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.size = 21

-- Display: SPSA Investor ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "SPSA Investor ID: No Value"
  end

  return "SPSA Investor ID: "..value
end

-- Dissect: SPSA Investor ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "SPSA Investor ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.spsa_investor_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Of Message: Indicates the starting point of a message.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message = {}

-- Size: Start Of Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.size = 1

-- Parse: Start Of Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.parse = TvbRange.uint

-- Display: Start Of Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.start_of_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence: Sequence number of the first message expected to be resent

hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence = {}

-- Size: Start Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.size = 4

-- Parse: Start Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.parse = TvbRange.le_uint

-- Display: Start Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.display = function(value)
  return "Start Sequence: "..value
end

-- Dissect: Start Sequence
hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.start_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Indicates whether the Lookup Request was accepted or rejected

hkex_chinaconnect_orderentry_cccgbinary_v1_4.status = {}

-- Size: Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.size = 1

-- Parse: Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.parse = TvbRange.uint

-- Display: Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.labels = {
  [0] = "Status: Accepted (0)",
  [1] = "Status: Rejected (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Submitting Broker ID: The Broker ID of the user that is submitting the new order

hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id = {}

-- Size: Submitting Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.size = 12

-- Display: Submitting Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Submitting Broker ID: No Value"
  end

  return "Submitting Broker ID: "..value
end

-- Dissect: Submitting Broker ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Submitting Broker ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.submitting_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Message Indicator: The Test Message Indicator field will be used to indicate whether

hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator = {}

-- Size: Test Message Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.size = 1

-- Parse: Test Message Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.parse = TvbRange.uint

-- Display: Test Message Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.labels = {
  [0] = "Test Message Indicator: No Production Mode (0)",
  [1] = "Test Message Indicator: Yes Test Mode (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.labels[value] or "Test Message Indicator: Unknown("..value..")"
end

-- Dissect: Test Message Indicator
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_message_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Request ID: A unique ID applicable to the Test Request.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id = {}

-- Size: Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.size = 2

-- Parse: Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.parse = TvbRange.le_uint

-- Display: Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.display = function(value)
  return "Test Request ID: "..value
end

-- Dissect: Test Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text Data: Free Text

hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_data = {}

-- Display: Text Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_data.display = function(value)
  return "Text Data: "..value
end

-- Dissect runtime sized field: Text Data
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_data.display(value, packet, parent, size)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Text Length: Length in bytes of Text, the null character included

hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length = {}

-- Size: Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.size = 2

-- Parse: Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.parse = TvbRange.le_uint

-- Display: Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.display = function(value)
  return "Text Length: "..value
end

-- Dissect: Text Length
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Action: Indicates the action to be taken should the throttle limit be

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action = {}

-- Size: Throttle Action
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.size = 1

-- Parse: Throttle Action
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.parse = TvbRange.uint

-- Display: Throttle Action
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.labels = {
  [2] = "Throttle Action: Rejected (2)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.labels[value] or "Throttle Action: Unknown("..value..")"
end

-- Dissect: Throttle Action
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle No Messages: The maximum number of messages allowed by the throttle

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages = {}

-- Size: Throttle No Messages
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.size = 4

-- Parse: Throttle No Messages
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.parse = TvbRange.le_uint

-- Display: Throttle No Messages
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.display = function(value)
  return "Throttle No Messages: "..value
end

-- Dissect: Throttle No Messages
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_no_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Time Interval: Indicates the interval of time in which the Throttle No Messages

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval = {}

-- Size: Throttle Time Interval
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.size = 2

-- Parse: Throttle Time Interval
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.parse = TvbRange.le_uint

-- Display: Throttle Time Interval
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.display = function(value)
  return "Throttle Time Interval: "..value
end

-- Dissect: Throttle Time Interval
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_time_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Time Unit: Indicates the unit in which Throttle Time Interval is expressed:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit = {}

-- Size: Throttle Time Unit
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.size = 1

-- Parse: Throttle Time Unit
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.parse = TvbRange.uint

-- Display: Throttle Time Unit
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.labels = {
  [0] = "Throttle Time Unit: Seconds Default If Nor Specified (0)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.labels[value] or "Throttle Time Unit: Unknown("..value..")"
end

-- Dissect: Throttle Time Unit
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_time_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Throttle Type: The type of throttle:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type = {}

-- Size: Throttle Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.size = 1

-- Parse: Throttle Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.parse = TvbRange.uint

-- Display: Throttle Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.labels = {
  [0] = "Throttle Type: Inbound Rate Absolute Throttle Rate (0)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.labels[value] or "Throttle Type: Unknown("..value..")"
end

-- Dissect: Throttle Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- TIF: Time qualifier of the order. Absence of this field is interpreted as

hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif = {}

-- Size: TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.size = 1

-- Parse: TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.parse = TvbRange.uint

-- Display: TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.labels = {
  [0] = "TIF: Day Default (0)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.labels[value] or "TIF: Unknown("..value..")"
end

-- Dissect: TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.tif, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force TIF: Time qualifier of the order. Absence of this field is interpreted as

hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif = {}

-- Size: Time In Force TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.size = 1

-- Parse: Time In Force TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.parse = TvbRange.uint

-- Display: Time In Force TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.labels = {
  [0] = "Time In Force TIF: Day Default (0)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.labels[value] or "Time In Force TIF: Unknown("..value..")"
end

-- Dissect: Time In Force TIF
hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.time_in_force_tif, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total No Party List: The total number of Broker IDs to be returned across all fragments

hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list = {}

-- Size: Total No Party List
hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.size = 2

-- Parse: Total No Party List
hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.parse = TvbRange.le_uint

-- Display: Total No Party List
hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.display = function(value)
  return "Total No Party List: "..value
end

-- Dissect: Total No Party List
hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.total_no_party_list, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Indicates the date of trading day (Format: YYYYMMDD)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date = {}

-- Size: Trade Date
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.size = 4

-- Parse: Trade Date
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Match ID: Identifier assigned to a trade by a matching system

hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id = {}

-- Size: Trade Match ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.size = 25

-- Display: Trade Match ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Match ID: No Value"
  end

  return "Trade Match ID: "..value
end

-- Dissect: Trade Match ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Match ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.trade_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: The time at which the particular message was generated

hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time = {}

-- Size: Transaction Time
hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.size = 25

-- Dissect: Transaction Time
hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.transaction_time_utc
  if hkex_chinaconnect_orderentry_cccgbinary_v1_4.timestamp_format == 2 then field = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.transaction_time end

  -- The text read as a date; anything else leaves the parts nil
  local year, month, day, hour, minute, second, millis = text:match("^(%d%d%d%d)(%d%d)(%d%d)%-(%d%d):(%d%d):(%d%d)%.(%d%d%d)$")
  year, month, day = tonumber(year), tonumber(month), tonumber(day)

  if year == nil or month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Transaction Time: " .. text)
    return offset + length, text
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + tonumber(hour) * 3600 + tonumber(minute) * 60 + tonumber(second)
  local nanos = tonumber(millis) * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-- ***********************************************************************
-- Type Of Service: The type of service required by the client:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service = {}

-- Size: Type Of Service
hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.size = 1

-- Parse: Type Of Service
hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.parse = TvbRange.uint

-- Display: Type Of Service
hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.labels = {
  [1] = "Type Of Service: Order Input (1)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.labels[value] or "Type Of Service: Unknown("..value..")"
end

-- Dissect: Type Of Service
hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.type_of_service, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unassigned Presence Bits: Bytes of the Body Fields Presence Map past the last position any
-- message assigns

hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits = {}

-- Size: Unassigned Presence Bits
hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.size = 26

-- Parse: Unassigned Presence Bits
hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.parse = TvbRange.bytes

-- Display: Unassigned Presence Bits
hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.display = function(value)
  return "Unassigned Presence Bits: "..value
end

-- Dissect: Unassigned Presence Bits
hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.parse(range):tohex(false, " ")
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.unassigned_presence_bits, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- User Name: Any free format text for user identification

hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name = {}

-- Size: User Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.size = 50

-- Display: User Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Name: No Value"
  end

  return "User Name: "..value
end

-- Dissect: User Name
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "User Name: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Request ID: Unique identifier assigned for the User Request message

hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id = {}

-- Size: User Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.size = 20

-- Display: User Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Request ID: No Value"
  end

  return "User Request ID: "..value
end

-- Dissect: User Request ID
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.size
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

  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "User Request ID: No Value"
  end

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Request Type: Indicates the action required:

hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type = {}

-- Size: User Request Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.size = 1

-- Parse: User Request Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.parse = TvbRange.uint

-- Display: User Request Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.labels = {
  [5] = "User Request Type: Request Throttle Limit (5)",
}

hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.display = function(value)
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.labels[value] or "User Request Type: Unknown("..value..")"
end

-- Dissect: User Request Type
hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.size
  local range = buffer(offset, length)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.user_request_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Hkex ChinaConnect OrderEntry CccgBinary 1.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Throttle Presence Byte 1: Byte 1 of the No Throttles Body Fields Presence Map, its most
-- significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1 = {}

-- Size: Throttle Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.size = 1

-- Parse: Throttle Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.parse = TvbRange.le_uint

-- Display: Throttle Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Throttle Bit 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 8"
  end
  -- Is Throttle Bit 9 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 9"
  end
  -- Is Throttle Bit 10 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 10"
  end
  -- Is Throttle Bit 11 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 11"
  end
  -- Is Throttle Bit 12 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 12"
  end
  -- Is Throttle Bit 13 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 13"
  end
  -- Is Throttle Bit 14 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 14"
  end
  -- Is Throttle Bit 15 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 15"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Throttle Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.bits = function(range, value, packet, parent)

  -- Throttle Bit 8: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_8, range, value)

  -- Throttle Bit 9: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_9, range, value)

  -- Throttle Bit 10: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_10, range, value)

  -- Throttle Bit 11: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_11, range, value)

  -- Throttle Bit 12: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_12, range, value)

  -- Throttle Bit 13: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_13, range, value)

  -- Throttle Bit 14: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_14, range, value)

  -- Throttle Bit 15: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_15, range, value)
end

-- Dissect: Throttle Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_presence_byte_1, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Throttle Presence Byte 0: Byte 0 of the No Throttles Body Fields Presence Map, its most
-- significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0 = {}

-- Size: Throttle Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.size = 1

-- Parse: Throttle Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.parse = TvbRange.le_uint

-- Display: Throttle Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Throttle Bit 0 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 0"
  end
  -- Is Throttle Bit 1 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 1"
  end
  -- Is Throttle Bit 2 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 2"
  end
  -- Is Throttle Bit 3 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 3"
  end
  -- Is Throttle Bit 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 4"
  end
  -- Is Throttle Bit 5 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 5"
  end
  -- Is Throttle Bit 6 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 6"
  end
  -- Is Throttle Bit 7 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Throttle Bit 7"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Throttle Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.bits = function(range, value, packet, parent)

  -- Throttle Bit 0: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_0, range, value)

  -- Throttle Bit 1: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_1, range, value)

  -- Throttle Bit 2: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_2, range, value)

  -- Throttle Bit 3: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_3, range, value)

  -- Throttle Bit 4: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_4, range, value)

  -- Throttle Bit 5: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_5, range, value)

  -- Throttle Bit 6: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_6, range, value)

  -- Throttle Bit 7: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_bit_7, range, value)
end

-- Dissect: Throttle Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_presence_byte_0, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- No Throttles Body Fields Presence Map: Bitmap of the fields and nested repeating blocks present
-- in this entry

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map = {}

-- Size: No Throttles Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.size =
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.size

-- Display: No Throttles Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Throttles Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Throttle Presence Byte 0: Struct of 8 fields
  index, throttle_presence_byte_0 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_0.dissect(buffer, index, packet, parent)

  -- Throttle Presence Byte 1: Struct of 8 fields
  index, throttle_presence_byte_1 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_presence_byte_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: No Throttles Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles_body_fields_presence_map, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Throttles Group: One entry of the No Throttles repeating block

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group = {}

-- Calculate size of: Throttles Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.size

  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(throttle_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.size

  end

  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(throttle_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.size

  end

  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(throttle_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.size

  end

  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(throttle_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.size

  end

  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local throttle_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(throttle_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.size

  end

  return index
end

-- Display: Throttles Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Throttles Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.fields = function(buffer, offset, packet, parent, throttles_group_index)
  local index = offset

  -- Implicit Throttles Group Index
  if throttles_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttles_group_index, throttles_group_index)
    tree.set_generated(iteration)
  end

  -- No Throttles Body Fields Presence Map: Struct of 2 fields
  index, no_throttles_body_fields_presence_map = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_body_fields_presence_map.dissect(buffer, index, packet, parent)

  -- Dependency element: Throttle Presence Byte 0
  local throttle_presence_byte_0 = buffer(index - 2, 1):le_uint()

  -- Runtime optional field: Throttle Action
  local throttle_action = nil

  local throttle_action_exists = bit.rshift(bit.band(throttle_presence_byte_0, 0x80), 7) == 1

  if throttle_action_exists then
    index, throttle_action = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_action.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Throttle Presence Byte 0
  local throttle_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Throttle Type
  local throttle_type = nil

  local throttle_type_exists = bit.rshift(bit.band(throttle_presence_byte_0, 0x40), 6) == 1

  if throttle_type_exists then
    index, throttle_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Throttle Presence Byte 0
  local throttle_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Throttle No Messages
  local throttle_no_messages = nil

  local throttle_no_messages_exists = bit.rshift(bit.band(throttle_presence_byte_0, 0x20), 5) == 1

  if throttle_no_messages_exists then
    index, throttle_no_messages = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_no_messages.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Throttle Presence Byte 0
  local throttle_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Throttle Time Interval
  local throttle_time_interval = nil

  local throttle_time_interval_exists = bit.rshift(bit.band(throttle_presence_byte_0, 0x10), 4) == 1

  if throttle_time_interval_exists then
    index, throttle_time_interval = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_interval.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Throttle Presence Byte 0
  local throttle_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Throttle Time Unit
  local throttle_time_unit = nil

  local throttle_time_unit_exists = bit.rshift(bit.band(throttle_presence_byte_0, 0x08), 3) == 1

  if throttle_time_unit_exists then
    index, throttle_time_unit = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_time_unit.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Throttles Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.dissect = function(buffer, offset, packet, parent, throttles_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttles_group, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.fields(buffer, offset, packet, parent, throttles_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.fields(buffer, offset, packet, parent, throttles_group_index)
  end
end

-- ***********************************************************************
-- No Throttles Block: No Throttles and its entries: the count leads, so the entries can read it at
-- a fixed distance

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block = {}

-- Calculate size of: No Throttles Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.size

  -- Calculate field size from count
  local throttles_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, throttles_group_count do
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.size(buffer, offset + index)
  end
  return index
end

-- Display: No Throttles Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Throttles Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Throttles: UInt16
  index, no_throttles = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles.dissect(buffer, index, packet, parent)

  -- Repeating: Throttles Group
  for throttles_group_index = 1, no_throttles do
    index, throttles_group = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttles_group.dissect(buffer, index, packet, parent, throttles_group_index)
  end

  return index
end

-- Dissect: No Throttles Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_throttles_block, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Throttle Entitlement Response Message: Throttle Entitlement Response (26)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message = {}

-- Calculate size of: Throttle Entitlement Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.size(buffer, offset + index)

  end

  return index
end

-- Display: Throttle Entitlement Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Throttle Entitlement Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: User Request ID
  local user_request_id = nil

  local user_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if user_request_id_exists then
    index, user_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: User Name
  local user_name = nil

  local user_name_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if user_name_exists then
    index, user_name = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: No Throttles Block
  local no_throttles_block = nil

  local no_throttles_block_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if no_throttles_block_exists then
    index, no_throttles_block = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_throttles_block.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Throttle Entitlement Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_entitlement_response_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Throttle Entitlement Request Message: Throttle Entitlement Request (25)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message = {}

-- Calculate size of: Throttle Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.size

  end

  return index
end

-- Display: Throttle Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Throttle Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: User Request ID
  local user_request_id = nil

  local user_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if user_request_id_exists then
    index, user_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: User Request Type
  local user_request_type = nil

  local user_request_type_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if user_request_type_exists then
    index, user_request_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_request_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: User Name
  local user_name = nil

  local user_name_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if user_name_exists then
    index, user_name = hkex_chinaconnect_orderentry_cccgbinary_v1_4.user_name.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Throttle Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.throttle_entitlement_request_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Segment Presence Byte 1: Byte 1 of the No Market Segment Scope Group Presence Map, its
-- most significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1 = {}

-- Size: Market Segment Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.size = 1

-- Parse: Market Segment Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.parse = TvbRange.le_uint

-- Display: Market Segment Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market Segment Bit 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 8"
  end
  -- Is Market Segment Bit 9 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 9"
  end
  -- Is Market Segment Bit 10 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 10"
  end
  -- Is Market Segment Bit 11 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 11"
  end
  -- Is Market Segment Bit 12 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 12"
  end
  -- Is Market Segment Bit 13 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 13"
  end
  -- Is Market Segment Bit 14 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 14"
  end
  -- Is Market Segment Bit 15 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 15"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Segment Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.bits = function(range, value, packet, parent)

  -- Market Segment Bit 8: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_8, range, value)

  -- Market Segment Bit 9: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_9, range, value)

  -- Market Segment Bit 10: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_10, range, value)

  -- Market Segment Bit 11: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_11, range, value)

  -- Market Segment Bit 12: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_12, range, value)

  -- Market Segment Bit 13: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_13, range, value)

  -- Market Segment Bit 14: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_14, range, value)

  -- Market Segment Bit 15: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_15, range, value)
end

-- Dissect: Market Segment Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_presence_byte_1, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Segment Presence Byte 0: Byte 0 of the No Market Segment Scope Group Presence Map, its
-- most significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0 = {}

-- Size: Market Segment Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.size = 1

-- Parse: Market Segment Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.parse = TvbRange.le_uint

-- Display: Market Segment Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market Segment Bit 0 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 0"
  end
  -- Is Market Segment Bit 1 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 1"
  end
  -- Is Market Segment Bit 2 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 2"
  end
  -- Is Market Segment Bit 3 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 3"
  end
  -- Is Market Segment Bit 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 4"
  end
  -- Is Market Segment Bit 5 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 5"
  end
  -- Is Market Segment Bit 6 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 6"
  end
  -- Is Market Segment Bit 7 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Market Segment Bit 7"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Segment Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.bits = function(range, value, packet, parent)

  -- Market Segment Bit 0: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_0, range, value)

  -- Market Segment Bit 1: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_1, range, value)

  -- Market Segment Bit 2: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_2, range, value)

  -- Market Segment Bit 3: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_3, range, value)

  -- Market Segment Bit 4: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_4, range, value)

  -- Market Segment Bit 5: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_5, range, value)

  -- Market Segment Bit 6: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_6, range, value)

  -- Market Segment Bit 7: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_bit_7, range, value)
end

-- Dissect: Market Segment Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segment_presence_byte_0, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- No Market Segment Scope Group Presence Map: Bitmap of the fields and nested repeating blocks
-- present in this entry

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map = {}

-- Size: No Market Segment Scope Group Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.size =
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.size

-- Display: No Market Segment Scope Group Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Market Segment Scope Group Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Segment Presence Byte 0: Struct of 8 fields
  index, market_segment_presence_byte_0 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_0.dissect(buffer, index, packet, parent)

  -- Market Segment Presence Byte 1: Struct of 8 fields
  index, market_segment_presence_byte_1 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_presence_byte_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: No Market Segment Scope Group Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segment_scope_group_presence_map, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Segments Group: One entry of the No Market Segments repeating block

hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group = {}

-- Calculate size of: Market Segments Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.size

  local market_segment_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local market_segment_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(market_segment_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.size

  end

  return index
end

-- Display: Market Segments Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Segments Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.fields = function(buffer, offset, packet, parent, market_segments_group_index)
  local index = offset

  -- Implicit Market Segments Group Index
  if market_segments_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segments_group_index, market_segments_group_index)
    tree.set_generated(iteration)
  end

  -- No Market Segment Scope Group Presence Map: Struct of 2 fields
  index, no_market_segment_scope_group_presence_map = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segment_scope_group_presence_map.dissect(buffer, index, packet, parent)

  -- Dependency element: Market Segment Presence Byte 0
  local market_segment_presence_byte_0 = buffer(index - 2, 1):le_uint()

  -- Runtime optional field: Market Segment ID
  local market_segment_id = nil

  local market_segment_id_exists = bit.rshift(bit.band(market_segment_presence_byte_0, 0x80), 7) == 1

  if market_segment_id_exists then
    index, market_segment_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segment_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Market Segments Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.dissect = function(buffer, offset, packet, parent, market_segments_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.market_segments_group, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.fields(buffer, offset, packet, parent, market_segments_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.fields(buffer, offset, packet, parent, market_segments_group_index)
  end
end

-- ***********************************************************************
-- No Market Segments Block: No Market Segments and its entries: the count leads, so the entries can
-- read it at a fixed distance

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block = {}

-- Calculate size of: No Market Segments Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.size

  -- Calculate field size from count
  local market_segments_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, market_segments_group_count do
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.size(buffer, offset + index)
  end
  return index
end

-- Display: No Market Segments Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Market Segments Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Market Segments: UInt16
  index, no_market_segments = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments.dissect(buffer, index, packet, parent)

  -- Repeating: Market Segments Group
  for market_segments_group_index = 1, no_market_segments do
    index, market_segments_group = hkex_chinaconnect_orderentry_cccgbinary_v1_4.market_segments_group.dissect(buffer, index, packet, parent, market_segments_group_index)
  end

  return index
end

-- Dissect: No Market Segments Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_market_segments_block, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Entitlement Presence Byte 1: Byte 1 of the No Entitlements Body Fields Presence Map, its most
-- significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1 = {}

-- Size: Entitlement Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.size = 1

-- Parse: Entitlement Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.parse = TvbRange.le_uint

-- Display: Entitlement Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Entitlement Bit 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 8"
  end
  -- Is Entitlement Bit 9 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 9"
  end
  -- Is Entitlement Bit 10 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 10"
  end
  -- Is Entitlement Bit 11 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 11"
  end
  -- Is Entitlement Bit 12 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 12"
  end
  -- Is Entitlement Bit 13 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 13"
  end
  -- Is Entitlement Bit 14 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 14"
  end
  -- Is Entitlement Bit 15 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 15"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Entitlement Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.bits = function(range, value, packet, parent)

  -- Entitlement Bit 8: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_8, range, value)

  -- Entitlement Bit 9: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_9, range, value)

  -- Entitlement Bit 10: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_10, range, value)

  -- Entitlement Bit 11: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_11, range, value)

  -- Entitlement Bit 12: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_12, range, value)

  -- Entitlement Bit 13: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_13, range, value)

  -- Entitlement Bit 14: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_14, range, value)

  -- Entitlement Bit 15: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_15, range, value)
end

-- Dissect: Entitlement Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_presence_byte_1, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Entitlement Presence Byte 0: Byte 0 of the No Entitlements Body Fields Presence Map, its most
-- significant bit first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0 = {}

-- Size: Entitlement Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.size = 1

-- Parse: Entitlement Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.parse = TvbRange.le_uint

-- Display: Entitlement Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Entitlement Bit 0 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 0"
  end
  -- Is Entitlement Bit 1 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 1"
  end
  -- Is Entitlement Bit 2 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 2"
  end
  -- Is Entitlement Bit 3 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 3"
  end
  -- Is Entitlement Bit 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 4"
  end
  -- Is Entitlement Bit 5 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 5"
  end
  -- Is Entitlement Bit 6 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 6"
  end
  -- Is Entitlement Bit 7 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Entitlement Bit 7"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Entitlement Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.bits = function(range, value, packet, parent)

  -- Entitlement Bit 0: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_0, range, value)

  -- Entitlement Bit 1: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_1, range, value)

  -- Entitlement Bit 2: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_2, range, value)

  -- Entitlement Bit 3: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_3, range, value)

  -- Entitlement Bit 4: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_4, range, value)

  -- Entitlement Bit 5: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_5, range, value)

  -- Entitlement Bit 6: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_6, range, value)

  -- Entitlement Bit 7: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_bit_7, range, value)
end

-- Dissect: Entitlement Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlement_presence_byte_0, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- No Entitlements Body Fields Presence Map: Bitmap of the fields and nested repeating blocks
-- present in this entry

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map = {}

-- Size: No Entitlements Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.size =
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.size

-- Display: No Entitlements Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Entitlements Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Entitlement Presence Byte 0: Struct of 8 fields
  index, entitlement_presence_byte_0 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_0.dissect(buffer, index, packet, parent)

  -- Entitlement Presence Byte 1: Struct of 8 fields
  index, entitlement_presence_byte_1 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_presence_byte_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: No Entitlements Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements_body_fields_presence_map, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Entitlements Group: One entry of the No Entitlements repeating block

hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group = {}

-- Calculate size of: Entitlements Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.size

  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(entitlement_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.size

  end

  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(entitlement_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.size

  end

  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(entitlement_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.size(buffer, offset + index)

  end

  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()
  local entitlement_presence_byte_0 = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(entitlement_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.size

  end

  return index
end

-- Display: Entitlements Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Entitlements Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.fields = function(buffer, offset, packet, parent, entitlements_group_index)
  local index = offset

  -- Implicit Entitlements Group Index
  if entitlements_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlements_group_index, entitlements_group_index)
    tree.set_generated(iteration)
  end

  -- No Entitlements Body Fields Presence Map: Struct of 2 fields
  index, no_entitlements_body_fields_presence_map = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_body_fields_presence_map.dissect(buffer, index, packet, parent)

  -- Dependency element: Entitlement Presence Byte 0
  local entitlement_presence_byte_0 = buffer(index - 2, 1):le_uint()

  -- Runtime optional field: Entitlement Type
  local entitlement_type = nil

  local entitlement_type_exists = bit.rshift(bit.band(entitlement_presence_byte_0, 0x80), 7) == 1

  if entitlement_type_exists then
    index, entitlement_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Entitlement Presence Byte 0
  local entitlement_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Entitlement Indicator
  local entitlement_indicator = nil

  local entitlement_indicator_exists = bit.rshift(bit.band(entitlement_presence_byte_0, 0x40), 6) == 1

  if entitlement_indicator_exists then
    index, entitlement_indicator = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_indicator.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Entitlement Presence Byte 0
  local entitlement_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: No Market Segments Block
  local no_market_segments_block = nil

  local no_market_segments_block_exists = bit.rshift(bit.band(entitlement_presence_byte_0, 0x20), 5) == 1

  if no_market_segments_block_exists then
    index, no_market_segments_block = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_market_segments_block.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Entitlement Presence Byte 0
  local entitlement_presence_byte_0 = buffer(offset, 1):le_uint()

  -- Runtime optional field: Entitlement ID
  local entitlement_id = nil

  local entitlement_id_exists = bit.rshift(bit.band(entitlement_presence_byte_0, 0x10), 4) == 1

  if entitlement_id_exists then
    index, entitlement_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Entitlements Group
hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.dissect = function(buffer, offset, packet, parent, entitlements_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.entitlements_group, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.fields(buffer, offset, packet, parent, entitlements_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.fields(buffer, offset, packet, parent, entitlements_group_index)
  end
end

-- ***********************************************************************
-- No Entitlements Block: No Entitlements and its entries: the count leads, so the entries can read
-- it at a fixed distance

hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block = {}

-- Calculate size of: No Entitlements Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.size

  -- Calculate field size from count
  local entitlements_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, entitlements_group_count do
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.size(buffer, offset + index)
  end
  return index
end

-- Display: No Entitlements Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: No Entitlements Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Entitlements: UInt16
  index, no_entitlements = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements.dissect(buffer, index, packet, parent)

  -- Repeating: Entitlements Group
  for entitlements_group_index = 1, no_entitlements do
    index, entitlements_group = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlements_group.dissect(buffer, index, packet, parent, entitlements_group_index)
  end

  return index
end

-- Dissect: No Entitlements Block
hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.no_entitlements_block, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Party Entitlement Report Message: Party Entitlement Report (28)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message = {}

-- Calculate size of: Party Entitlement Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.size(buffer, offset + index)

  end

  return index
end

-- Display: Party Entitlement Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Party Entitlement Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Entitlement Report ID
  local entitlement_report_id = nil

  local entitlement_report_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if entitlement_report_id_exists then
    index, entitlement_report_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_report_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Entitlement Request ID
  local entitlement_request_id = nil

  local entitlement_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if entitlement_request_id_exists then
    index, entitlement_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Request Result
  local request_result = nil

  local request_result_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if request_result_exists then
    index, request_result = hkex_chinaconnect_orderentry_cccgbinary_v1_4.request_result.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Total No Party List
  local total_no_party_list = nil

  local total_no_party_list_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if total_no_party_list_exists then
    index, total_no_party_list = hkex_chinaconnect_orderentry_cccgbinary_v1_4.total_no_party_list.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Last Fragment
  local last_fragment = nil

  local last_fragment_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if last_fragment_exists then
    index, last_fragment = hkex_chinaconnect_orderentry_cccgbinary_v1_4.last_fragment.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Broker ID
  local broker_id = nil

  local broker_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if broker_id_exists then
    index, broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: No Entitlements Block
  local no_entitlements_block = nil

  local no_entitlements_block_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1

  if no_entitlements_block_exists then
    index, no_entitlements_block = hkex_chinaconnect_orderentry_cccgbinary_v1_4.no_entitlements_block.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Party Entitlement Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.party_entitlement_report_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Party Entitlement Request Message: Party Entitlement Request (27)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message = {}

-- Calculate size of: Party Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.size

  end

  return index
end

-- Display: Party Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Party Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Entitlement Request ID
  local entitlement_request_id = nil

  local entitlement_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if entitlement_request_id_exists then
    index, entitlement_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.entitlement_request_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Party Entitlement Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.party_entitlement_request_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reason: Textual description of the transaction that is being communicated

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason = {}

-- Calculate size of: Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.size

  -- Parse runtime size of: Reason Data
  index = index + buffer(offset + index - 2, 2):le_uint()

  return index
end

-- Display: Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Length: UInt16
  index, reason_length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Reason Data
  index, reason_data = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason_data.dissect(buffer, index, packet, parent, reason_length)

  return index
end

-- Dissect: Reason
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reason, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Business Message Reject Message: Business Message Reject (9)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message = {}

-- Calculate size of: Business Message Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.size(buffer, offset + index)

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.size

  end

  return index
end

-- Display: Business Message Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Message Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Business Reject Code
  local business_reject_code = nil

  local business_reject_code_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if business_reject_code_exists then
    index, business_reject_code = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_code.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reason
  local reason = nil

  local reason_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if reason_exists then
    index, reason = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Message Type
  local reference_message_type = nil

  local reference_message_type_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if reference_message_type_exists then
    index, reference_message_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Field Name
  local reference_field_name = nil

  local reference_field_name_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if reference_field_name_exists then
    index, reference_field_name = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Sequence Number
  local reference_sequence_number = nil

  local reference_sequence_number_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if reference_sequence_number_exists then
    index, reference_sequence_number = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Business Reject Reference ID
  local business_reject_reference_id = nil

  local business_reject_reference_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if business_reject_reference_id_exists then
    index, business_reject_reference_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_reject_reference_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Business Message Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.business_message_reject_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Text: Free Text

hkex_chinaconnect_orderentry_cccgbinary_v1_4.text = {}

-- Calculate size of: Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.size

  -- Parse runtime size of: Text Data
  index = index + buffer(offset + index - 2, 2):le_uint()

  return index
end

-- Display: Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text Length: UInt16
  index, text_length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Text Data
  index, text_data = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text_data.dissect(buffer, index, packet, parent, text_length)

  return index
end

-- Dissect: Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.text, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Message: Execution Report (10)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message = {}

-- Calculate size of: Execution Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.band(body_field_presence_byte_0, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.band(body_field_presence_byte_1, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.size(buffer, offset + index)

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.size(buffer, offset + index)

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.band(body_field_presence_byte_2, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_3, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.size

  end

  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  if bit.band(body_field_presence_byte_3, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.size

  end

  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_4, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.size

  end

  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_4, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.size

  end

  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_4, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.size

  end

  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()
  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_5, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.size

  end

  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()
  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_5, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.size

  end

  return index
end

-- Display: Execution Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Client Order ID
  local client_order_id = nil

  local client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if client_order_id_exists then
    index, client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Submitting Broker ID
  local submitting_broker_id = nil

  local submitting_broker_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if submitting_broker_id_exists then
    index, submitting_broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID
  local security_id = nil

  local security_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if security_id_exists then
    index, security_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID Source
  local security_id_source = nil

  local security_id_source_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if security_id_source_exists then
    index, security_id_source = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security Exchange
  local security_exchange = nil

  local security_exchange_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if security_exchange_exists then
    index, security_exchange = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Broker Location ID
  local broker_location_id = nil

  local broker_location_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if broker_location_id_exists then
    index, broker_location_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Transaction Time
  local transaction_time = nil

  local transaction_time_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1

  if transaction_time_exists then
    index, transaction_time = hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Side
  local side = nil

  local side_exists = bit.band(body_field_presence_byte_0, 0x01) == 1

  if side_exists then
    index, side = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Original Client Order ID
  local original_client_order_id = nil

  local original_client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1

  if original_client_order_id_exists then
    index, original_client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order ID
  local order_id = nil

  local order_id_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1

  if order_id_exists then
    index, order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Owning Broker ID
  local owning_broker_id = nil

  local owning_broker_id_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1

  if owning_broker_id_exists then
    index, owning_broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.owning_broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order Type
  local order_type = nil

  local order_type_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x10), 4) == 1

  if order_type_exists then
    index, order_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Price
  local price = nil

  local price_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x08), 3) == 1

  if price_exists then
    index, price = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order Quantity
  local order_quantity = nil

  local order_quantity_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x04), 2) == 1

  if order_quantity_exists then
    index, order_quantity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: TIF
  local tif = nil

  local tif_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x02), 1) == 1

  if tif_exists then
    index, tif = hkex_chinaconnect_orderentry_cccgbinary_v1_4.tif.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Position Effect
  local position_effect = nil

  local position_effect_exists = bit.band(body_field_presence_byte_1, 0x01) == 1

  if position_effect_exists then
    index, position_effect = hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Max Price Levels
  local max_price_levels = nil

  local max_price_levels_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x40), 6) == 1

  if max_price_levels_exists then
    index, max_price_levels = hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Order Capacity
  local order_capacity = nil

  local order_capacity_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x20), 5) == 1

  if order_capacity_exists then
    index, order_capacity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Text
  local text = nil

  local text_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x10), 4) == 1

  if text_exists then
    index, text = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Reason
  local reason = nil

  local reason_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x08), 3) == 1

  if reason_exists then
    index, reason = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Execution ID
  local execution_id = nil

  local execution_id_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x04), 2) == 1

  if execution_id_exists then
    index, execution_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Order Status
  local order_status = nil

  local order_status_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x02), 1) == 1

  if order_status_exists then
    index, order_status = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_status.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Exec Type
  local exec_type = nil

  local exec_type_exists = bit.band(body_field_presence_byte_2, 0x01) == 1

  if exec_type_exists then
    index, exec_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Cumulative Quantity
  local cumulative_quantity = nil

  local cumulative_quantity_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x80), 7) == 1

  if cumulative_quantity_exists then
    index, cumulative_quantity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cumulative_quantity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Leaves Quantity
  local leaves_quantity = nil

  local leaves_quantity_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x40), 6) == 1

  if leaves_quantity_exists then
    index, leaves_quantity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.leaves_quantity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Order Reject Code
  local order_reject_code = nil

  local order_reject_code_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x20), 5) == 1

  if order_reject_code_exists then
    index, order_reject_code = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_reject_code.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Lot Type
  local lot_type = nil

  local lot_type_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x10), 4) == 1

  if lot_type_exists then
    index, lot_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lot_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Exec Restatement Reason
  local exec_restatement_reason = nil

  local exec_restatement_reason_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x08), 3) == 1

  if exec_restatement_reason_exists then
    index, exec_restatement_reason = hkex_chinaconnect_orderentry_cccgbinary_v1_4.exec_restatement_reason.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Cancel Reject Code
  local cancel_reject_code = nil

  local cancel_reject_code_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x04), 2) == 1

  if cancel_reject_code_exists then
    index, cancel_reject_code = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_reject_code.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Match Type
  local match_type = nil

  local match_type_exists = bit.rshift(bit.band(body_field_presence_byte_3, 0x02), 1) == 1

  if match_type_exists then
    index, match_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.match_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 3
  local body_field_presence_byte_3 = buffer(offset - 29, 1):le_uint()

  -- Runtime optional field: Counterparty Broker ID
  local counterparty_broker_id = nil

  local counterparty_broker_id_exists = bit.band(body_field_presence_byte_3, 0x01) == 1

  if counterparty_broker_id_exists then
    index, counterparty_broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.counterparty_broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 4
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  -- Runtime optional field: Execution Quantity
  local execution_quantity = nil

  local execution_quantity_exists = bit.rshift(bit.band(body_field_presence_byte_4, 0x80), 7) == 1

  if execution_quantity_exists then
    index, execution_quantity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_quantity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 4
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  -- Runtime optional field: Execution Price
  local execution_price = nil

  local execution_price_exists = bit.rshift(bit.band(body_field_presence_byte_4, 0x40), 6) == 1

  if execution_price_exists then
    index, execution_price = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_price.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 4
  local body_field_presence_byte_4 = buffer(offset - 28, 1):le_uint()

  -- Runtime optional field: Trade Match ID
  local trade_match_id = nil

  local trade_match_id_exists = bit.rshift(bit.band(body_field_presence_byte_4, 0x02), 1) == 1

  if trade_match_id_exists then
    index, trade_match_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_match_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 5
  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()

  -- Runtime optional field: SPSA Investor ID
  local spsa_investor_id = nil

  local spsa_investor_id_exists = bit.rshift(bit.band(body_field_presence_byte_5, 0x80), 7) == 1

  if spsa_investor_id_exists then
    index, spsa_investor_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 5
  local body_field_presence_byte_5 = buffer(offset - 27, 1):le_uint()

  -- Runtime optional field: Trade Date
  local trade_date = nil

  local trade_date_exists = bit.rshift(bit.band(body_field_presence_byte_5, 0x40), 6) == 1

  if trade_date_exists then
    index, trade_date = hkex_chinaconnect_orderentry_cccgbinary_v1_4.trade_date.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Execution Report Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.execution_report_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order Message: Cancel Order (13)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message = {}

-- Calculate size of: Cancel Order Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.band(body_field_presence_byte_0, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.size(buffer, offset + index)

  end

  return index
end

-- Display: Cancel Order Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Client Order ID
  local client_order_id = nil

  local client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if client_order_id_exists then
    index, client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Submitting Broker ID
  local submitting_broker_id = nil

  local submitting_broker_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if submitting_broker_id_exists then
    index, submitting_broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID
  local security_id = nil

  local security_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if security_id_exists then
    index, security_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID Source
  local security_id_source = nil

  local security_id_source_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if security_id_source_exists then
    index, security_id_source = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security Exchange
  local security_exchange = nil

  local security_exchange_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if security_exchange_exists then
    index, security_exchange = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Broker Location ID
  local broker_location_id = nil

  local broker_location_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if broker_location_id_exists then
    index, broker_location_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Transaction Time
  local transaction_time = nil

  local transaction_time_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1

  if transaction_time_exists then
    index, transaction_time = hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Side
  local side = nil

  local side_exists = bit.band(body_field_presence_byte_0, 0x01) == 1

  if side_exists then
    index, side = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Original Client Order ID
  local original_client_order_id = nil

  local original_client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1

  if original_client_order_id_exists then
    index, original_client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.original_client_order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order ID
  local order_id = nil

  local order_id_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1

  if order_id_exists then
    index, order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Text
  local text = nil

  local text_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1

  if text_exists then
    index, text = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Cancel Order Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.cancel_order_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Single Message: New Order - Single (11)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message = {}

-- Calculate size of: New Order Single Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.band(body_field_presence_byte_0, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_1, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.size

  end

  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  if bit.band(body_field_presence_byte_1, 0x01) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.size(buffer, offset + index)

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.size

  end

  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_2, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.size

  end

  return index
end

-- Display: New Order Single Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Client Order ID
  local client_order_id = nil

  local client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if client_order_id_exists then
    index, client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Submitting Broker ID
  local submitting_broker_id = nil

  local submitting_broker_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if submitting_broker_id_exists then
    index, submitting_broker_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.submitting_broker_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID
  local security_id = nil

  local security_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if security_id_exists then
    index, security_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security ID Source
  local security_id_source = nil

  local security_id_source_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if security_id_source_exists then
    index, security_id_source = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_id_source.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Security Exchange
  local security_exchange = nil

  local security_exchange_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if security_exchange_exists then
    index, security_exchange = hkex_chinaconnect_orderentry_cccgbinary_v1_4.security_exchange.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Broker Location ID
  local broker_location_id = nil

  local broker_location_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if broker_location_id_exists then
    index, broker_location_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.broker_location_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Transaction Time
  local transaction_time = nil

  local transaction_time_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1

  if transaction_time_exists then
    index, transaction_time = hkex_chinaconnect_orderentry_cccgbinary_v1_4.transaction_time.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Side
  local side = nil

  local side_exists = bit.band(body_field_presence_byte_0, 0x01) == 1

  if side_exists then
    index, side = hkex_chinaconnect_orderentry_cccgbinary_v1_4.side.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order Type
  local order_type = nil

  local order_type_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x80), 7) == 1

  if order_type_exists then
    index, order_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Price
  local price = nil

  local price_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x40), 6) == 1

  if price_exists then
    index, price = hkex_chinaconnect_orderentry_cccgbinary_v1_4.price.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order Quantity
  local order_quantity = nil

  local order_quantity_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x20), 5) == 1

  if order_quantity_exists then
    index, order_quantity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_quantity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Time In Force TIF
  local time_in_force_tif = nil

  local time_in_force_tif_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x10), 4) == 1

  if time_in_force_tif_exists then
    index, time_in_force_tif = hkex_chinaconnect_orderentry_cccgbinary_v1_4.time_in_force_tif.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Position Effect
  local position_effect = nil

  local position_effect_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x08), 3) == 1

  if position_effect_exists then
    index, position_effect = hkex_chinaconnect_orderentry_cccgbinary_v1_4.position_effect.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Max Price Levels
  local max_price_levels = nil

  local max_price_levels_exists = bit.rshift(bit.band(body_field_presence_byte_1, 0x02), 1) == 1

  if max_price_levels_exists then
    index, max_price_levels = hkex_chinaconnect_orderentry_cccgbinary_v1_4.max_price_levels.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 1
  local body_field_presence_byte_1 = buffer(offset - 31, 1):le_uint()

  -- Runtime optional field: Order Capacity
  local order_capacity = nil

  local order_capacity_exists = bit.band(body_field_presence_byte_1, 0x01) == 1

  if order_capacity_exists then
    index, order_capacity = hkex_chinaconnect_orderentry_cccgbinary_v1_4.order_capacity.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Text
  local text = nil

  local text_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x80), 7) == 1

  if text_exists then
    index, text = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: Disclosure Instructions
  local disclosure_instructions = nil

  local disclosure_instructions_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x20), 5) == 1

  if disclosure_instructions_exists then
    index, disclosure_instructions = hkex_chinaconnect_orderentry_cccgbinary_v1_4.disclosure_instructions.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: SPSA Investor ID
  local spsa_investor_id = nil

  local spsa_investor_id_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x08), 3) == 1

  if spsa_investor_id_exists then
    index, spsa_investor_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.spsa_investor_id.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 2
  local body_field_presence_byte_2 = buffer(offset - 30, 1):le_uint()

  -- Runtime optional field: BCAN
  local bcan = nil

  local bcan_exists = bit.rshift(bit.band(body_field_presence_byte_2, 0x04), 2) == 1

  if bcan_exists then
    index, bcan = hkex_chinaconnect_orderentry_cccgbinary_v1_4.bcan.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: New Order Single Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.new_order_single_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Reset Message: Sequence Reset (4)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message = {}

-- Calculate size of: Sequence Reset Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.size

  end

  return index
end

-- Display: Sequence Reset Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Gap Fill
  local gap_fill = nil

  local gap_fill_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if gap_fill_exists then
    index, gap_fill = hkex_chinaconnect_orderentry_cccgbinary_v1_4.gap_fill.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: New Sequence Number
  local new_sequence_number = nil

  local new_sequence_number_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if new_sequence_number_exists then
    index, new_sequence_number = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_sequence_number.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Sequence Reset Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.sequence_reset_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message: Reject (3)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message = {}

-- Calculate size of: Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.size(buffer, offset + index)

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.size

  end

  return index
end

-- Display: Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Message Reject Code
  local message_reject_code = nil

  local message_reject_code_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if message_reject_code_exists then
    index, message_reject_code = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_reject_code.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reason
  local reason = nil

  local reason_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if reason_exists then
    index, reason = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Message Type
  local reference_message_type = nil

  local reference_message_type_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if reference_message_type_exists then
    index, reference_message_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_message_type.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Field Name
  local reference_field_name = nil

  local reference_field_name_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if reference_field_name_exists then
    index, reference_field_name = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_field_name.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Sequence Number
  local reference_sequence_number = nil

  local reference_sequence_number_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if reference_sequence_number_exists then
    index, reference_sequence_number = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_sequence_number.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Client Order ID
  local client_order_id = nil

  local client_order_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if client_order_id_exists then
    index, client_order_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.client_order_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Reject Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.reject_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Request Message: Resend Request (2)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message = {}

-- Calculate size of: Resend Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.size

  end

  return index
end

-- Display: Resend Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Start Sequence
  local start_sequence = nil

  local start_sequence_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if start_sequence_exists then
    index, start_sequence = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_sequence.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: End Sequence
  local end_sequence = nil

  local end_sequence_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if end_sequence_exists then
    index, end_sequence = hkex_chinaconnect_orderentry_cccgbinary_v1_4.end_sequence.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Resend Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.resend_request_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Request Message: Test Request (1)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message = {}

-- Calculate size of: Test Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.size

  end

  return index
end

-- Display: Test Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Test Request ID
  local test_request_id = nil

  local test_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if test_request_id_exists then
    index, test_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Test Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.test_request_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message: Heartbeat (0)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message = {}

-- Calculate size of: Heartbeat Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.size

  end

  return index
end

-- Display: Heartbeat Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reference Test Request ID
  local reference_test_request_id = nil

  local reference_test_request_id_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if reference_test_request_id_exists then
    index, reference_test_request_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reference_test_request_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Heartbeat Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.heartbeat_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Text: Textual reason for the logout.

hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text = {}

-- Calculate size of: Logout Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.size = function(buffer, offset)
  local index = 0

  index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.size

  -- Parse runtime size of: Logout Text Data
  index = index + buffer(offset + index - 2, 2):le_uint()

  return index
end

-- Display: Logout Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Text Length: UInt16
  index, logout_text_length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Logout Text Data
  index, logout_text_data = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text_data.dissect(buffer, index, packet, parent, logout_text_length)

  return index
end

-- Dissect: Logout Text
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_text, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message: Logout (6)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message = {}

-- Calculate size of: Logout Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.size(buffer, offset + index)

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.size

  end

  return index
end

-- Display: Logout Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Logout Text
  local logout_text = nil

  local logout_text_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if logout_text_exists then
    index, logout_text = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_text.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Session Status
  local session_status = nil

  local session_status_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if session_status_exists then
    index, session_status = hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Logout Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logout_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Message: Logon (5)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message = {}

-- Calculate size of: Logon Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.size(buffer, offset + index)

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.size

  end

  return index
end

-- Display: Logon Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Password
  local password = nil

  local password_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if password_exists then
    index, password = hkex_chinaconnect_orderentry_cccgbinary_v1_4.password.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: New Password
  local new_password = nil

  local new_password_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if new_password_exists then
    index, new_password = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_password.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Next Expected Message Sequence
  local next_expected_message_sequence = nil

  local next_expected_message_sequence_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if next_expected_message_sequence_exists then
    index, next_expected_message_sequence = hkex_chinaconnect_orderentry_cccgbinary_v1_4.next_expected_message_sequence.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Session Status
  local session_status = nil

  local session_status_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if session_status_exists then
    index, session_status = hkex_chinaconnect_orderentry_cccgbinary_v1_4.session_status.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Text
  local text = nil

  local text_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if text_exists then
    index, text = hkex_chinaconnect_orderentry_cccgbinary_v1_4.text.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Test Message Indicator
  local test_message_indicator = nil

  local test_message_indicator_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if test_message_indicator_exists then
    index, test_message_indicator = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_message_indicator.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Logon Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.logon_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Lookup Response Message: Lookup Response (8)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message = {}

-- Calculate size of: Lookup Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.size(buffer, offset + index)

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.size

  end

  return index
end

-- Display: Lookup Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lookup Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Status
  local status = nil

  local status_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if status_exists then
    index, status = hkex_chinaconnect_orderentry_cccgbinary_v1_4.status.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Lookup Reject Code
  local lookup_reject_code = nil

  local lookup_reject_code_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if lookup_reject_code_exists then
    index, lookup_reject_code = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_reject_code.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Reason
  local reason = nil

  local reason_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x20), 5) == 1

  if reason_exists then
    index, reason = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reason.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Primary IP
  local primary_ip = nil

  local primary_ip_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x10), 4) == 1

  if primary_ip_exists then
    index, primary_ip = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_ip.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Primary Port
  local primary_port = nil

  local primary_port_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x08), 3) == 1

  if primary_port_exists then
    index, primary_port = hkex_chinaconnect_orderentry_cccgbinary_v1_4.primary_port.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Secondary IP
  local secondary_ip = nil

  local secondary_ip_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x04), 2) == 1

  if secondary_ip_exists then
    index, secondary_ip = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_ip.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Secondary Port
  local secondary_port = nil

  local secondary_port_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x02), 1) == 1

  if secondary_port_exists then
    index, secondary_port = hkex_chinaconnect_orderentry_cccgbinary_v1_4.secondary_port.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Lookup Response Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_response_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Lookup Request Message: Lookup Request (7)

hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message = {}

-- Calculate size of: Lookup Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.size = function(buffer, offset)
  local index = 0

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.size

  end

  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  if bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1 then
    index = index + hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.size

  end

  return index
end

-- Display: Lookup Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lookup Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Type Of Service
  local type_of_service = nil

  local type_of_service_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x80), 7) == 1

  if type_of_service_exists then
    index, type_of_service = hkex_chinaconnect_orderentry_cccgbinary_v1_4.type_of_service.dissect(buffer, index, packet, parent)
  end

  -- Dependency element: Body Field Presence Byte 0
  local body_field_presence_byte_0 = buffer(offset - 32, 1):le_uint()

  -- Runtime optional field: Protocol Type
  local protocol_type = nil

  local protocol_type_exists = bit.rshift(bit.band(body_field_presence_byte_0, 0x40), 6) == 1

  if protocol_type_exists then
    index, protocol_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.protocol_type.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Lookup Request Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.lookup_request_message, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Body of the message, the one the Message Type names

hkex_chinaconnect_orderentry_cccgbinary_v1_4.payload = {}

-- Dispatch: Payload
hkex_chinaconnect_orderentry_cccgbinary_v1_4.payload.dispatch = {
  [7] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_request_message.dissect,
  [8] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.lookup_response_message.dissect,
  [5] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logon_message.dissect,
  [6] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.logout_message.dissect,
  [0] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.heartbeat_message.dissect,
  [1] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.test_request_message.dissect,
  [2] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.resend_request_message.dissect,
  [3] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.reject_message.dissect,
  [4] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_reset_message.dissect,
  [11] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.new_order_single_message.dissect,
  [13] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.cancel_order_message.dissect,
  [10] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.execution_report_message.dissect,
  [9] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.business_message_reject_message.dissect,
  [27] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_request_message.dissect,
  [28] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.party_entitlement_report_message.dissect,
  [25] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_request_message.dissect,
  [26] = hkex_chinaconnect_orderentry_cccgbinary_v1_4.throttle_entitlement_response_message.dissect,
}

-- Dissect: Payload
hkex_chinaconnect_orderentry_cccgbinary_v1_4.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = hkex_chinaconnect_orderentry_cccgbinary_v1_4.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Body Field Presence Byte 5: Byte 5 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5 = {}

-- Size: Body Field Presence Byte 5
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.size = 1

-- Parse: Body Field Presence Byte 5
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 5
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 40 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 40"
  end
  -- Is Body Field Bit 41 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 41"
  end
  -- Is Body Field Bit 42 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 42"
  end
  -- Is Body Field Bit 43 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 43"
  end
  -- Is Body Field Bit 44 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 44"
  end
  -- Is Body Field Bit 45 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 45"
  end
  -- Is Body Field Bit 46 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 46"
  end
  -- Is Body Field Bit 47 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 47"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 5
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.bits = function(range, value, packet, parent)

  -- Body Field Bit 40: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_40, range, value)

  -- Body Field Bit 41: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_41, range, value)

  -- Body Field Bit 42: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_42, range, value)

  -- Body Field Bit 43: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_43, range, value)

  -- Body Field Bit 44: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_44, range, value)

  -- Body Field Bit 45: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_45, range, value)

  -- Body Field Bit 46: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_46, range, value)

  -- Body Field Bit 47: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_47, range, value)
end

-- Dissect: Body Field Presence Byte 5
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_5, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Field Presence Byte 4: Byte 4 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4 = {}

-- Size: Body Field Presence Byte 4
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.size = 1

-- Parse: Body Field Presence Byte 4
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 4
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 32 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 32"
  end
  -- Is Body Field Bit 33 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 33"
  end
  -- Is Body Field Bit 34 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 34"
  end
  -- Is Body Field Bit 35 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 35"
  end
  -- Is Body Field Bit 36 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 36"
  end
  -- Is Body Field Bit 37 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 37"
  end
  -- Is Body Field Bit 38 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 38"
  end
  -- Is Body Field Bit 39 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 39"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 4
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.bits = function(range, value, packet, parent)

  -- Body Field Bit 32: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_32, range, value)

  -- Body Field Bit 33: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_33, range, value)

  -- Body Field Bit 34: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_34, range, value)

  -- Body Field Bit 35: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_35, range, value)

  -- Body Field Bit 36: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_36, range, value)

  -- Body Field Bit 37: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_37, range, value)

  -- Body Field Bit 38: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_38, range, value)

  -- Body Field Bit 39: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_39, range, value)
end

-- Dissect: Body Field Presence Byte 4
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_4, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Field Presence Byte 3: Byte 3 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3 = {}

-- Size: Body Field Presence Byte 3
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.size = 1

-- Parse: Body Field Presence Byte 3
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 3
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 24 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 24"
  end
  -- Is Body Field Bit 25 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 25"
  end
  -- Is Body Field Bit 26 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 26"
  end
  -- Is Body Field Bit 27 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 27"
  end
  -- Is Body Field Bit 28 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 28"
  end
  -- Is Body Field Bit 29 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 29"
  end
  -- Is Body Field Bit 30 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 30"
  end
  -- Is Body Field Bit 31 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 31"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 3
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.bits = function(range, value, packet, parent)

  -- Body Field Bit 24: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_24, range, value)

  -- Body Field Bit 25: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_25, range, value)

  -- Body Field Bit 26: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_26, range, value)

  -- Body Field Bit 27: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_27, range, value)

  -- Body Field Bit 28: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_28, range, value)

  -- Body Field Bit 29: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_29, range, value)

  -- Body Field Bit 30: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_30, range, value)

  -- Body Field Bit 31: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_31, range, value)
end

-- Dissect: Body Field Presence Byte 3
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_3, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Field Presence Byte 2: Byte 2 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2 = {}

-- Size: Body Field Presence Byte 2
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.size = 1

-- Parse: Body Field Presence Byte 2
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 2
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 16 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 16"
  end
  -- Is Body Field Bit 17 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 17"
  end
  -- Is Body Field Bit 18 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 18"
  end
  -- Is Body Field Bit 19 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 19"
  end
  -- Is Body Field Bit 20 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 20"
  end
  -- Is Body Field Bit 21 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 21"
  end
  -- Is Body Field Bit 22 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 22"
  end
  -- Is Body Field Bit 23 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 23"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 2
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.bits = function(range, value, packet, parent)

  -- Body Field Bit 16: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_16, range, value)

  -- Body Field Bit 17: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_17, range, value)

  -- Body Field Bit 18: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_18, range, value)

  -- Body Field Bit 19: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_19, range, value)

  -- Body Field Bit 20: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_20, range, value)

  -- Body Field Bit 21: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_21, range, value)

  -- Body Field Bit 22: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_22, range, value)

  -- Body Field Bit 23: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_23, range, value)
end

-- Dissect: Body Field Presence Byte 2
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_2, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Field Presence Byte 1: Byte 1 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1 = {}

-- Size: Body Field Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.size = 1

-- Parse: Body Field Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 8"
  end
  -- Is Body Field Bit 9 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 9"
  end
  -- Is Body Field Bit 10 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 10"
  end
  -- Is Body Field Bit 11 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 11"
  end
  -- Is Body Field Bit 12 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 12"
  end
  -- Is Body Field Bit 13 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 13"
  end
  -- Is Body Field Bit 14 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 14"
  end
  -- Is Body Field Bit 15 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 15"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.bits = function(range, value, packet, parent)

  -- Body Field Bit 8: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_8, range, value)

  -- Body Field Bit 9: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_9, range, value)

  -- Body Field Bit 10: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_10, range, value)

  -- Body Field Bit 11: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_11, range, value)

  -- Body Field Bit 12: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_12, range, value)

  -- Body Field Bit 13: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_13, range, value)

  -- Body Field Bit 14: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_14, range, value)

  -- Body Field Bit 15: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_15, range, value)
end

-- Dissect: Body Field Presence Byte 1
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_1, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Field Presence Byte 0: Byte 0 of the Body Fields Presence Map, its most significant bit
-- first

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0 = {}

-- Size: Body Field Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.size = 1

-- Parse: Body Field Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.parse = TvbRange.le_uint

-- Display: Body Field Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Body Field Bit 0 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 0"
  end
  -- Is Body Field Bit 1 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 1"
  end
  -- Is Body Field Bit 2 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 2"
  end
  -- Is Body Field Bit 3 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 3"
  end
  -- Is Body Field Bit 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 4"
  end
  -- Is Body Field Bit 5 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 5"
  end
  -- Is Body Field Bit 6 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 6"
  end
  -- Is Body Field Bit 7 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Body Field Bit 7"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Body Field Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.bits = function(range, value, packet, parent)

  -- Body Field Bit 0: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_0, range, value)

  -- Body Field Bit 1: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_1, range, value)

  -- Body Field Bit 2: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_2, range, value)

  -- Body Field Bit 3: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_3, range, value)

  -- Body Field Bit 4: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_4, range, value)

  -- Body Field Bit 5: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_5, range, value)

  -- Body Field Bit 6: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_6, range, value)

  -- Body Field Bit 7: 1 Bit
  tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_bit_7, range, value)
end

-- Dissect: Body Field Presence Byte 0
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.dissect = function(buffer, offset, packet, parent)
  local size = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.size
  local range = buffer(offset, size)
  local value = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.parse(range)
  local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_field_presence_byte_0, range, display)

  if show.structs then
    hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Body Fields Presence Map: Bitmap of the fields and repeating blocks present in the body of the
-- message

hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map = {}

-- Size: Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.size =
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.size

-- Display: Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Field Presence Byte 0: Struct of 8 fields
  index, body_field_presence_byte_0 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_0.dissect(buffer, index, packet, parent)

  -- Body Field Presence Byte 1: Struct of 8 fields
  index, body_field_presence_byte_1 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_1.dissect(buffer, index, packet, parent)

  -- Body Field Presence Byte 2: Struct of 8 fields
  index, body_field_presence_byte_2 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_2.dissect(buffer, index, packet, parent)

  -- Body Field Presence Byte 3: Struct of 8 fields
  index, body_field_presence_byte_3 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_3.dissect(buffer, index, packet, parent)

  -- Body Field Presence Byte 4: Struct of 8 fields
  index, body_field_presence_byte_4 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_4.dissect(buffer, index, packet, parent)

  -- Body Field Presence Byte 5: Struct of 8 fields
  index, body_field_presence_byte_5 = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_field_presence_byte_5.dissect(buffer, index, packet, parent)

  -- Unassigned Presence Bits: Bitmap Fixed Length
  index, unassigned_presence_bits = hkex_chinaconnect_orderentry_cccgbinary_v1_4.unassigned_presence_bits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Body Fields Presence Map
hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.body_fields_presence_map, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Header of every message, all of whose fields are mandatory

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header = {}

-- Size: Message Header
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.size =
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.size + 
  hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.size

-- Display: Message Header
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: UInt8
  index, start_of_message = hkex_chinaconnect_orderentry_cccgbinary_v1_4.start_of_message.dissect(buffer, index, packet, parent)

  -- Length: UInt16
  index, length = hkex_chinaconnect_orderentry_cccgbinary_v1_4.length.dissect(buffer, index, packet, parent)

  -- Message Type: UInt8
  index, message_type = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = hkex_chinaconnect_orderentry_cccgbinary_v1_4.sequence_number.dissect(buffer, index, packet, parent)

  -- Possdup: UInt8
  index, possdup = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possdup.dissect(buffer, index, packet, parent)

  -- Possresend: UInt8
  index, possresend = hkex_chinaconnect_orderentry_cccgbinary_v1_4.possresend.dissect(buffer, index, packet, parent)

  -- Comp ID: Alphanumeric Fixed Length (12)
  index, comp_id = hkex_chinaconnect_orderentry_cccgbinary_v1_4.comp_id.dissect(buffer, index, packet, parent)

  -- Body Fields Presence Map: Struct of 7 fields
  index, body_fields_presence_map = hkex_chinaconnect_orderentry_cccgbinary_v1_4.body_fields_presence_map.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message_header, buffer(offset, 0))
    local index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: One binary message: header, body and trailer

hkex_chinaconnect_orderentry_cccgbinary_v1_4.message = {}

-- Display: Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 8 fields
  index, message_header = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 51, 1):uint()

  -- Payload: Runtime Type with 17 branches
  index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.payload.dissect(buffer, index, packet, parent, message_type)

  -- Checksum: UInt32
  index, checksum = hkex_chinaconnect_orderentry_cccgbinary_v1_4.checksum.dissect(buffer, index, packet, parent, offset)

  return index
end

-- Dissect: Message
hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 1, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: HKEX CCCG Binary Trading Protocol messages carried by a Tcp segment

hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet = {}

-- Verify required size of Tcp packet
hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.requiredsize = function(buffer)
  return buffer:len() >= hkex_chinaconnect_orderentry_cccgbinary_v1_4.message_header.size
end

-- Dissect Packet
hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 48 then
      parent:add_proto_expert_info(omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.experts.length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = hkex_chinaconnect_orderentry_cccgbinary_v1_4.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.init()
end

-- Dissector for Hkex ChinaConnect OrderEntry CccgBinary 1.4
function omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4, buffer(), omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.description, "("..buffer:len().." Bytes)")
  return hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local message_type = buffer(3, 1):uint()

  -- Lookup Request Message
  if message_type == 7 then
    return true
  end

  -- Lookup Response Message
  if message_type == 8 then
    return true
  end

  -- Logon Message
  if message_type == 5 then
    return true
  end

  -- Logout Message
  if message_type == 6 then
    return true
  end

  -- Heartbeat Message
  if message_type == 0 then
    return true
  end

  -- Test Request Message
  if message_type == 1 then
    return true
  end

  -- Resend Request Message
  if message_type == 2 then
    return true
  end

  -- Reject Message
  if message_type == 3 then
    return true
  end

  -- Sequence Reset Message
  if message_type == 4 then
    return true
  end

  -- New Order Single Message
  if message_type == 11 then
    return true
  end

  -- Cancel Order Message
  if message_type == 13 then
    return true
  end

  -- Execution Report Message
  if message_type == 10 then
    return true
  end

  -- Business Message Reject Message
  if message_type == 9 then
    return true
  end

  -- Party Entitlement Request Message
  if message_type == 27 then
    return true
  end

  -- Party Entitlement Report Message
  if message_type == 28 then
    return true
  end

  -- Throttle Entitlement Request Message
  if message_type == 25 then
    return true
  end

  -- Throttle Entitlement Response Message
  if message_type == 26 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Hkex ChinaConnect OrderEntry CccgBinary 1.4 (Tcp)
local function omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not hkex_chinaconnect_orderentry_cccgbinary_v1_4.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4
  omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Hkex ChinaConnect OrderEntry CccgBinary 1.4
omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4:register_heuristic("tcp", omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4_tcp_heuristic)

-- Register Hkex ChinaConnect OrderEntry CccgBinary 1.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_hkex_chinaconnect_orderentry_cccgbinary_v1_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Hong Kong Exchanges and Clearing
--   Version: 1.4
--   Date: Friday, June 2, 2023
--   Specification: HKEX_CCCG_Binary_Trading_Interface_Specifications_v1_4.pdf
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
