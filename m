Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255245;
	b=4i+606a8nfeCeyMDk8H1l2EIlXK+qCy/DqfYmmPd8I8hh9RZ1baqR/1hC4TOy+5fILXd
	 WpbAy/TAaSwm2lNW6tnmTRJc+B4LkbYf5FiUC5IQCI7T2AIG7Qk3BXuj4GVZpxEeu7GJF
	 pd1gm7QURBcCz7HkxRlLBoPD0GmUMoiyvlTuDC9RgqUmlZnOh6q9QVh/R6A/PAB4mMDO9
	 3mkPiZE2c9Xc7p92/Coh+y9NQkuSiKbebQiGVDj1/cM45NSb2dWkEr1pzQFvosO4w6tqL
	 5TDwQYuQR0JwJhOLQTafzU6s4UbOf7L2Zrg4x8f3MXLg4IwNTrK0tSb7p1s8deRCHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=gJSF2bi1OEdWTaJOiuzL99qNPEmbUsGlJTWSuSzHtOI=;
	b=ogGhjuyeBV/uPmGTqSh6ysUTiSFq0OxX13jtSw6NkSfTJHQE0JFwgM6pWh1rNfWl588q
	 6xRESBAh17LC1iRK2V3IlWBHeGkXffm6quusxkx90LVef3zDWcPV+eV22grOURoRCyIhR
	 NimImoFYU0j51Tx2SDRTyfqSijA7YK7EaKsdPg6b0CajmMw8jj7SUw3PUxL1OlW4zgJzo
	 3TKTnOkYJ21VHNqAdHV7d6SfAx0DfbFEvNf+4G4+mZ4JW45vtzy7p+e2LUHuctZni9ufv
	 C946pszweYi5hbJSmuTYx4ldghG2nlce4yPu1OnwUDK+qvv+F4kYtuU0WpitvZIuXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne2oaIoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 42E26606A320
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 03:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne2oaIoa
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9A6371F000DA;
	Sat, 26 Dec 2026 03:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798255244;
	bh=gJSF2bi1OEdWTaJOiuzL99qNPEmbUsGlJTWSuSzHtOI=;
	h=From:To:Cc:Subject:Date;
	b=ne2oaIoap/0GnaSC7U4ioGOpT1GeHUBVvmw2+Sr+Dxj/Jzr6ByJlxrlyTcY81LpDc
	 rGR02oWLy04asEkoxC2QjnOsZ+sYWcZjToNB5jQ0iVAIv8cuNVAiVq4cATk0ut+rGl
	 DHFcDKL/VO2AqKjQ+mQxldNKIs0GprYeeH05vuJ0RmaySWBE3qbX7Je4BbzKTsRsqj
	 Opd2gW8ggsaKrfA+qfAG7f7QiFZdCkRxY9Q8GTFiyW8MW+NbAcKrJ4Zv773rN0AEWL
	 PosvsDi2qJGhgThyUld87z29fTnL1MXm9t/o3vVCYSJh+h3lT0hWD4Fz4KlrDs3bnR
	 yCoBW46/p9W1A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] jfs: fix lbmIODone UAF and prevent zero-LSN synclist links
Message-ID: <8dc98254-c0db-4083-ae15-e3a8e24e2ee3@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 03:20:44 +0000 (UTC)

Commit b15e4310633f ("jfs: Set the lbmDone flag at the end of lbmIODone")
moved setting bp->l_flag |= lbmDONE to the end of lbmIODone(), after waking
waiters in the lbmREAD, lbmDIRECT, and lbmSYNC paths, after dropping
LCACHE_LOCK to call lmPostGC(bp) in the lbmGC path, and after calling
lbmfree(bp) in the asynchronous lbmFREE path. In lmLogShutdown(), lbmRead()
waits without holding LCACHE_LOCK using wait_event(bp->l_ioevent,
(bp->l_flag != lbmREAD)) and can return after lbmIODone() clears lbmREAD
and calls LCACHE_WAKEUP(), before lbmDONE is set. lmLogShutdown() then
calls lbmDirectWrite() without LCACHE_LOCK to overwrite bp->l_flag and
submit a superblock write bio on the same struct lbuf, after which
lbmIODone() for the completed read spuriously sets lbmDONE on that buffer.
This causes lbmIOWait(bpsuper, lbmFREE) to return immediately while the
write bio is still in flight, allowing lbmLogShutdown() to free the struct
lbuf and causing the later write completion to trigger a KASAN
slab-use-after-free on bp->l_flag in lbmIODone().

