<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:atom="http://www.w3.org/2005/Atom"
    xmlns:exsl="http://exslt.org/common"
    extension-element-prefixes="exsl"
    exclude-result-prefixes="atom">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template name="layout">
      <xsl:param name="content"/>
      <xsl:text disable-output-escaping="yes">&lt;!DOCTYPE html&gt;&#10;</xsl:text>

      <html lang="en">
        <head>
          <meta charset="utf-8"/>
          <meta name="viewport" content="width=device-width, initial-scale=1"/>
          <link rel="alternate" type="application/atom+xml" title="Feed" href="/feed.xml"/>
          <link rel="stylesheet" type="text/css" href="/style.css"/>
          <title><xsl:value-of select="@title"/></title>
        </head>
        <body>
          <header><a href="/"><xsl:value-of select="/site/@title"/></a></header>
          <xsl:copy-of select="$content"/>
          <footer>
            <xsl:for-each select="/site/pages/page">
              <a href="{@path}/"><xsl:value-of select="@title"/></a> - 
            </xsl:for-each>
            <a href="/feed.xml">RSS</a>
          </footer>
        </body>
      </html>

    </xsl:template>

    <xsl:template match="/site">

        <!-- INDEX -->
        <exsl:document href="index.html" method="html" encoding="UTF-8" indent="yes">
          <xsl:call-template name="layout"><xsl:with-param name="content">

              <xsl:for-each select="posts/post">
                <p>
                  <time><xsl:value-of select="@date"/></time><br/> 
                  <a href="{@path}/"><xsl:value-of select="@title"/></a>
                </p>
              </xsl:for-each>

          </xsl:with-param></xsl:call-template>
        </exsl:document>

        <!-- POSTS -->
        <xsl:for-each select="posts/post">
            <xsl:variable name="filename" select="concat(substring(@path, 2), '/index.html')"/>
            <exsl:document href="{$filename}" method="html" encoding="UTF-8" indent="yes">
              <xsl:call-template name="layout"><xsl:with-param name="content">

                  <h1><xsl:value-of select="@title"/></h1>
                  <time><xsl:value-of select="@date"/></time>
                  <xsl:value-of select="." disable-output-escaping="yes"/>

              </xsl:with-param></xsl:call-template>
            </exsl:document>
        </xsl:for-each>

        <!-- PAGES -->
        <xsl:for-each select="pages/page">
            <xsl:variable name="filename" select="concat(substring(@path, 2), '/index.html')"/>
            <exsl:document href="{$filename}" method="html" encoding="UTF-8" indent="yes">
              <xsl:call-template name="layout"><xsl:with-param name="content">

                  <h1><xsl:value-of select="@title"/></h1>
                  <xsl:value-of select="." disable-output-escaping="yes"/>

              </xsl:with-param></xsl:call-template>
            </exsl:document>
        </xsl:for-each>

        <exsl:document href="feed.xml" method="xml" encoding="UTF-8" indent="yes">

          <feed xmlns="http://www.w3.org/2005/Atom">
            <title><xsl:value-of select="@title"/></title>
            <link href="{@url}"/>
            <link rel="self" href="{@url}/feed.xml"/>
            <id><xsl:value-of select="@url"/>/</id>
            <updated><xsl:value-of select="posts/post[1]/@date"/></updated>
            <xsl:for-each select="posts/post">
              <entry>
                <title><xsl:value-of select="@title"/></title>
                <link href="{//site/@url}{@path}/"/>
                <id>urn:uuid:<xsl:value-of select="substring(@path, 2)"/></id>
                <updated><xsl:value-of select="@date"/>T00:00:00Z</updated>
                <content type="html">
                  <xsl:text disable-output-escaping="yes">&lt;![CDATA[</xsl:text>
                  <xsl:value-of select="." disable-output-escaping="yes"/>
                  <xsl:text disable-output-escaping="yes">]]&gt;</xsl:text>
                </content>
              </entry>
            </xsl:for-each>
          </feed>

        </exsl:document>

        <exsl:document href="style.css" method="text" encoding="UTF-8" indent="yes">
body {
  margin: 0 auto;
  padding: 0 20px;
  max-width: 800px;
  font-family: serif;
  font-size: 1.1rem;
  line-height: 1.3;
  color: #444;
}
header, footer {
  width: 66%;
  margin: 20px 0;
  padding: 5px 0;
  color: #AAA;
}
header a, footer a {
  color: #AAA;
  text-decoration: none;
}
header {
  text-transform: uppercase;
  border-bottom: 2px solid #DDD;
}
footer {
  margin-left: 33%;
  text-align: right;
  border-top: 2px solid #DDD;
}
h1 { margin: 0; font-size: 1.3em; }
h2 { font-size: 1.25em; }
h3 { font-size: 1.2em; }
ul, ol { padding-inline-start: 20px; }
li { margin: 0.5rem 0; }
time { color: #AAA; }
pre code {
  display: block;
  padding: 10px 20px;
  color: #CCC;
  background: #111;
  overflow: auto;
}
img {
  max-width: 100%;
}
#email label { cursor: pointer; }
#email i { display: none; }
#email input[type=checkbox] { display: none; }
#email :checked ~ a { display: none; }
#email :checked ~ i:nth-child(odd) { display: inline; }
        </exsl:document>

    </xsl:template>
</xsl:stylesheet>
