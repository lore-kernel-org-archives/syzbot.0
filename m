Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026715;
	b=1e/p18pTjqHx85J4+agqeMUsN6XPxUWjbDZQhUvhvEmGAu8Ei/IOrzTIxesnc47st68S
	 MRuDvV4zSF34p4/kSyCxIyFnWzftZwGV9ve9EhiEkSV5Okeu/g1sye9fN356Gv+tjKdOr
	 g1cbN6hXcLQVnxEjXke3lCEYS9bcHbp8IKsiJgyJ9asHGcvIEUSc63wy+fn9ajn7k9tWO
	 IvASE31CrZX4DmKXQ9ifo/F4O0vVW1vhwGrrAj0WEGZtYt4vNj68w7mW9budgPGTlBqqR
	 Nk1T754QOVOWEFNUJbf6ndjL7VKgnLrYzJ5c5iUxG3fOsk+//1yanZSRlKyQQRsjjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=X6wwvDelNd2HojmkEe/mUKyw9RXHyg7pdoTgIRc+9Y4=;
	b=IEea9toQCMZ5eP6rsgNH52ms70LsdGRHel2jlRqivOmMYCngoNs9GHdS9m/8g+V4eUjz
	 0c8OJ0QEr31R+ahU0Kbt0ytlAAiO8/4xq89GiaCj2eyL98mMA/4mq7f1HfAh/RVJhHtWZ
	 FQ8nts5TfsDgbXMtySfuYbxSdXsqgIqYLNyj/j0BOABfA2JucHly5+0pP3IWExAoN1RbO
	 RaQknMyFCQmMUS1lR40s08dz7lDPy/elOxCIumvXTRQcsLNRgO1kV0zEK8AhgLqgvy+4E
	 GPOluEBcKE6P/zxQ4A719+bxBuq9womHa+cvmk2TcbNFt23jrbqHFfvdh3X4rDy9alw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PkyrV/Ud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 85BFF606A31A
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 11:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkyrV/Ud
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3F7451F000DA;
	Wed, 23 Dec 2026 11:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026715;
	bh=X6wwvDelNd2HojmkEe/mUKyw9RXHyg7pdoTgIRc+9Y4=;
	h=From:To:Cc:Subject:Date;
	b=PkyrV/Ud3i4weEGtFKGUmRLIKeH8Eh5DVjqnXXmZKHd2UDGcRXYvQqE+GedchYQn0
	 ZNqSdvyf/hwjgr8q67mUYiB9s5bM3cDMTh9W39y9WekUBJUF0pW1yr2+8Wx9Wj6QWk
	 PDB+Zil4TX8mHKEy6vRp4zXFgXbllb3/ddEIHO/P31yHZLsFsuzLfqehoQl7pMZ8tA
	 5HhjzsabLnV6y+pw38+EVyywrqEqYtknMZNF1v5f+vNhnUU4fPq8GiD40DHn6zbNEO
	 lm46yfnUZ3HvUS6kUbURUXioB0OclF/MRFu8qmO400Tx8XiGbbeccvP85hM5/isLkU
	 v9vD2NFRM3E3A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] nilfs2: fix GC inode leak on -EROFS in nilfs_clean_segments()
Message-ID: <a948dfc0-cade-4b1a-9c23-cda2d0edb75c@mail.kernel.org>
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
Date: Wed, 23 Dec 2026 11:51:55 +0000 (UTC)

When nilfs_clean_segments() moves GC inodes from nilfs->ns_gc_inodes to
sci->sc_gc_inodes and later aborts on -EROFS (for example, after a
filesystem error remounts the filesystem read-only), any unwritten GC
inodes remain stranded on sci->sc_gc_inodes.
nilfs_remove_written_gcinodes() only removes inodes with NILFS_I_UPDATED
set, nilfs_remove_all_gcinodes() in nilfs_ioctl_clean_segments() only
drains nilfs->ns_gc_inodes, and nilfs_segctor_destroy() frees sci without
disposing sci->sc_gc_inodes. The leaked GC inodes and their associated
B-tree node cache inodes stay on sb->s_inodes with non-zero reference
counts, causing generic_shutdown_super() to report "VFS: Busy inodes after
unmount" and trigger a kernel BUG at fs/super.c:733 on unmount.