Restore setting bp->l_flag |= lbmDONE immediately after acquiring
LCACHE_LOCK in lbmIODone(), remove the trailing assignment at the end of
the function, and keep LCACHE_WAKEUP() inside LCACHE_LOCK across the
lbmREAD, lbmDIRECT, and lbmSYNC paths. Drop LCACHE_LOCK before calling
lmPostGC(bp) without re-acquiring it or accessing bp afterward, and unlock
LCACHE_LOCK directly after lbmfree(bp) in the asynchronous path. Guard the
bp->l_flag assignment in lbmDirectWrite() with LCACHE_LOCK to match
lbmWrite(). To avoid the original premature wakeup race in lbmRead() now
that lbmDONE is set at the start of lbmIODone(), wait with lbmIOWait(bp, 0)
under LCACHE_LOCK instead of wait_event(), and on error call lbmFree(bp)
and clear *bpp since none of lbmRead()'s callers free *bpp when it fails.

Additionally, prevent entries with a zero LSN from being linked onto
synclist, since remove_from_logsync() and txUnlock() only unlink entries
when lsn is non-zero. In lmLog(), skip the LOGSYNC_LOCK and synclist update
when log->lsn is 0 and update log->lsn only when lsn is non-zero. In
lmLogInit() when log->no_integrity is set, allocate and initialize the
dummy log buffer at page 2 with offset LOGPHDRSIZE, initialize the logpage
header and trailer, and set lsn to a non-zero value. Guard the LOGSYNC_LOCK
and synclist updates in dbUpdatePMap() and diUpdatePMap() with if (lsn),
and initialize tblk->synclist in txBegin() when reusing a tblock.

Fixes: b15e4310633f ("jfs: Set the lbmDone flag at the end of lbmIODone")

Fixes: b15e4310633f ("jfs: Set the lbmDone flag at the end of lbmIODone")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+ea3937b2d8865484b0b2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ea3937b2d8865484b0b2
Link: https://syzkaller.appspot.com/ai_job?id=65ed94c6-c01b-4d43-9592-0e481f1d133f
To: "Edward Adam Davis" <eadavis@qq.com>
To: <jfs-discussion@lists.sourceforge.net>
To: "Dave Kleikamp" <shaggy@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>
Cc: "Jan Kara" <jack@suse.cz>
Cc: "Jeff Layton" <jlayton@kernel.org>
Cc: "Helen Koike" <koike@igalia.com>
Cc: "Yun Zhou" <yun.zhou@windriver.com>

