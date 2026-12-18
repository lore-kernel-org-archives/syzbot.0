Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598020;
	b=DMFnCnkyGPaYoSRto55Y1thB9+Vk7jT+JAJtLp89LhOTd7SUdV7PNEpbF5fHfXX+7zCZ
	 j385w4ufaGQbmJjy/bQ0wt+dEH7Ib3LWTjHPdVKaEHGXVt8EqhEC5cvn109/CWgABq+r+
	 lvSOBSqa1B+mMVJ4R+Q70r3Jr701NPhwPGM4YnRnRO4ujKzhy+93n3HTkBonRm8Lc+6po
	 hweuYiT2/3Iis6aPc1p0tTGCodqvwMfbzifX4HpqGijewgiPzv6nj+KHcbPu1qI41vPkM
	 XeMUI3GLyFOfZZDaMPbeJJzsIi4ByoCOMEmRLQ0bkuE9ZFdaOXwR4jICvy8AR7k5reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=fQrT0ko+MPXh8Np/n7eBAAbtaXebQV08OLyrMX0Xz7g=;
	b=wnp1yK/qcbih9glLY+1HH1NSFAHgYkaBsEGTl8W1QeyECliGkYk5oVg9rDPYjxm+6N0w
	 Z7cexoRWhH+RQOO5Y814Mk2VsAtWQr9+3uV7tz9KvPHXyurl+b2ZBvTPPRrsthWSfe7Tq
	 nGyfEEFfVQWBrLVyT6MBQzJE6vqdyx/vVKMiflHpC8Xt77MRnI6dQs7TPzDMpssSIVWTK
	 3YfiYCbohN7uJW9pYb6IyzLXIw4kc7mAH3p+JsdzqguKCGMiG5NTBsKDlEEqQzFTUSLgt
	 sVq2KcHOft1SNoJmsY/tZq97MPBFwUEDgZL8aFPS2UApaGI0umsXL5/V92KTM9HvQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS2NuQP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D2F08606A688
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 12:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS2NuQP2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9C89E1F000E4;
	Fri, 18 Dec 2026 12:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598020;
	bh=fQrT0ko+MPXh8Np/n7eBAAbtaXebQV08OLyrMX0Xz7g=;
	h=From:To:Cc:Subject:Date;
	b=jS2NuQP2WCFYTVkONffI0/4UBmWJtKifS8TBVnu0uutSJ1Qw+++X76HFeEUEDf63U
	 K95Ry207F2A+GwkhYjTFeVJSRBBtA9VYeE/0dp7d2ltE1SBHzg4JVSrmrgvlxxfna6
	 xF66M42EOo9j0mC/UaB2+pX7o4aThzBoA+uA4O+3yLTiYPtwLUbYQMtiP8cRJlv68g
	 CpEUumQeLxDsUEh4FydUZgtFL36JJN4vcZb+QCGytsYURisYTVuiesPt07a7Eq0l2s
	 +HUfDIiGOpClBU+KtbXmK1E0VG8wOTtMpBJPmPRYOK2Kj5jswXskdT3k593u7W4mGP
	 oPfvRk93zu01w==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] fhandle: validate dentry connectedness without warning
Message-ID: <cc82c117-3054-479a-b44b-ec6fd716430d@mail.kernel.org>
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
Date: Fri, 18 Dec 2026 12:47:00 +0000 (UTC)

