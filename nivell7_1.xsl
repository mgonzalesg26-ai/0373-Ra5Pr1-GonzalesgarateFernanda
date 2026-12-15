<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="xml" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <biblioteca>
        <xsl:for-each select="/biblioteca/llibre">
            <obra>
                <nom><xsl:value-of select="titol"/></nom>
                <escriptor><xsl:value-of select="autor"/></escriptor>
            </obra>
        </xsl:for-each>
    </biblioteca>
</xsl:template>
</xsl:stylesheet>
