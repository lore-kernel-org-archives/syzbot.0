Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556410;
	b=S1/g62S717btyxnhvhyCpHX8eyu6nB0QwSJ7U52fAq1qH5TJ+lUobW98fjOIQ5jlVm7J
	 YADcWZiXP5j6sdKy88KkT/QyFkAhgyEkM2gTCBzDxceO2UxLxptJWHdadwtFDmCRQmep3
	 FLuTR4wG0dN5djHAgJLDuY1iZhb+VawGyueFbkjhIdqRE0appDgRLneA0ONi3je1ywhMs
	 yGuovT40bH2Lka4XMdJjEo9pnlBcR9l54+6B6lalwN1RTC7xKGCB/9LaPjV3TlXCoHJF7
	 aXxikgDl6oN7sxxin4fRMJSIBArzHhB2Qn5Ba/Rq32YFW1QRk/nGB1LAIloyP+Nbowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=ky2Umu3rtQLm/tC8oVmP4einVA7ZAoVTO9WCk/4cH1s=;
	b=KsLRXc8miLr5GeZ38R435D+Xpucj5OH6nTi29Mz9axKLBi9KGpQwZQb3Ay/4Atk6ySed
	 SbY5dp5CYgmecJILN6TZ/HOGD9Mo+vkYwq9Ybt+tshG9JxLrdbBzQatQCiEZa48y0eK77
	 IMY4Du/FNTCl7sF1gLm0WU6yR18z5pNMegE5ptRmaIf5keMzRYCtczTzGTKY4+Bz14JRy
	 hvVEXEO/HdxHR0Z1ytdO1ze/hVfI8noGaIZV95PPX+8sSUGFKz0oyzt4pV7/83869MZ4e
	 BrYXmOHX4w4NstNvNcOLzWjtVPA6jqSO99bK19BVUyq4c0E5AYxeXrd7x5lx7Ov62/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYgOWYiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5775F606A333
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 01:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYgOWYiv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C51D41F000D9;
	Fri, 18 Dec 2026 01:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556409;
	bh=ky2Umu3rtQLm/tC8oVmP4einVA7ZAoVTO9WCk/4cH1s=;
	h=From:To:Cc:Subject:Date;
	b=NYgOWYivilz/Vf+2wex+NCnEECWhgcAhRUvpyrQCQ8+1eBFw/ogC4wfZcJd+MCIUJ
	 1hDBYK8AIGL+9FMNaWU9l11Tm3lg7LSyTCfvaAwvoF/HxG5OnnTRkq27pUbPMjrqmm
	 IIR2yf8Z6DlOQ8Z2uUMYO1utxir/tknBgVO/OOu4SePvnpnM8z2qEEQxMAXZ4WMeWc
	 hNBBZIX6etd871XCMZrB/ywokNl1AeWYZeAtQXuhWijnLMpjfxygOT1gQxs5rKEvla
	 RgCKvKdghlfnbRIoCP6vfBnxaXRMfiwTss8F2FUu3aTl5UUxb6lPKWDhbTaNGoyZJq
	 Cv4hjyWC86z0g==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] jffs2: handle INO_STATE_CLEARING in GC and inode reading
Message-ID: <3e093b09-af19-465e-b517-1a459f09e30d@mail.kernel.org>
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
Date: Fri, 18 Dec 2026 01:13:29 +0000 (UTC)

Commit 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")
introduced INO_STATE_CLEARING to protect struct jffs2_inode_cache while
jffs2_do_clear_inode() tears down an inode before setting
INO_STATE_CHECKEDABSENT and waking c->inocache_wq. However,
INO_STATE_CLEARING was omitted from the inocache state switch statements in
jffs2_garbage_collect_pass() and jffs2_do_read_inode(). During the
post-mount CRC-checking phase when c->unchecked_size is non-zero,
jffs2_garbage_collect_pass() can encounter an inocache in
INO_STATE_CLEARING from a concurrent inode eviction and hit default: BUG()
(kernel BUG at fs/jffs2/gc.c:226). In addition, the normal GC path in
jffs2_garbage_collect_pass() silently falls through the switch on
INO_STATE_CLEARING, jffs2_do_read_inode() hits BUG() if a concurrent lookup
finds an inocache still clearing after iget_failed(), and checking
!ic->pino_nlink before switching on ic->state in the CRC-check loop could
pass an inocache to jffs2_xattr_delete_inode() while jffs2_do_clear_inode()
frees it.

