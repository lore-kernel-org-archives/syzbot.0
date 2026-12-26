Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327574;
	b=mACepEaUk7pxvlWFfKpFbcRVRwF5f//6J7N2kCx0SerywWrHi36sMqr1rUg45ZJI7RnE
	 pJbn3AwLDZ+4v8DhNMU4q/flG+wgPAzFmlyTB46TK9tXywMBqOmE6j18XPrg/gKJM92Ii
	 D0rrCg27pPAoMwali0tZWabgRJJLs+Aurmxi8dtk8TGDAlbxZlurV4HLQr7K36Z3yAGHX
	 PoR1l1Ut8Eo+M1rQ1GYi1+rrmcqecP9IvujCZhPfEsJkYcoZSRa2/W2ntsKdRdD7nmp0Y
	 jteZx1TDSQJW/nh+to5XwgYcb3IkaKYkx1zcQJOj9VAOASew5TyIzdXuheTY2Jpwz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=EZLRqp3CkCPeAWX4DDi8haBtOVMIrsU0clTE9/XiKE4=;
	b=Rrq1B2h5Oy07Nri00N4SNddWtu0tr6BznkZa22SGB6e2Vjhqnpb7LY9p3xmXP+VwJMdw
	 rAOxo9tvsnEODlh+AjQUWbkohmJCnTdLn8WsKtS+GFWyJF12vaZkq+iAiqpDIEIsW1g6x
	 /vxGJABN/BmgX3eRqXiap+QCE0qtjiAeAs/x96738R/cGhIODp2Qw3FLSuWn+qaldOa7n
	 Kf+j4bgHMRhWiUKm/1s3CTRJnGL+d/U/zeuPQm7YzUvc1agAmd6Gg6OW5RqE076u2+3N8
	 ztSfaNfyYOX3kdoqOVIuco8Lg2Dk3jDf/3Z/hvcQifAkbsWpikHIZwcOfW1dsQ4kZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4HZUpSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DF5D6606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 23:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4HZUpSh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 553D81F000D9;
	Sat, 26 Dec 2026 23:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327574;
	bh=EZLRqp3CkCPeAWX4DDi8haBtOVMIrsU0clTE9/XiKE4=;
	h=From:To:Cc:Subject:Date;
	b=Q4HZUpShd9JfSOpSMblApNiioAetxBB5BtPkEdm0uoJAbixG0IkKe0jUW+PzIE038
	 E3TsmArjprVCITEKGk51GVxOJcv5loz8pp5/rf80jHbssbGu8hkrB7Ivmyk5SX/2iF
	 gA5ZbUusuNDsLk8a6s3Kku6riOOQzf5wbgugl/KgA+rRwwsW6XHElFrGLflbZMWQO0
	 8RWS6VWclnm6x9cQELTa1ArGvhLy5dM/PFzN+6tqwbLV6GK0UzEot3yRzWLm9haA7Z
	 873IyslpBD4Q1es8oyF65sVh9KyZuxbKq0aoXVioIq5fgnec1TGRxX4p09z850OSOa
	 n3ALFGFQIuJtQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] hfs: validate next CNID bounds to avoid BUG() in hfs_write_inode()
Message-ID: <c9ae0d07-363c-4be5-a5f1-e0b8a7a38504@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 23:26:14 +0000 (UTC)

On a corrupted HFS volume whose MDB drNxtCNID is less than
HFS_FIRSTUSER_CNID (16), mounting succeeds read-write because
is_hfs_cnid_counts_valid() only checks the upper bound against U32_MAX, and
hfs_reconfigure() does not call it when remounting read-write. When a new
file or directory is created, hfs_new_inode() assigns that reserved CNID to
inode->i_ino without checking the lower bound. If the assigned CNID is not
HFS_ROOT_CNID, HFS_EXT_CNID, or HFS_CAT_CNID (for example, 0), writeback
later enters the default branch in hfs_write_inode() and crashes with
"kernel BUG at fs/hfs/inode.c:490!".

