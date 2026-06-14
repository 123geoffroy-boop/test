<html xsl:version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
      encoding="iso-8859-1"
      lang="fr">
  <xsl:variable name="subheading" select="/help/option/subheading"/>
  <xsl:variable name="intro" select="/help/option/@intro"/>
  <xsl:variable name="perRow" select="10"/>
	<head>
    <link href="webpub.css" rel="stylesheet" type="text/css"/>
	  <title><xsl:value-of select="$subheading"/></title>
	</head>

	<body>
    <xsl:attribute name="class">
      <xsl:choose>
        <xsl:when test="$intro = 1">intro</xsl:when>
				<xsl:otherwise>finder</xsl:otherwise>
			</xsl:choose>
    </xsl:attribute>
		<a name="top"/>
        <!-- Commentez la zone  balisées "<ZONE CAT>" pour retirer le tableau liste des catégories d'événements dans la page d'accueil -->
         
    <xsl:for-each select="/help/para">

      <xsl:if test="a">
        <a target="_parent">
          <xsl:attribute name="href">
            <xsl:value-of select="a/@href"/>
          </xsl:attribute><xsl:copy-of select="a/*|a/text()"/></a>
      </xsl:if>
      <xsl:if test="not(a)">
        <xsl:for-each select="*">
          <xsl:if test="a">
            <a target="_parent">
              <xsl:attribute name="href">
                <xsl:value-of select="a/@href"/>
              </xsl:attribute><xsl:copy-of select="a/*|a/text()"/></a>
          </xsl:if>
          <xsl:if test="not(a)">
      <xsl:copy-of select="."/>
          </xsl:if>
        </xsl:for-each>
      </xsl:if>

<!-- <ZONE CAT>
      <xsl:if test="@colourtable = 1">
    	  <table border="3">
          <xsl:attribute name="class">
            <xsl:choose>
              <xsl:when test="$intro = 1">intro</xsl:when>
      				<xsl:otherwise>finder</xsl:otherwise>
      			</xsl:choose>
          </xsl:attribute>
    	    <tbody>
            <xsl:for-each select="document('help.xml')/help/colourtype[(@pos mod $perRow) = 0]">
              <xsl:variable name="row" select="."/>
      	      <tr>
                <xsl:for-each select="document('help.xml')/help/colourtype[(@pos - $row/@pos) &gt; -1 and (@pos - $row/@pos) &lt; $perRow]">
        	        <td>
                    <xsl:attribute name="bgcolor">
                       <xsl:value-of select="@colour"/>
                    </xsl:attribute>
                    <xsl:value-of select="name"/>
                  </td>
                </xsl:for-each>
              </tr>
            </xsl:for-each>
          </tbody>
    	  </table>
      </xsl:if>
    <ZONE CAT> -->
    </xsl:for-each>

    <hr/>
    <xsl:copy-of select="/help/option/footer"/>
	</body>
</html>
