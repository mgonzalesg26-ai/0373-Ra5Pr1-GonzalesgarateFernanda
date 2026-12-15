<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head><title>Nivell 2</title></head>
        <body>
            <p>1. Primer llibre: <xsl:value-of select="/biblioteca/llibre[1]/titol"/></p>
            <p>2. Títol i autor: <xsl:value-of select="/biblioteca/llibre[1]/titol"/> - <xsl:value-of select="/biblioteca/llibre[1]/autor"/></p>
            <p>3. Codi revista: <xsl:value-of select="/biblioteca/revista/@codi"/></p>
        </body>
    </html>
</xsl:template>
</xsl:stylesheet>