Handle INO_STATE_CLEARING in both switch statements of
jffs2_garbage_collect_pass() alongside INO_STATE_READING by dropping
c->alloc_sem, waiting on c->inocache_wq via sleep_on_spinunlock(), and
returning 0 to restart without touching ic after releasing c->inocache_lock
(preserving c->check_ino during the CRC-check phase). Also add a default
case to the normal GC switch so unexpected states hit BUG() rather than
falling through, and move the !ic->pino_nlink check in the CRC-check phase
after the state switch so jffs2_xattr_delete_inode() is only called for
INO_STATE_UNCHECKED entries. Finally, handle INO_STATE_CLEARING in
jffs2_do_read_inode() alongside INO_STATE_CHECKING and INO_STATE_GC by
waiting on c->inocache_wq and retrying the inocache lookup.

Fixes: 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+c36da061157cec1e6d9f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c36da061157cec1e6d9f
Link: https://syzkaller.appspot.com/ai_job?id=dd0f6ad0-99a7-4f7f-a83e-8be90f14f286
To: "David Woodhouse" <dwmw2@infradead.org>
To: <linux-mtd@lists.infradead.org>
To: "Richard Weinberger" <richard@nod.at>

---
diff --git a/fs/jffs2/gc.c b/fs/jffs2/gc.c
index 1b833bbff..7a088b015 100644
--- a/fs/jffs2/gc.c
+++ b/fs/jffs2/gc.c
@@ -188,13 +188,6 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
 		 * buckets rather than doing it sequentially, it's: */
 		c->check_ino = ic->ino + c->inocache_hashsize;
 
-		if (!ic->pino_nlink) {
-			jffs2_dbg(1, "Skipping check of ino #%d with nlink/pino zero\n",
-				  ic->ino);
-			spin_unlock(&c->inocache_lock);
-			jffs2_xattr_delete_inode(c, ic);
-			continue;
-		}
 		switch(ic->state) {
 		case INO_STATE_CHECKEDABSENT:
 		case INO_STATE_PRESENT:
@@ -209,11 +202,12 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
 			BUG();
 
 		case INO_STATE_READING:
+		case INO_STATE_CLEARING:
 			/* We need to wait for it to finish, lest we move on
 			   and trigger the BUG() above while we haven't yet
 			   finished checking all its nodes */
-			jffs2_dbg(1, "Waiting for ino #%u to finish reading\n",
-				  ic->ino);
+			jffs2_dbg(1, "Waiting for ino #%u in state %d\n",
+				  ic->ino, ic->state);
 			/* We need to come back again for the _same_ inode. We've
 			 made no progress in this case, but that should be OK */
 			c->check_ino = ic->ino;
@@ -228,6 +222,13 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
 		case INO_STATE_UNCHECKED:
 			;
 		}
+		if (!ic->pino_nlink) {
+			jffs2_dbg(1, "Skipping check of ino #%d with nlink/pino zero\n",
+				  ic->ino);
+			spin_unlock(&c->inocache_lock);
+			jffs2_xattr_delete_inode(c, ic);
+			continue;
+		}
 		ic->state = INO_STATE_CHECKING;
 		spin_unlock(&c->inocache_lock);
 
@@ -383,6 +384,7 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
 	case INO_STATE_UNCHECKED:
 	case INO_STATE_CHECKING:
 	case INO_STATE_GC:
+	default:
 		/* Should never happen. We should have finished checking
 		   by the time we actually start doing any GC, and since
 		   we're holding the alloc_sem, no other garbage collection
@@ -395,8 +397,9 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
 		BUG();
 
 	case INO_STATE_READING:
-		/* Someone's currently trying to read it. We must wait for
-		   them to finish and then go through the full iget() route
+	case INO_STATE_CLEARING:
+		/* Someone's currently trying to read or clear it. We must wait
+		   for them to finish and then go through the full iget() route
 		   to do the GC. However, sometimes read_inode() needs to get
 		   the alloc_sem() (for marking nodes invalid) so we must
 		   drop the alloc_sem before sleeping. */
diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9d..70df02478 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1344,7 +1344,8 @@ int jffs2_do_read_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 
 		case INO_STATE_CHECKING:
 		case INO_STATE_GC:
-			/* If it's in either of these states, we need
+		case INO_STATE_CLEARING:
+			/* If it's in any of these states, we need
 			   to wait for whoever's got it to finish and
 			   put it back. */
 			dbg_readinode("waiting for ino #%u in state %d\n", ino, f->inocache->state);


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