do_sys_name_to_handle() hits a WARN_ON(path->dentry->d_flags &
DCACHE_DISCONNECTED) when name_to_handle_at() is called with
AT_HANDLE_CONNECTABLE. Commit c374196b2b9f ("fs: name_to_handle_at()
support for "explicit connectable" file handles") disallowed combining
AT_HANDLE_CONNECTABLE with AT_EMPTY_PATH under the assumption that path
lookup would never return a dentry with DCACHE_DISCONNECTED set. That
assumption is false for two reasons: connected dentries can retain or
inherit DCACHE_DISCONNECTED (such as when d_splice_alias_ops() moves a
disconnected alias into place via __d_move() before clear_disconnected()
runs, or when __d_alloc_parallel() propagates DCACHE_DISCONNECTED downward
to child dentries while clear_disconnected() only clears it upward), and
genuinely disconnected dentries can still be reached via path lookup
without AT_EMPTY_PATH (such as through /proc/self/fd/ magic symlinks or
cloned bind-mounts of open_by_handle_at() file descriptors).

Remove the WARN_ON() from do_sys_name_to_handle() and introduce
exportfs_can_encode_dentry() to check whether a dentry can be encoded with
the requested flags. WARN_ON() must not be used for conditions that can
legitimately happen; pr_err() should be used instead if logging is
necessary, while here returning -EINVAL silently is appropriate. Simply
rejecting DCACHE_DISCONNECTED would spuriously fail valid connected paths
that still carry the flag, whereas removing the check altogether would
allow IS_ROOT non-directory dentries into exportfs_encode_fh(), where
dget_parent() would pass the non-directory inode itself as the parent to
exportfs_encode_inode_fh().

When EXPORT_FH_CONNECTABLE is set, exportfs_can_encode_dentry() rejects
non-directory root dentries (!d_is_dir(dentry) && IS_ROOT(dentry)) and
verifies actual tree connectedness via dentry_connected(), which is updated
to use READ_ONCE() on d_flags with a lockless fast path when
DCACHE_DISCONNECTED is unset. Calling exportfs_can_encode_dentry() in both
do_sys_name_to_handle() and exportfs_encode_fh() ensures unencodable
dentries are rejected with -EINVAL across all callers while allowing
connected dentries that still carry DCACHE_DISCONNECTED to succeed.

Fixes: c374196b2b9f ("fs: name_to_handle_at() support for "explicit connectable" file handles")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+3b1dca065d7c06037b00@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3b1dca065d7c06037b00
Link: https://syzkaller.appspot.com/ai_job?id=25ad0a44-33d6-4186-bcef-a1139b1f7e9d
To: "Amir Goldstein" <amir73il@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>
To: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
To: <linux-fsdevel@vger.kernel.org>
To: <linux-nfs@vger.kernel.org>
To: "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>

---
diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index b5768f94f..eaf514507 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -72,8 +72,11 @@ find_acceptable_alias(struct dentry *result,
 
 static bool dentry_connected(struct dentry *dentry)
 {
+	if (!(READ_ONCE(dentry->d_flags) & DCACHE_DISCONNECTED))
+		return true;
+
 	dget(dentry);
-	while (dentry->d_flags & DCACHE_DISCONNECTED) {
+	while (READ_ONCE(dentry->d_flags) & DCACHE_DISCONNECTED) {
 		struct dentry *parent = dget_parent(dentry);
 
 		dput(dentry);
@@ -406,6 +409,29 @@ int exportfs_encode_inode_fh(struct inode *inode, struct fid *fid,
 }
 EXPORT_SYMBOL_GPL(exportfs_encode_inode_fh);
 
+/**
+ * exportfs_can_encode_dentry - check whether a dentry can be encoded
+ * @dentry:   the object to check
+ * @fh_flags: properties of the requested file handle
+ *
+ * Returns true if a file handle with @fh_flags can be encoded for @dentry.
+ */
+bool exportfs_can_encode_dentry(struct dentry *dentry, int fh_flags)
+{
+	if (!(fh_flags & EXPORT_FH_CONNECTABLE))
+		return true;
+
+	/*
+	 * A connectable file handle requires a connected dentry, and for
+	 * non-directories it also requires a parent directory.
+	 */
+	if (!d_is_dir(dentry) && IS_ROOT(dentry))
+		return false;
+
+	return dentry_connected(dentry);
+}
+EXPORT_SYMBOL_GPL(exportfs_can_encode_dentry);
+
 /**
  * exportfs_encode_fh - encode a file handle from dentry
  * @dentry:  the object to encode
@@ -422,6 +448,9 @@ int exportfs_encode_fh(struct dentry *dentry, struct fid *fid, int *max_len,
 	struct dentry *p = NULL;
 	struct inode *inode = dentry->d_inode, *parent = NULL;
 
+	if (!exportfs_can_encode_dentry(dentry, flags))
+		return -EINVAL;
+
 	if ((flags & EXPORT_FH_CONNECTABLE) && !S_ISDIR(inode->i_mode)) {
 		p = dget_parent(dentry);
 		/*
diff --git a/fs/fhandle.c b/fs/fhandle.c
index 0af3f557e..a91012e62 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -33,11 +33,10 @@ static long do_sys_name_to_handle(const struct path *path,
 		return -EOPNOTSUPP;
 
 	/*
-	 * A request to encode a connectable handle for a disconnected dentry
-	 * is unexpected since AT_EMPTY_PATH is not allowed.
+	 * A connectable handle requires a connected dentry, and a parent
+	 * directory for non-directories.
 	 */
-	if (fh_flags & EXPORT_FH_CONNECTABLE &&
-	    WARN_ON(path->dentry->d_flags & DCACHE_DISCONNECTED))
+	if (!exportfs_can_encode_dentry(path->dentry, fh_flags))
 		return -EINVAL;
 
 	if (copy_from_user(&f_handle, ufh, sizeof(struct file_handle)))
diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index c835bc64f..e3d1e50b4 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -318,6 +318,7 @@ extern int exportfs_encode_inode_fh(struct inode *inode, struct fid *fid,
 				    int flags);
 extern int exportfs_encode_fh(struct dentry *dentry, struct fid *fid,
 			      int *max_len, int flags);
+extern bool exportfs_can_encode_dentry(struct dentry *dentry, int fh_flags);
 
 static inline bool exportfs_can_encode_fid(const struct export_operations *nop)
 {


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
