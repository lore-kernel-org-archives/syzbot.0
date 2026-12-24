Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074985;
	b=hZA/a/442DtuHOZCX04Bl/7z6hO99czP8JCY/XTM6byF2MIkg8ZS/x0sCicsdp7Ha+tD
	 LOYU2TCAYPCq5CGOXe9xtjV8mYoXWO3F7ewlmwIriu6+HRkG/TH5chQb6lKgzxvDSE77P
	 MKPLFVtpuK0hMY9sA5WFDRCdJEDr9u14LC7CXE5Zi+Kuh7eeOUjV+kRV7ajpm/DsRDQVr
	 yAiu9RPCAtpAOYnSdnBkIfVR5fEitqHGOz8lrdVj5ExnOYuR8YDySRgjXhXM7f+1GOrr2
	 Vh1T+43S7+GxDam9CWG5xouEdHV5dJaWCKP2yDiWO6mkk0F7rawoJOgO6zZ6MH/jHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=yJ5bxvZx6YACsdet34VRdf13iRHiL+O0Bxz8t4a+nNE=;
	b=rs5oRe/pzKBzDSdhNnap74uXZ4lXMQspiPNmqjGdimNLpxMSGIkLEj98gOiWWPoPbChT
	 jG4Sf8wLUpmC9x5xv2GhQFZwmUp2f/u8B3NV1cNnm5TdPE0sS8GIntq5Qg18eLhz6lC5q
	 1lNmRcWLxNcB8ogt8JpfxItzpWCP23383IA9gW/jDrFWGWIMv9x/Z6cMOnjy5QnbWZRQG
	 pkuAOD5oxpBvpnLDM3pTQrw96s+41PrbXrOXjloSxh2W2DK3Bs9xyw9HQ7Q7ay/06L4zo
	 zfjsyHdqUwxTtkAX820o/dHbEIPif0yNfiRN6NxFnYCFyZtT04ZBprmz+VTi4tZlJmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+mkqodi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6E07606A31F
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 01:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+mkqodi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 446471F000D9;
	Thu, 24 Dec 2026 01:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074985;
	bh=yJ5bxvZx6YACsdet34VRdf13iRHiL+O0Bxz8t4a+nNE=;
	h=From:To:Cc:Subject:Date;
	b=M+mkqodiV22veCncjqfd9GNveO3EYF2jbIzpcPpCbqG5Rm1N1v0+6xGklZfdPd2lw
	 mAtOvop7CQ1927TGJM4uOh3B2LX3Cx+mxrMaAkfeIXNDqO8gouTPaP1cbb1vkuEINI
	 9LK9fVE8xto9xE8+X9jTvyfx1S5jcu2TzWlrhVD3IHPhAZxn1MJO/NAQBD+PZ8yUnq
	 ghAWyOj8hukjN4Kx1+t3TKTP+gzDgboJJ1mWpc6Glo52dCx+hrbYL1FYZ1j5sBBtYw
	 MOhOZmVlRUTxgLAWfjOqw3iXnSR99/mjZvfIVpFsjM1AK+EZibIDsR73t5VdsRy2zC
	 GHBXE+XOPwbHA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb-core: fix OOB read in dtv_property_process_get() debug log
Message-ID: <ccfa5273-c8d1-4df7-a35c-1fe559a3eb39@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Thu, 24 Dec 2026 01:16:25 +0000 (UTC)

Commit 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")
unified the dev_dbg() call in dtv_property_process_get() to format
tvp->u.buffer.data with "%*ph" while passing the unsanitized,
userspace-controlled tvp->u.buffer.len instead of the bounded local
variable len. Because dvb_get_property() and
dvb_frontend_handle_compat_ioctl() allocate the property array with
memdup_array_user(), scalar property commands leave tvp->u.buffer.len
holding arbitrary userspace data. When dynamic debug is enabled and a
scalar property on the last array element has tvp->u.buffer.len larger than
the bytes remaining from u.buffer.data to the end of the struct (60 bytes
for struct dtv_property, 56 bytes for struct compat_dtv_property),
hex_string() caps the width at 64 and causes a KASAN slab-out-of-bounds
read past the end of the slab object.

Format the debug output in dtv_property_process_get() according to the
active tvp->u union member so userspace tvp->u.buffer.len is never passed
as a format width. For DTV_ENUM_DELSYS, add a BUILD_BUG_ON() check that
MAX_DELSYS fits in tvp->u.buffer.data, log using ncaps directly without
clamping zero to one, and return early. For the DTV_STAT_* commands, select
the source struct dtv_fe_stats pointer in the switch, copy it into
tvp->u.st, clamp tvp->u.st.len to MAX_DTV_STATS instead of modifying
tvp->u.buffer.len (which overlaps bytes 3..6 of
tvp->u.st.stat[3].uvalue/svalue), and log tvp->u.st.stat bounded by
tvp->u.st.len * sizeof(*tvp->u.st.stat). For the remaining scalar commands,
log tvp->u.data as a 32-bit hex value.

