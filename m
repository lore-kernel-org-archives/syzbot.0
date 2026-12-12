Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081320;
	b=u24VsXA+y4VbImDtnXhh0wXpQ2MkvYE2v9fPlxARZUapaGlE4DHL3y+EDQDqIEARyuus
	 HTGv6pGAhRlWImqTpA84vtmqbKPog9X5ERTc3WW2DstYqt4ln/ix4PUjgUV3BvbsztMF6
	 vtyoA8rgAwV1h2IK5HaQ1CoYlaTca9uTNOM19rrosJskS56iq74gEtr1DJxFKyEBLdJWW
	 4r4Pz5B6B7/1AQPtqAEwmHl4PzvrcihHBAK9wNPzi4B+6C66BMBgQI1T4CGg+2t+mIuZl
	 0TU6wsQdYiGXt4tFn7UUT4rO/DD8RceRQ28DUgA0LtszBU1fqZ5C1TLSmOQ3zrzfNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=ED+Hp2sqX5ol4MG2+U3wyzNrkX9d9HQDCcX+UuJYCO0=;
	b=QOdyyFK/+98yuLF8CTdgFpjojd45VeG2+Zner6beam1mfyZGxgOp0ZWLRYYEx74b9JGL
	 RFXnV4snbQtQXSHDUsZiLC6ho003IsFp+2Hm1i7saVOZvkKjPQLqzGKih/btUwfMEIsJ9
	 Tr9u6xf3ZIhAKvQMH40t6egtWiVDCtU8O3AjmjB0v/tZOMnhRlcC2Ag2c7iY9RNYd1g7f
	 yahENaXUORSCDlpbv1RSbP+y3fr+RJoPsosVpfGIHiM8obCHTGcMlEys5NblBwHOog1F8
	 Oj2cR+CWqYgxdQ7lxEREHlUaTauEvYN9rGYY7UsUu7cFTe3LdWF7Yx+sUDRZhvoCoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPz0RGXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3FE54606A31A
	for <syzbot@lists.linux.dev>; Sat, 12 Dec 2026 13:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPz0RGXl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BB83A1F00936;
	Sat, 12 Dec 2026 13:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081319;
	bh=ED+Hp2sqX5ol4MG2+U3wyzNrkX9d9HQDCcX+UuJYCO0=;
	h=From:To:Cc:Subject:Date;
	b=aPz0RGXlKEDKZ7nD2J/5DFXziHa4ID+x9CrZPczlxgfAYh5I5mm4o2EKLSE1kokzL
	 kLOZxlGhfHBgUPjisoDNDo9bp+hY9EfF7riTBKGFfO4fh15lMkWHrB923ADbsNyI6V
	 Fb64ZI3qXegGL1bCDpTnVX7zuQjoNV3RrR19I0ZQ1laTu2cZTP5kIfKL1FYlBcjZld
	 j8uFyXx/EwRbrsOcjxSUx0mED3KERSQbyh2oTBxCB0w88y14wMcOplwx/W6xi/z816
	 1iH0iVc6EAnWbW5SES4jqxbuB37wwELc2o0qejcpvblgfInM6Pv5m05y7rrw8pRsYT
	 JfsGvr6As0WPg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] 9p: instantiate target dentry in v9fs_vfs_link()
Message-ID: <51afa3ac-24c3-43a0-9ed4-1993635fe9c6@mail.kernel.org>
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
Date: Sat, 12 Dec 2026 13:15:19 +0000 (UTC)

For 9p2000.u mounts, v9fs_vfs_link() creates hardlinks by calling
v9fs_vfs_mkspecial() with P9_DMLINK, which delegates to v9fs_create(). When
P9_DMLINK is set, v9fs_create() intentionally skips allocating a new inode
and calling d_instantiate() so the hardlink shares the existing inode.
However, v9fs_vfs_link() never instantiates the target dentry with
d_inode(old_dentry) afterwards, returning 0 while leaving dentry->d_inode
as NULL. When a 9p2000.u mount with cache=none is used as an overlayfs
upper filesystem, ovl_dentry_remote() returns false because
v9fs_dentry_operations lacks revalidate callbacks, allowing overlayfs to
mount it. Creating a shared whiteout hardlink during unlink() then runs
through ovl_create_temp() and ovl_create_real(), triggering
WARN_ON(!newdentry->d_inode) after ovl_do_link() returns 0 with an
uninstantiated dentry.

In v9fs_vfs_link(), take an inode reference on d_inode(old_dentry) with
ihold() and bind it to the target dentry via d_instantiate() when
v9fs_vfs_mkspecial() succeeds. Performing this after v9fs_refresh_inode()
and v9fs_invalidate_inode_attr() satisfies the VFS .link postcondition,
matches v9fs_vfs_link_dotl(), and ensures refreshed inode attributes are
visible before the dentry becomes positive.

Fixes: b6054793069b ("fs/9p: We should not allocate a new inode when creating hardlines.")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+4dd4e786972dd506f956@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4dd4e786972dd506f956
Link: https://syzkaller.appspot.com/ai_job?id=506c55ed-5def-4d61-aa37-ec64389c7ff5
To: "Dominique Martinet" <asmadeus@codewreck.org>
To: "Eric Van Hensbergen" <ericvh@kernel.org>
To: "Latchesar Ionkov" <lucho@ionkov.net>
To: <v9fs@lists.linux.dev>
To: "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>
Cc: "Christian Schoenebeck" <linux_oss@crudebyte.com>

---
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 737764169..78ac75cfd 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1310,6 +1310,8 @@ v9fs_vfs_link(struct dentry *old_dentry, struct inode *dir,
 	if (!retval) {
 		v9fs_refresh_inode(oldfid, d_inode(old_dentry));
 		v9fs_invalidate_inode_attr(dir);
+		ihold(d_inode(old_dentry));
+		d_instantiate(dentry, d_inode(old_dentry));
 	}
 	p9_fid_put(oldfid);
 	return retval;


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