---
diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21d..cca212ee8 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -639,33 +639,35 @@ dbUpdatePMap(struct inode *ipbmap,
 
 		lastlblkno = lblkno;
 
-		LOGSYNC_LOCK(log, flags);
-		if (mp->lsn != 0) {
-			/* inherit older/smaller lsn */
-			logdiff(diffp, mp->lsn, log);
-			if (difft < diffp) {
+		if (lsn) {
+			LOGSYNC_LOCK(log, flags);
+			if (mp->lsn != 0) {
+				/* inherit older/smaller lsn */
+				logdiff(diffp, mp->lsn, log);
+				if (difft < diffp) {
+					mp->lsn = lsn;
+
+					/* move bp after tblock in logsync list */
+					list_move(&mp->synclist, &tblk->synclist);
+				}
+
+				/* inherit younger/larger clsn */
+				logdiff(difft, tblk->clsn, log);
+				logdiff(diffp, mp->clsn, log);
+				if (difft > diffp)
+					mp->clsn = tblk->clsn;
+			} else {
+				mp->log = log;
 				mp->lsn = lsn;
 
-				/* move bp after tblock in logsync list */
-				list_move(&mp->synclist, &tblk->synclist);
-			}
+				/* insert bp after tblock in logsync list */
+				log->count++;
+				list_add(&mp->synclist, &tblk->synclist);
 
-			/* inherit younger/larger clsn */
-			logdiff(difft, tblk->clsn, log);
-			logdiff(diffp, mp->clsn, log);
-			if (difft > diffp)
 				mp->clsn = tblk->clsn;
-		} else {
-			mp->log = log;
-			mp->lsn = lsn;
-
-			/* insert bp after tblock in logsync list */
-			log->count++;
-			list_add(&mp->synclist, &tblk->synclist);
-
-			mp->clsn = tblk->clsn;
+			}
+			LOGSYNC_UNLOCK(log, flags);
 		}
-		LOGSYNC_UNLOCK(log, flags);
 	}
 
 	/* write the last buffer. */
diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7d..3827798f2 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -2806,32 +2806,34 @@ diUpdatePMap(struct inode *ipimap,
 	 * update iag lsn
 	 */
 	lsn = tblk->lsn;
-	log = JFS_SBI(tblk->sb)->log;
-	LOGSYNC_LOCK(log, flags);
-	if (mp->lsn != 0) {
-		/* inherit older/smaller lsn */
-		logdiff(difft, lsn, log);
-		logdiff(diffp, mp->lsn, log);
-		if (difft < diffp) {
+	if (lsn) {
+		log = JFS_SBI(tblk->sb)->log;
+		LOGSYNC_LOCK(log, flags);
+		if (mp->lsn != 0) {
+			/* inherit older/smaller lsn */
+			logdiff(difft, lsn, log);
+			logdiff(diffp, mp->lsn, log);
+			if (difft < diffp) {
+				mp->lsn = lsn;
+				/* move mp after tblock in logsync list */
+				list_move(&mp->synclist, &tblk->synclist);
+			}
+			/* inherit younger/larger clsn */
+			assert(mp->clsn);
+			logdiff(difft, tblk->clsn, log);
+			logdiff(diffp, mp->clsn, log);
+			if (difft > diffp)
+				mp->clsn = tblk->clsn;
+		} else {
+			mp->log = log;
 			mp->lsn = lsn;
-			/* move mp after tblock in logsync list */
-			list_move(&mp->synclist, &tblk->synclist);
-		}
-		/* inherit younger/larger clsn */
-		assert(mp->clsn);
-		logdiff(difft, tblk->clsn, log);
-		logdiff(diffp, mp->clsn, log);
-		if (difft > diffp)
+			/* insert mp after tblock in logsync list */
+			log->count++;
+			list_add(&mp->synclist, &tblk->synclist);
 			mp->clsn = tblk->clsn;
-	} else {
-		mp->log = log;
-		mp->lsn = lsn;
-		/* insert mp after tblock in logsync list */
-		log->count++;
-		list_add(&mp->synclist, &tblk->synclist);
-		mp->clsn = tblk->clsn;
-	}
-	LOGSYNC_UNLOCK(log, flags);
+		}
+		LOGSYNC_UNLOCK(log, flags);
+	}
 	write_metapage(mp);
 	return (0);
 }
diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61..8c7aee4e4 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -246,6 +246,8 @@ int lmLog(struct jfs_log * log, struct tblock * tblk, struct lrd * lrd,
 	 *	initialize/update page/transaction recovery lsn
 	 */
 	lsn = log->lsn;
+	if (!lsn)
+		goto writeRecord;
 
 	LOGSYNC_LOCK(log, flags);
 
@@ -319,7 +321,8 @@ int lmLog(struct jfs_log * log, struct tblock * tblk, struct lrd * lrd,
 		lsn = lmLogSync(log, 0);
 
 	/* update end-of-log lsn */
-	log->lsn = lsn;
+	if (lsn)
+		log->lsn = lsn;
 
 	LOG_UNLOCK(log);
 
@@ -1277,9 +1280,14 @@ int lmLogInit(struct jfs_log * log)
 		 * to actually do the I/O, the write is not done, and the
 		 * endio routine is called directly.
 		 */
-		bp = lbmAllocate(log , 0);
+		bp = lbmAllocate(log, 2);
 		log->bp = bp;
-		bp->l_pn = bp->l_eor = 0;
+		log->page = bp->l_pn = 2;
+		log->eor = bp->l_eor = LOGPHDRSIZE;
+		lp = (struct logpage *) bp->l_ldata;
+		lp->h.page = lp->t.page = 0;
+		lp->h.eor = lp->t.eor = cpu_to_le16(LOGPHDRSIZE);
+		lsn = (log->page << L2LOGPSIZE) + log->eor;
 	} else {
 		/*
 		 * validate log superblock
@@ -1960,11 +1968,12 @@ static int lbmRead(struct jfs_log * log, int pn, struct lbuf ** bpp)
 {
 	struct bio *bio;
 	struct lbuf *bp;
+	int rc;
 
 	/*
 	 * allocate a log buffer
 	 */
-	*bpp = bp = lbmAllocate(log, pn);
+	bp = lbmAllocate(log, pn);
 	jfs_info("lbmRead: bp:0x%p pn:0x%x", bp, pn);
 
 	bp->l_flag |= lbmREAD;
@@ -1984,8 +1993,14 @@ static int lbmRead(struct jfs_log * log, int pn, struct lbuf ** bpp)
 		submit_bio(bio);
 	}
 
-	wait_event(bp->l_ioevent, (bp->l_flag != lbmREAD));
+	rc = lbmIOWait(bp, 0);
+	if (rc) {
+		lbmFree(bp);
+		*bpp = NULL;
+		return rc;
+	}
 
+	*bpp = bp;
 	return 0;
 }
 
@@ -2075,13 +2090,17 @@ static void lbmWrite(struct jfs_log * log, struct lbuf * bp, int flag,
  */
 static void lbmDirectWrite(struct jfs_log * log, struct lbuf * bp, int flag)
 {
+	unsigned long flags;
+
 	jfs_info("lbmDirectWrite: bp:0x%p flag:0x%x pn:0x%x",
 		 bp, flag, bp->l_pn);
 
 	/*
 	 * initialize buffer for device driver
 	 */
+	LCACHE_LOCK(flags);
 	bp->l_flag = flag | lbmDIRECT;
+	LCACHE_UNLOCK(flags);
 
 	/* map the logical block address to physical block address */
 	bp->l_blkno =
@@ -2177,6 +2196,7 @@ static void lbmIODone(struct bio *bio)
 	jfs_info("lbmIODone: bp:0x%p flag:0x%x", bp, bp->l_flag);
 
 	LCACHE_LOCK(flags);		/* disable+lock */
+	bp->l_flag |= lbmDONE;
 
 	if (bio->bi_status) {
 		bp->l_flag |= lbmERROR;
@@ -2194,8 +2214,8 @@ static void lbmIODone(struct bio *bio)
 
 		/* wakeup I/O initiator */
 		LCACHE_WAKEUP(&bp->l_ioevent);
-
-		goto out;
+		LCACHE_UNLOCK(flags);	/* unlock+enable */
+		return;
 	}
 
 	/*
@@ -2219,7 +2239,8 @@ static void lbmIODone(struct bio *bio)
 
 	if (bp->l_flag & lbmDIRECT) {
 		LCACHE_WAKEUP(&bp->l_ioevent);
-		goto out;
+		LCACHE_UNLOCK(flags);
+		return;
 	}
 
 	tail = log->wqueue;
@@ -2273,6 +2294,7 @@ static void lbmIODone(struct bio *bio)
 	if (bp->l_flag & lbmSYNC) {
 		/* wakeup I/O initiator */
 		LCACHE_WAKEUP(&bp->l_ioevent);
+		LCACHE_UNLOCK(flags);	/* unlock+enable */
 	}
 
 	/*
@@ -2281,7 +2303,6 @@ static void lbmIODone(struct bio *bio)
 	else if (bp->l_flag & lbmGC) {
 		LCACHE_UNLOCK(flags);
 		lmPostGC(bp);
-		LCACHE_LOCK(flags);		/* disable+lock */
 	}
 
 	/*
@@ -2294,11 +2315,8 @@ static void lbmIODone(struct bio *bio)
 		assert(bp->l_flag & lbmRELEASE);
 		assert(bp->l_flag & lbmFREE);
 		lbmfree(bp);
+		LCACHE_UNLOCK(flags);	/* unlock+enable */
 	}
-
-out:
-	bp->l_flag |= lbmDONE;
-	LCACHE_UNLOCK(flags);
 }
 
 int jfsIOWait(void *arg)
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb0c..7702ed1c0 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -423,6 +423,7 @@ tid_t txBegin(struct super_block *sb, int flag)
 	 * memset(tblk, 0, sizeof(struct tblock));
 	 */
 	tblk->next = tblk->last = tblk->xflag = tblk->flag = tblk->lsn = 0;
+	INIT_LIST_HEAD(&tblk->synclist);
 
 	tblk->sb = sb;
 	++log->logtid;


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
