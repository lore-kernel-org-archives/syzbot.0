Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526731;
	b=OHUBuqjLkq1dDzwdG7dKB83BpZPBVIjqkh6yHvXAhvFlzcR3MH36d3oAF0CZ+z+RmdQa
	 B3fhJjibN6m2BWY+r2xzA1qPHJFp6DjJLKbObu36sQg4UJaSG02B6plvZcHnwLsXdrLXF
	 EdOk8GxJDcmcTJgkIKd/94YIa428FXnMqCMNAc+pkYxpOKor4bJZfbw+GRDKtMaSvZk+U
	 EnTgUUos63YDUTpZ5sKW58tU8k+0s2eRZ7T992VJN+FBtesjlVBnx+6he0NzcPsZ4yUcs
	 ixulSX8WomJ3UX5BBpqn9UoT9K9Zx2fE/cn9VJZBOIptsNmQXSUeIn9qGZNTEko6HfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=1BhyhocVyAs3QVbD+anQqQGuiUiy2OmTAZgAj7cHzSY=;
	b=ZnkBVWClGpk+FtD4ar5OOHL7hYhPo3LIeIFXZANJKMOwh66wDQkfTtRCfbeXd3x5Jc5E
	 0qkcG2/FCb7tadCrigYj8Hfdcd5lx5bYe71pbC7UgmUZQCLnvBFOrQNoBddQDO1L1VlSW
	 jt7swUygHrQ0PF/w6OrRSYGa/hdH1uMMenMMxIrETUclVqNFmrOYnSGMNSxpg2h6pWDdl
	 dMn6ZEyHYqzYj7Pd0UQTbeVyFTIHsprP9iRp3BKNu2nYfr08fIq2thfXTAxL4ydSLzhqT
	 lKMyG/Uim2DnWXzzHeWqGtkgJAnWbZHCWI3yn36MIgCTU+R54oTT9fFp/gtqTq7nUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiAcuOOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DE1BE606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 06:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiAcuOOD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5FEB91F000D9;
	Tue, 29 Dec 2026 06:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798526731;
	bh=1BhyhocVyAs3QVbD+anQqQGuiUiy2OmTAZgAj7cHzSY=;
	h=From:To:Cc:Subject:Date;
	b=GiAcuOODmjiEurFCF9WmpvxLTjYL8WrZ6fhSL7XovWfUc+O0+ruIgWPEdD8jZ6N3G
	 KDQdchzkNrLY2m122Wm1SkXzA4fVQwR1zaapIyi5HS4Q1piV+DBHZAB+hgZ+U4Z4kK
	 eO2sia73fV9BS7JMwbE4PGCRsBm54kjUXH9whM6Ek8JOWZpSWpxxgyVHyqR+Vu8vkb
	 z9YrRWXBIzOiW9LlfjN+Tb79lVlnPXXddWXTtdSUnyH3Q2DoQSp+ucpswRd1BmocQh
	 1vPhRX1fph0h1mzwrV/P7Va11HKadOMgYiv+qqtje5HJLLI3XIXKLzTpVGdmHqJG9z
	 UFuGEdlQA7PFw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] jfs: zero-initialize struct lrd before writing log records
Message-ID: <8bad5b47-b9c1-4b9c-86bd-77466c46d5c9@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 06:45:31 +0000 (UTC)

In lmLogInit(), the stack-allocated struct lrd is only partially
initialized when writing the initial LOG_SYNCPT record: logtid, backchain,
type, length, and log.syncpt.sync are set, while aggregate (4 bytes) and
the remaining 16 bytes of the 20-byte log union are left uninitialized.
lmWriteRecord() unconditionally copies all LOGRDSIZE (36) bytes of struct
lrd into the log page buffer via memcpy(), leaking uninitialized kernel
stack bytes to the underlying block device. When a JFS image is mounted
over a loop device backed by a shmem file, those uninitialized bytes
propagate into the backing shmem folio and trigger a KMSAN uninit-value
report when zswap compresses the folio during pageout:

BUG: KMSAN: uninit-value in check_template
 check_template
 process_next
 sw842_compress
 crypto842_scompress
 scomp_acomp_comp_decomp
 scomp_acomp_compress
 crypto_acomp_compress
 zswap_compress