Also fix an off-by-one bug in dtv_cmd_name() by passing
ARRAY_SIZE(dtv_cmds) instead of DTV_MAX_COMMAND to array_index_nospec(),
since dtv_cmds has DTV_MAX_COMMAND + 1 elements and
DTV_SCRAMBLING_SEQUENCE_INDEX (cmd == DTV_MAX_COMMAND) was previously
masked to index 0.

Fixes: 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")

Fixes: 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+68d67e870f34e6cee72e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=68d67e870f34e6cee72e
Link: https://syzkaller.appspot.com/ai_job?id=2c2c43c0-05c0-4554-bcf1-f0ce2372e83e
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Ricardo Ribalda" <ribalda@chromium.org>

---
diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f..a54d0e6f7 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -1162,7 +1162,7 @@ static char *dtv_cmds[DTV_MAX_COMMAND + 1] = {
 
 static char *dtv_cmd_name(u32 cmd)
 {
-	cmd = array_index_nospec(cmd, DTV_MAX_COMMAND);
+	cmd = array_index_nospec(cmd, ARRAY_SIZE(dtv_cmds));
 	return dtv_cmds[cmd];
 }
 
@@ -1348,18 +1348,22 @@ static int dtv_property_process_get(struct dvb_frontend *fe,
 				    struct file *file)
 {
 	int ncaps;
-	unsigned int len = 1;
+	const struct dtv_fe_stats *stats = NULL;
 
 	switch (tvp->cmd) {
 	case DTV_ENUM_DELSYS:
+		BUILD_BUG_ON(MAX_DELSYS > sizeof(tvp->u.buffer.data));
 		ncaps = 0;
 		while (ncaps < MAX_DELSYS && fe->ops.delsys[ncaps]) {
 			tvp->u.buffer.data[ncaps] = fe->ops.delsys[ncaps];
 			ncaps++;
 		}
 		tvp->u.buffer.len = ncaps;
-		len = ncaps;
-		break;
+		dev_dbg(fe->dvb->device,
+			"%s: GET cmd 0x%08x (%s) len %u: %*ph\n",
+			__func__, tvp->cmd, dtv_cmd_name(tvp->cmd),
+			tvp->u.buffer.len, ncaps, tvp->u.buffer.data);
+		return 0;
 	case DTV_FREQUENCY:
 		tvp->u.data = c->frequency;
 		break;
@@ -1535,52 +1539,28 @@ static int dtv_property_process_get(struct dvb_frontend *fe,
 
 	/* Fill quality measures */
 	case DTV_STAT_SIGNAL_STRENGTH:
-		tvp->u.st = c->strength;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->strength;
 		break;
 	case DTV_STAT_CNR:
-		tvp->u.st = c->cnr;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->cnr;
 		break;
 	case DTV_STAT_PRE_ERROR_BIT_COUNT:
-		tvp->u.st = c->pre_bit_error;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->pre_bit_error;
 		break;
 	case DTV_STAT_PRE_TOTAL_BIT_COUNT:
-		tvp->u.st = c->pre_bit_count;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->pre_bit_count;
 		break;
 	case DTV_STAT_POST_ERROR_BIT_COUNT:
-		tvp->u.st = c->post_bit_error;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->post_bit_error;
 		break;
 	case DTV_STAT_POST_TOTAL_BIT_COUNT:
-		tvp->u.st = c->post_bit_count;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->post_bit_count;
 		break;
 	case DTV_STAT_ERROR_BLOCK_COUNT:
-		tvp->u.st = c->block_error;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->block_error;
 		break;
 	case DTV_STAT_TOTAL_BLOCK_COUNT:
-		tvp->u.st = c->block_count;
-		if (tvp->u.buffer.len > MAX_DTV_STATS * sizeof(u32))
-			tvp->u.buffer.len = MAX_DTV_STATS * sizeof(u32);
-		len = tvp->u.buffer.len;
+		stats = &c->block_count;
 		break;
 	default:
 		dev_dbg(fe->dvb->device,
@@ -1589,13 +1569,23 @@ static int dtv_property_process_get(struct dvb_frontend *fe,
 		return -EINVAL;
 	}
 
-	if (len < 1)
-		len = 1;
+	if (stats) {
+		tvp->u.st = *stats;
+		if (tvp->u.st.len > MAX_DTV_STATS)
+			tvp->u.st.len = MAX_DTV_STATS;
+		dev_dbg(fe->dvb->device,
+			"%s: GET cmd 0x%08x (%s) len %u: %*ph\n",
+			__func__, tvp->cmd, dtv_cmd_name(tvp->cmd),
+			tvp->u.st.len,
+			(int)(tvp->u.st.len * sizeof(*tvp->u.st.stat)),
+			tvp->u.st.stat);
+		return 0;
+	}
 
 	dev_dbg(fe->dvb->device,
-		"%s: GET cmd 0x%08x (%s) len %d: %*ph\n",
+		"%s: GET cmd 0x%08x (%s) = 0x%08x\n",
 		__func__, tvp->cmd, dtv_cmd_name(tvp->cmd),
-		tvp->u.buffer.len, tvp->u.buffer.len, tvp->u.buffer.data);
+		tvp->u.data);
 
 	return 0;
 }


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
