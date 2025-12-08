CREATE XML SCHEMA COLLECTION [dbo].[ProductAttrSchema]
    AS N'<xsd:schema xmlns:xsd="http://www.w3.org/2001/XMLSchema">
  <xsd:element name="Product">
    <xsd:complexType>
      <xsd:complexContent>
        <xsd:restriction base="xsd:anyType">
          <xsd:sequence>
            <xsd:element name="Weight" type="xsd:string" minOccurs="0" />
            <xsd:element name="Color" type="xsd:string" minOccurs="0" />
            <xsd:element name="Length" type="xsd:string" minOccurs="0" />
            <xsd:element name="Width" type="xsd:string" minOccurs="0" />
            <xsd:element name="Height" type="xsd:string" minOccurs="0" />
          </xsd:sequence>
        </xsd:restriction>
      </xsd:complexContent>
    </xsd:complexType>
  </xsd:element>
</xsd:schema>';

