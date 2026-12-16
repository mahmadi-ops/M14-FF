<?xml version="1.0" encoding="UTF-8"?>
<!-- Custom LaTeX/PDF conversion: render <exercises> divisions (homework) without a number -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:import href="./core/pretext-latex.xsl"/>

  <xsl:template match="exercises" mode="serial-number"/>
  <xsl:template match="exercises" mode="number"/>

  <!-- PDF only (Dec 2026, for the navbar's PDF buttons).  A video kept as  -->
  <!-- a local file prints as a still and a QR code, and with no @preview    -->
  <!-- PreTeXt prints "BUG: PREVIEW NOT HANDLED" instead of the still.  The  -->
  <!-- skeletal books put preview="play-button.png" on every video; here the -->
  <!-- print build adds it, so that the web pages keep the video's own first -->
  <!-- frame.  The still is assets/play-button.png, copied from the skeletal -->
  <!-- books.                                                                -->
  <xsl:template match="video[not(@preview) and not(@youtube) and not(@youtubeplaylist) and not(@vimeo)]" mode="assembly">
    <xsl:copy>
      <xsl:apply-templates select="@*" mode="assembly"/>
      <xsl:attribute name="preview">play-button.png</xsl:attribute>
      <xsl:apply-templates select="node()" mode="assembly"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
