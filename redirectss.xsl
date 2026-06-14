<html xsl:version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      encoding="iso-8859-1"
      lang="fr">
  <xsl:variable name="subheading" select="/redirect/option/subheading"/>
  <xsl:variable name="pdf" select="/redirect/option/@pdf"/>
  <xsl:variable name="xml" select="/redirect/option/@xml"/>
	<head>
           <link href="webpub.css" rel="stylesheet" type="text/css"/>
	  <title><xsl:value-of select="$subheading"/></title>
    <script language="JavaScript" type="text/JavaScript">
      &lt;!--
      var a=[
      <xsl:for-each select="/redirect/res">
        ['<xsl:value-of select="@type"/>','<xsl:value-of select="unique"/>','<xsl:value-of select="@id"/>'],
        &#10;
      </xsl:for-each>
      ['0','0','0']];

      var dest='';
      function replaceURL()
        {
        if(dest != '') {window.location.replace(dest);}
        }
      function msg(err, text)
        {
        if(document.getElementById)
          {
          if(!err) document.getElementById("header").innerHTML = 'CELCAT Web Publisher';
          document.getElementById("message").innerHTML = text;
          }
        }
      function parseURL(url)
        {
        var args = new Array();
        var type='';
        var find='';
        var style='';

        if(url.indexOf("?") != -1)
          {
          var baseURL = url.substring(0,url.indexOf("?"));
          args = url.substring(url.indexOf("?") + 1, url.length).split("&amp;");
          for(i=0; i &lt; args.length; i++)
            {
            var par = args[i].split("=")[0].toLowerCase();
            if(par == 'unique')
              find = unescape(args[i].split("=")[1]).toLowerCase();
            else if(par == 'type')
              type = args[i].split("=")[1].toLowerCase();
            else if(par == 'style')
              style = args[i].split("=")[1].toLowerCase().substring(0,1);
            }
          if(style != '<xsl:value-of select="$xml"/>' &amp;&amp; style != '<xsl:value-of select="$pdf"/>') style = '';
          }
        if(find != '')
          {
          for(var i=0;i &lt; a.length;i++)
            if(a[i][1].toLowerCase() == find &amp;&amp; (type == '' || type == a[i][0]))
              dest = a[i][0]+a[i][2]+(style=='x'?'.xml':style=='p'?'.pdf':'.html');
          }
        if(find == '')
          {
          var transport = url.substring(0,4);
          if(transport.toLowerCase() != 'http')
            msg(1, 'Le redirecteur doit être situé sur un serveur Web accessible par le protocol &lt;b&gt;http:&lt;/b&gt;');
          else
            msg(1, 'Paramètre manquant : Unique');
          }
        else if(dest == '')
          msg(1, 'Aucune correspondance);
        else
          msg(0, 'Redirection vers &lt;a href="'+dest+'"&gt;'+dest+'&lt;/a&gt;...');
        }
      --&gt;
    </script>
    <link href="webpub.css" rel="stylesheet" type="text/css"/>
	</head>

	<body class="redirector" onLoad="replaceURL()">
    <h2 id="header">
      <img src="missingcat.gif" style="vertical-align:middle"/>
      Le redirecteur ne peut pas trouver l'emploi du temps publié.
    </h2>
    <div id="message">
      <noscript><xsl:copy-of select="/redirect/option/nojavascript"/></noscript>
    </div>
    <script language="JavaScript" type="text/JavaScript">
      &lt;!--
      parseURL(window.location.href);
      --&gt;
    </script>
    <hr/>
    <H3><xsl:copy-of select="/redirect/option/footer"/></H3>
	</body>
</html>