Add an out_restore label before out_unlock in nilfs_clean_segments() and
redirect the -EROFS abort to it. Under nilfs_transaction_lock(),
out_restore splices any remaining entries on sci->sc_gc_inodes back onto
nilfs->ns_gc_inodes and clears sci->sc_freesegs and sci->sc_nfreesegs
before falling through to out_unlock. Earlier error paths before sci is
populated still jump directly to out_unlock, and the normal completion path
reaches out_restore after nilfs_discard_segments(). Because its sole
caller, nilfs_ioctl_clean_segments(), unconditionally calls
nilfs_remove_all_gcinodes() afterwards, the restored GC inodes have their
pages truncated, B-tree node caches cleared, and references dropped.

In addition, switch nilfs_remove_written_gcinodes() from test_bit() to
test_and_clear_bit() for NILFS_I_UPDATED, matching
nilfs_segctor_drop_written_files(), so written GC inodes remaining in the
inode cache do not carry a stale flag into a later GC pass. Also add
WARN_ON(!list_empty(&sci->sc_gc_inodes)) in nilfs_segctor_destroy()
alongside the existing assertions for sc_segbufs and sc_write_logs.

Fixes: ce5a5ad1a833 ("nilfs2: fix infinite loop in nilfs_clean_segments()")

Fixes: ce5a5ad1a833 ("nilfs2: fix infinite loop in nilfs_clean_segments()")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+6508730ec3fb731306df@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6508730ec3fb731306df
Link: https://syzkaller.appspot.com/ai_job?id=d55bbd1e-a12b-48d4-bd2b-960552e38e2a
To: "Ryusuke Konishi" <konishi.ryusuke@gmail.com>
To: <linux-nilfs@vger.kernel.org>
To: "Viacheslav Dubeyko" <slava@dubeyko.com>
To: "Joshua Crofts" <joshua.crofts1@gmail.com>

---
diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
index af0c35604..2adbdb01d 100644
--- a/fs/nilfs2/segment.c
+++ b/fs/nilfs2/segment.c
@@ -2502,7 +2502,7 @@ nilfs_remove_written_gcinodes(struct the_nilfs *nilfs, struct list_head *head)
 	struct nilfs_inode_info *ii, *n;
 
 	list_for_each_entry_safe(ii, n, head, i_dirty) {
-		if (!test_bit(NILFS_I_UPDATED, &ii->i_state))
+		if (!test_and_clear_bit(NILFS_I_UPDATED, &ii->i_state))
 			continue;
 		list_del_init(&ii->i_dirty);
 		truncate_inode_pages(&ii->vfs_inode.i_data, 0);
@@ -2569,7 +2569,7 @@ int nilfs_clean_segments(struct super_block *sb, struct nilfs_argv *argv,
 		nilfs_warn(sb, "error %d cleaning segments", err);
 
 		if (unlikely(err == -EROFS))
-			goto out_unlock;
+			goto out_restore;
 
 		set_current_state(TASK_INTERRUPTIBLE);
 		schedule_timeout(sci->sc_interval);
@@ -2585,9 +2585,11 @@ int nilfs_clean_segments(struct super_block *sb, struct nilfs_argv *argv,
 		}
 	}
 
- out_unlock:
+ out_restore:
+	list_splice_tail_init(&sci->sc_gc_inodes, &nilfs->ns_gc_inodes);
 	sci->sc_freesegs = NULL;
 	sci->sc_nfreesegs = 0;
+ out_unlock:
 	nilfs_mdt_clear_shadow_map(nilfs->ns_dat);
  bail_unlock:
 	nilfs_transaction_unlock(sb);
@@ -2840,6 +2842,7 @@ static void nilfs_segctor_destroy(struct nilfs_sc_info *sci)
 
 	WARN_ON(!list_empty(&sci->sc_segbufs));
 	WARN_ON(!list_empty(&sci->sc_write_logs));
+	WARN_ON(!list_empty(&sci->sc_gc_inodes));
 
 	nilfs_put_root(sci->sc_root);
 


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