Other struct lrd producer sites share the same incomplete initialization.
lmLogSync() and lmLogShutdown() leave aggregate and the unused portion of
log uninitialized on the stack for LOG_SYNCPT records, logMOUNT() leaves
the entire log union uninitialized for LOG_MOUNT records, and txCommit()
only sets cd.lrd.logtid and cd.lrd.backchain, relying on txLog() helpers
that do not populate every union field for all record types (such as when
xtLog() writes a LOG_UPDATEMAP record with LOG_FREEXADLIST). In addition,
lmLogFormat() constructs the initial LOG_SYNCPT record directly in
bp->l_ldata after reusing the buffer from formatting struct logsuper,
leaving leftover logsuper bytes in aggregate and the unused part of log.

Zero-initialize struct lrd with memset() before populating its fields in
lmLogSync(), lmLogInit(), lmLogShutdown(), lmLogFormat(), logMOUNT(), and
txCommit(). This guarantees all 36 bytes of every log record descriptor are
initialized before being copied into the journal buffer or written to disk.
In txCommit(), zeroing only cd.lrd avoids unnecessary zeroing of the rest
of struct commit while keeping logtid and backchain intact across
subsequent records; in lmLogSync(), the memset() is placed inside the
branch that actually writes a record.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+6e295bb250a0e28f8390@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6e295bb250a0e28f8390
Link: https://syzkaller.appspot.com/ai_job?id=144d07cf-13f7-4e38-b350-8a875af42092
To: <jfs-discussion@lists.sourceforge.net>
To: "Dave Kleikamp" <shaggy@kernel.org>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>
Cc: "Edward Adam Davis" <eadavis@qq.com>
Cc: =?utf-8?q?Jo=C3=A3o_Paredes?= <joaommp@yahoo.com>
Cc: "Helen Koike" <koike@igalia.com>
Cc: "Yun Zhou" <yun.zhou@windriver.com>

---
diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61..38016d5d6 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -959,6 +959,7 @@ static int lmLogSync(struct jfs_log * log, int hard_sync)
 	 * reset syncpt = sync
 	 */
 	if (log->sync != log->syncpt) {
+		memset(&lrd, 0, sizeof(lrd));
 		lrd.logtid = 0;
 		lrd.backchain = 0;
 		lrd.type = cpu_to_le16(LOG_SYNCPT);
@@ -1356,6 +1357,7 @@ int lmLogInit(struct jfs_log * log)
 		 * (to write log superblock update), but do not release to
 		 * freelist;
 		 */
+		memset(&lrd, 0, sizeof(lrd));
 		lrd.logtid = 0;
 		lrd.backchain = 0;
 		lrd.type = cpu_to_le16(LOG_SYNCPT);
@@ -1643,6 +1645,7 @@ int lmLogShutdown(struct jfs_log * log)
 	 * write the last SYNCPT record with syncpoint = 0
 	 * (i.e., log redo up to HERE !)
 	 */
+	memset(&lrd, 0, sizeof(lrd));
 	lrd.logtid = 0;
 	lrd.backchain = 0;
 	lrd.type = cpu_to_le16(LOG_SYNCPT);
@@ -2427,6 +2430,7 @@ int lmLogFormat(struct jfs_log *log, s64 logAddress, int logSize)
 	lp->h.eor = lp->t.eor = cpu_to_le16(LOGPHDRSIZE + LOGRDSIZE);
 
 	lrd_ptr = (struct lrd *) &lp->data;
+	memset(lrd_ptr, 0, sizeof(*lrd_ptr));
 	lrd_ptr->logtid = 0;
 	lrd_ptr->backchain = 0;
 	lrd_ptr->type = cpu_to_le16(LOG_SYNCPT);
diff --git a/fs/jfs/jfs_mount.c b/fs/jfs/jfs_mount.c
index dac822f15..3887102c7 100644
--- a/fs/jfs/jfs_mount.c
+++ b/fs/jfs/jfs_mount.c
@@ -491,6 +491,7 @@ static int logMOUNT(struct super_block *sb)
 	struct jfs_log *log = JFS_SBI(sb)->log;
 	struct lrd lrd;
 
+	memset(&lrd, 0, sizeof(lrd));
 	lrd.logtid = 0;
 	lrd.backchain = 0;
 	lrd.type = cpu_to_le16(LOG_MOUNT);
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb0c..e4e7cfd11 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -1164,6 +1164,7 @@ int txCommit(tid_t tid,		/* transaction identifier */
 
 	/* initialize log record descriptor in commit */
 	lrd = &cd.lrd;
+	memset(lrd, 0, sizeof(*lrd));
 	lrd->logtid = cpu_to_le32(tblk->logtid);
 	lrd->backchain = 0;
 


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
