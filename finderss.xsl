<html xsl:version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      encoding="iso-8859-1"
      lang="fr">
  <xsl:variable name="subheading" select="/finder/option/subheading"/>
  <xsl:variable name="showfaculties" select="/finder/option/@showfaculties = '1'"/>
	<head>
<link rel="stylesheet" type="text/css" href="webpub.css"/>
	  <title><xsl:value-of select="$subheading"/></title>
    <script language="JavaScript">
      
    &lt;!--
      function getCookie(name, defaultValue)
        {
      	var ca = document.cookie.split(';');
      	for(var j=0;j &lt; ca.length; j++)
          {
      		var c = ca[j].indexOf(name + '=');
          if(c >= 0) 
            {
            var value = ca[j].substring(c + name.length + 1, ca[j].length);
            return (value == '0') ? 0 : value;
            }
          }
	      return defaultValue;
        }
      function setCookie(name, value)
        {
        document.cookie = name + '=' + value;
        //alert('set ' + name + '=' + value + '\r\n' + document.cookie)
        }
      var t=getCookie('tvar', 'all');
      var i=getCookie('ivar', 'all');
      var d=getCookie('dvar', 'all');
      var f=getCookie('fvar', 'all');
      var storedLast;
      var dlist=(d != 'all');
      var flist=(f != 'all');
      var vcount=0;
      var hcount=0;
      var startTime = new Date();
      function vf(id, current, chosen)
        {
        var visible = (chosen=='all'||chosen==current);
        var active = (chosen==current);
        if(document.getElementById)
          {
          var el = document.getElementById(id);
          if(el)
            {
            /*el.style.color = (active) ? document.vlinkColor : document.linkColor;*/
            el.style.className = (active) ? "finder1" : "finder0";
            }
          }
        }
      function vi(id, type, initial, dept, faculty)
        {
        var visible = (t=='all'||t==type) &amp;&amp; (i=='all'||i==initial) &amp;&amp; (d=='all'||d==dept) &amp;&amp; (f=='all'||f==faculty);
        if(document.getElementById)
          {
          var el = document.getElementById(id);
          if(el) el.style.display = (visible) ? "" : "none";
          if(visible) vcount++;
          else hcount++;
          }
        }
      function visf()
        {
        vf('tall', 'all', t);
        <xsl:for-each select="/finder/resource/@type[not(.=preceding::resource/@type)]">
          vf('<xsl:value-of select="."/>', '<xsl:value-of select="."/>', t);
        </xsl:for-each>
        vf('iall', 'all', i);
        <xsl:for-each select="/finder/resource/initial[not(.=preceding::initial)]">
          vf('initial<xsl:value-of select="@id"/>', '<xsl:value-of select="@id"/>', i);
        </xsl:for-each>
        vf('ds', 'clear');
        if(dlist)
          {
          vf('dall', 'all', d);
          <xsl:for-each select="/finder/resource/@dept[not(.=preceding::resource/@dept)]">
            vf('dept<xsl:value-of select="."/>', <xsl:value-of select="."/>, d);
          </xsl:for-each>
          }
        <xsl:if test="$showfaculties">
          vf('fs', 'clear', 'b');
          if(flist)
            {
            vf('fall', 'all', f);
            <xsl:for-each select="/finder/resource/@faculty[not(.=preceding::resource/@faculty)]">
              vf('faculty<xsl:value-of select="."/>', <xsl:value-of select="."/>, f);
            </xsl:for-each>
            }
        </xsl:if>
        }
      function vis(last)
        {
      	if(startTime == 0)
          {
          setCookie('tvar', t);
          setCookie('ivar', i);
          setCookie('dvar', d);
          setCookie('fvar', f);
          startTime = new Date();
    		  if(document.getElementById)
            document.getElementById("splashScreen").innerHTML = 'Veuillez patienter durant le chargement...&lt;img src="busy_twirl2_1.gif"&gt;';
          storedLast = last;
          setTimeout("vis()", 50);
          return;
          }
        else if(!last || last == '')
          last = storedLast;

        vcount = 0;
        hcount = 0;

        <xsl:for-each select="/finder/resource">
          vi('<xsl:value-of select="@type"/><xsl:value-of select="@id"/>',
             '<xsl:value-of select="@type"/>',
             '<xsl:value-of select="initial/@id"/>',
             '<xsl:value-of select="@dept"/>',
             '<xsl:value-of select="@faculty"/>');
        </xsl:for-each>
        if(vcount>0) visf();
        if(last=='x')
          {
          if(document.getElementById)
            {
            var el = document.getElementById("dsel");
            if(el &amp;&amp; dlist) el.style.display = "none";
            el = document.getElementById("dlist");
            if(el &amp;&amp; dlist) el.style.display = "inline";
            <xsl:if test="$showfaculties">
              el = document.getElementById("fsel");
              if(el &amp;&amp; flist) el.style.display = "none";
              el = document.getElementById("flist");
              if(el &amp;&amp; flist) el.style.display = "inline";
            </xsl:if>
            }
          }
        if(vcount==0 &amp;&amp; last!='v')
          {
          if(last!='t') t='all';
          if(last!='i') i='all';
          if(last!='d') d='all';
          if(last!='f') f='all';
          vis('v');
          }
        displayTime();
        }
      function displayTime()
        {
      	if (startTime != 0)
        	{
      		endTime = new Date();
      		document.getElementById("splashScreen").innerHTML = ""
          <xsl:if test="/finder/option/@debug = '1'">
            + endTime.getTime() - startTime.getTime() + " milliseconds"
          </xsl:if>;
      		startTime = 0;
        	}
        }
      --&gt;
    </script>
	</head>

	<body class="finder" onLoad="vis('x');displayTime();">
    <div xstyle="position:fixed;top:0">
		<a name="top"/>
		<h2><xsl:value-of select="$subheading"/></h2>
		<p></p>
		</div>
		<div id="splashScreen" style="position:absolute;z-index:5;top:5%;left:40%;" align="center">
    </div>
    <script language="JavaScript">
      &lt;!--
  		if(document.getElementById)
        document.getElementById("splashScreen").innerHTML = 'Veuillez patienter durant le chargement... &lt;img src="busy_twirl2_1.gif"&gt;';
      --&gt;
    </script>

    <table>
      <tr>
        <th valign="top" align="left">
         <h4>Ressource :</h4> 
        </th>
        <td>
          <a href="#" id="tall" onClick="t='all';vis('t');">Toutes</a>
          <xsl:for-each select="/finder/resource/@type[not(.=preceding::resource/@type)]">
            <xsl:sort select="../@order"/>
            <xsl:variable name="type" select="."/>
            <xsl:for-each select="/finder/type/*[name()=$type]">
              <xsl:text>, </xsl:text>
              <a href="#">
                <xsl:attribute name="id"><xsl:value-of select="$type"/></xsl:attribute>
                <xsl:attribute name="onClick">
                  t='<xsl:value-of select="$type"/>';vis('t');
                </xsl:attribute>
                <xsl:value-of select="."/>
              </a>
            </xsl:for-each>
          </xsl:for-each>,<xsl:text> </xsl:text>
          <a target="_parent" href="help.html"><b>Aide</b></a>
        </td>
      </tr>
      <tr>
        <th valign="top" align="left">
         <h4>Initiale:</h4>
        </th>
        <td>
          <a href="#" id="iall" onClick="i='all';vis('i');">Toutes</a>
          <xsl:for-each select="/finder/resource/initial[not(.=preceding::initial)]">
            <xsl:sort select="."/>
            <xsl:text>, </xsl:text>
            <a href="#">
              <xsl:attribute name="id">initial<xsl:value-of select="@id"/></xsl:attribute>
              <xsl:attribute name="onClick">
                i='<xsl:value-of select="@id"/>';vis('i');
              </xsl:attribute>
              <xsl:value-of select="."/>
            </a>
          </xsl:for-each>
        </td>
      </tr>
      <tr>
        <th valign="top" align="left">
          <h4>Département:</h4>
                  </th>
        <td>
          <div id="dsel" style="display:inline">
            <a href="#" id="ds" onClick="dlist=1;vis('x');">Sélectionner...</a>
          </div>
          <div id="dlist" style="display:none">
            <a href="#" id="dall" onClick="d='all';vis('d');">Tous</a>
            <xsl:text>, </xsl:text>
            <xsl:for-each select="/finder/resource/@dept[not(.=preceding::resource/@dept)]">
              <xsl:sort select="../dept"/>
              <nobr>
                <a href="#">
                  <xsl:attribute name="id">dept<xsl:value-of select="."/></xsl:attribute>
                  <xsl:attribute name="onClick">
                    d='<xsl:value-of select="."/>';vis('d');
                  </xsl:attribute>
                  <xsl:value-of select="../dept"/>
                </a>
        	      <xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if>
      	      </nobr>
            </xsl:for-each>
          </div>
        </td>
      </tr>
      <xsl:if test="$showfaculties">
        <tr>
          <th valign="top" align="left">
            <h4>Faculté:</h4>
          </th>
          <td>
            <div id="fsel" style="display:inline">
              <a href="#" id="fs" onClick="flist=1;vis('x');">Sélectionner...</a>
            </div>
            <div id="flist" style="display:none">
              <a href="#" id="fall" onClick="f='all';vis('f');">Toutes</a>
              <xsl:text>, </xsl:text>
              <xsl:for-each select="/finder/resource/@faculty[not(.=preceding::resource/@faculty)]">
                <xsl:sort select="../faculty"/>
                <nobr>
                  <a href="#">
                    <xsl:attribute name="id">faculty<xsl:value-of select="."/></xsl:attribute>
                    <xsl:attribute name="onClick">
                      f='<xsl:value-of select="."/>';vis('f');
                    </xsl:attribute>
                    <xsl:value-of select="../faculty"/>
                  </a>
          	      <xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if>
        	      </nobr>
              </xsl:for-each>
            </div>
          </td>
        </tr>
      </xsl:if>
    </table>
    <hr/>

    <div xstyle="overflow: auto; height: 60%;">
    <noscript><p class="nav"><i><xsl:value-of select="/finder/option/nojavascript"/></i></p></noscript>
    <table border="0" xstyle="height: 50%;">
      <tbody xstyle="overflow: auto; height: auto;">
      <xsl:for-each select="/finder/resource">
        <xsl:sort select="@order"/>
        <xsl:sort select="name"/>
        <tr>
          <xsl:attribute name="id">
            <xsl:value-of select="@type"/><xsl:value-of select="@id"/>
          </xsl:attribute>
          <td>
            <a target="_parent" class="ttlink">
              <xsl:attribute name="href">
                <xsl:value-of select="@link"/>
              </xsl:attribute>
              <xsl:variable name="type" select="@type"/>
              <xsl:for-each select="/finder/type/*[name()=$type]">
                <xsl:value-of select="."/>: <xsl:text> </xsl:text>
              </xsl:for-each>
              <xsl:value-of select="name"/>
            </a>
          </td>
          <xsl:for-each select="link">
            <td valign="top"><nobr> <xsl:text> </xsl:text> (
              <a target="_parent">
                <xsl:attribute name="class"><xsl:value-of select="@class"/>link</xsl:attribute>
                <xsl:attribute name="href"><xsl:value-of select="@href"/></xsl:attribute>
                <xsl:value-of select="."/>
              </a>
            )</nobr></td>
      		</xsl:for-each>
        </tr>
  		</xsl:for-each>
  		</tbody>
		</table>
		</div>
    <hr/>
    <H3><xsl:copy-of select="/finder/option/footer"/></H3>
	</body>
</html>