Validate the lower bound in is_hfs_cnid_counts_valid() by marking the
volume corrupted when next_id is less than HFS_FIRSTUSER_CNID or greater
than U32_MAX, so hfs_mdb_get() mounts such volumes read-only. Also call
is_hfs_cnid_counts_valid() in hfs_reconfigure() when remounting read-write
so SB_RDONLY cannot be cleared for a volume with an out-of-range next CNID.
In hfs_new_inode(), replace atomic64_inc_return() with rollback with an
atomic64_try_cmpxchg() loop that only advances HFS_SB(sb)->next_id when it
is at least HFS_FIRSTUSER_CNID and less than U32_MAX, returning -ERANGE
otherwise; this prevents assigning reserved CNIDs and avoids transiently
advancing a reserved counter across HFS_FIRSTUSER_CNID under concurrent
creation. In hfs_write_inode(), replace BUG() in the default branch for
unexpected reserved CNIDs with pr_err_ratelimited() and return -EIO instead
of crashing the kernel.

Additionally, initialize HFS_I(inode)->flags and HFS_I(inode)->rsrc_inode
before the CNID allocation in hfs_new_inode() so failing via out_discard
does not expose uninitialized fields to hfs_evict_inode(). In
fs/hfs/catalog.c, widen CNID arithmetic to s64 in
hfs_set_next_unused_CNID() and hfs_correct_next_unused_CNID() and clamp the
updated next ID to [HFS_FIRSTUSER_CNID, U32_MAX] to prevent 32-bit
wrap-around to 0 when encountering U32_MAX.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f03f7fb4b26088ca7b7c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f03f7fb4b26088ca7b7c
Link: https://syzkaller.appspot.com/ai_job?id=67f9fc27-4638-473e-aa32-9f763fcfb9a8
To: "Yangtao Li" <frank.li@vivo.com>
To: "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>
To: <linux-fsdevel@vger.kernel.org>
To: "Viacheslav Dubeyko" <slava@dubeyko.com>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>

---
diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
index 490c5e130..31047dd6e 100644
--- a/fs/hfs/catalog.c
+++ b/fs/hfs/catalog.c
@@ -12,6 +12,8 @@
  *     re-shamelessly stolen Copyright (C) 1997 Linus Torvalds
  */
 
+#include <linux/minmax.h>
+
 #include "hfs_fs.h"
 #include "btree.h"
 
@@ -254,13 +256,11 @@ static inline
 void hfs_set_next_unused_CNID(struct super_block *sb,
 				u32 deleted_cnid, u32 found_cnid)
 {
-	if (found_cnid < HFS_FIRSTUSER_CNID) {
-		atomic64_cmpxchg(&HFS_SB(sb)->next_id,
-				 deleted_cnid + 1, HFS_FIRSTUSER_CNID);
-	} else {
-		atomic64_cmpxchg(&HFS_SB(sb)->next_id,
-				 deleted_cnid + 1, found_cnid + 1);
-	}
+	s64 new_next_id = clamp_t(s64, (s64)found_cnid + 1,
+				  HFS_FIRSTUSER_CNID, U32_MAX);
+
+	atomic64_cmpxchg(&HFS_SB(sb)->next_id,
+			 (s64)deleted_cnid + 1, new_next_id);
 }
 
 /*
@@ -280,7 +280,7 @@ int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
 	hfs_dbg("cnid %u, next_id %lld\n",
 		cnid, atomic64_read(&HFS_SB(sb)->next_id));
 
-	if ((cnid + 1) < atomic64_read(&HFS_SB(sb)->next_id)) {
+	if ((s64)cnid + 1 < atomic64_read(&HFS_SB(sb)->next_id)) {
 		/* next ID should be unchanged */
 		return 0;
 	}
diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67..abe7b0a9a 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -203,22 +203,29 @@ struct inode *hfs_new_inode(struct inode *dir, const struct qstr *name, umode_t
 
 	err = -ERANGE;
 
+	HFS_I(inode)->flags = 0;
+	HFS_I(inode)->rsrc_inode = NULL;
 	mutex_init(&HFS_I(inode)->extents_lock);
 	hfs_cat_build_key(sb, (btree_key *)&HFS_I(inode)->cat_key, dir->i_ino, name);
-	next_id = atomic64_inc_return(&HFS_SB(sb)->next_id);
-	if (next_id > U32_MAX) {
-		atomic64_dec(&HFS_SB(sb)->next_id);
-		pr_err("cannot create new inode: next CNID exceeds limit\n");
-		goto out_discard;
-	}
-	inode->i_ino = (u32)next_id - 1;
+	next_id = atomic64_read(&HFS_SB(sb)->next_id);
+	do {
+		if (unlikely(next_id < HFS_FIRSTUSER_CNID)) {
+			pr_err("cannot create new inode: next CNID %lld is reserved\n",
+			       next_id);
+			goto out_discard;
+		}
+		if (unlikely(next_id >= U32_MAX)) {
+			pr_err("cannot create new inode: next CNID exceeds limit\n");
+			goto out_discard;
+		}
+	} while (!atomic64_try_cmpxchg(&HFS_SB(sb)->next_id, &next_id,
+				       next_id + 1));
+	inode->i_ino = (u32)next_id;
 	inode->i_mode = mode;
 	inode->i_uid = current_fsuid();
 	inode->i_gid = current_fsgid();
 	set_nlink(inode, 1);
 	simple_inode_init_ts(inode);
-	HFS_I(inode)->flags = 0;
-	HFS_I(inode)->rsrc_inode = NULL;
 	HFS_I(inode)->fs_blocks = 0;
 	HFS_I(inode)->tz_secondswest = sys_tz.tz_minuteswest * 60;
 	if (S_ISDIR(mode)) {
@@ -487,7 +494,8 @@ int hfs_write_inode(struct inode *inode, struct writeback_control *wbc)
 			hfs_btree_write(HFS_SB(inode->i_sb)->cat_tree);
 			return 0;
 		default:
-			BUG();
+			pr_err_ratelimited("unexpected reserved CNID %llu during writeback, running fsck.hfs is recommended.\n",
+					   inode->i_ino);
 			return -EIO;
 		}
 	}
diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
index 277de712f..dc0125cd1 100644
--- a/fs/hfs/mdb.c
+++ b/fs/hfs/mdb.c
@@ -67,10 +67,11 @@ static int hfs_get_last_session(struct super_block *sb,
 bool is_hfs_cnid_counts_valid(struct super_block *sb)
 {
 	struct hfs_sb_info *sbi = HFS_SB(sb);
+	s64 next_id = atomic64_read(&sbi->next_id);
 	bool corrupted = false;
 
-	if (unlikely(atomic64_read(&sbi->next_id) > U32_MAX)) {
-		pr_warn("next CNID exceeds limit\n");
+	if (unlikely(next_id < HFS_FIRSTUSER_CNID || next_id > U32_MAX)) {
+		pr_warn("next CNID %lld out of valid range\n", next_id);
 		corrupted = true;
 	}
 	if (unlikely(atomic64_read(&sbi->file_count) > U32_MAX)) {
diff --git a/fs/hfs/super.c b/fs/hfs/super.c
index 5e6d66ff4..7ec6e71a3 100644
--- a/fs/hfs/super.c
+++ b/fs/hfs/super.c
@@ -139,6 +139,10 @@ static int hfs_reconfigure(struct fs_context *fc)
 			pr_warn("filesystem is marked locked, leaving read-only.\n");
 			sb->s_flags |= SB_RDONLY;
 			fc->sb_flags |= SB_RDONLY;
+		} else if (!is_hfs_cnid_counts_valid(sb)) {
+			pr_warn("filesystem possibly corrupted, running fsck.hfs is recommended. Leaving read-only.\n");
+			sb->s_flags |= SB_RDONLY;
+			fc->sb_flags |= SB_RDONLY;
 		}
 	}
 	return 0;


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
