Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424384;
	b=0AdmwU+aS32dRUm6JQacGEfSGtvewMprlSn1jcbeRY0Vq5Bw+a4OkznH1VUZ9QNTMjX1
	 e2jO+9NN60Nzdn3CGisaWMq5vrmrEUmi5oLTQZH8U/q7X8D1ph/Z0Eux0tcIL4DNpPp9q
	 4gJWPjsNGF0VeQONQvmWQwHXbMcbjIwQ4YNzWV+mAG25xxY67q3nTOdVlmeuY64j7xeXY
	 OHwqWOkf0/o3EAhn7qRwa3QDsO0W8qcE6Hw20y2mUl9xH5tl5yVou99Vr6T8jTKBMZnjP
	 0Duo/5B7nWCYaYHdEv/Fu6ct9S1FF32C+aq1N+p8P4vq8lMuepZtu9OyS9nhgAhDoeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Ubl8AWgalEZBxgfwe/S9LvquzGG083Vd4WKwxklUTfY=;
	b=AvTUP6e9TF+mdJCT75Dx+2aqftfZWR5cD5/HDKumRbMWMtiuU/EIZ+J24PQgrg8kaKHl
	 JjBv7QX5mR9NquwoWUEVGXzxj091scqN5jyj05Fpx8Nskbr2ynWfiX6zOIE+/C9aa1Vp3
	 rhaRmAq0FKOyqageKKMuMrWMYV+VwMVSn+WErNkKkBEzUoLArXbUNgpbHcSUoaeVmhwvD
	 NrC311S26TySDfeRwzHK1By3uB8K4z6HoWaPpGdyUlgMG48Q4rFH0ntkQMO9FOM2fsVOl
	 koyHS8Kc5ixd9+Sw96YlIm9HUz3zAGoBJoZIV6djqYTCJ0H46nYY6jNx/yAKTO3rx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2sDTLaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D8EA0606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 02:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2sDTLaO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 50C3A1F000D9;
	Mon, 28 Dec 2026 02:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798424384;
	bh=Ubl8AWgalEZBxgfwe/S9LvquzGG083Vd4WKwxklUTfY=;
	h=From:To:Cc:Subject:Date;
	b=P2sDTLaORlr44h6yo4IMb9miWxSkw88GRl4AI671uL8COQ7swD6Z9Sj9KXfkEy55y
	 g7QxBKb4x9jxoDGVlxbXbQQJSN8q19zi0CvXUBWGTmsQo7Mo1isqPmLnuj6OFL/2H5
	 kzi62EJSOFtnOFjnGIsCJpBkE1QMnJCeuF+v2EcKWaW4rRC0XM2XCVCqsFMsPL7UeP
	 IZg9C0qtv7kbP0HaPCOL74MZ/MIxkTSCOF6xseJjSdhtOR3J4cgxQUn5HhZs02SKlW
	 08v14K+xd9eMMugMtV77GOUZqIpd3ZCJpedUiGD1o9ierjNeu3xi9hIOTInLvbOsmP
	 YprUHOCsr3mkQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] erofs: validate backing files before storing them
Message-ID: <0ba5f05b-0d78-4e92-b7b6-a31a244d5f84@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 02:19:44 +0000 (UTC)

In erofs_fc_parse_source(), passing a file descriptor via
fsconfig(FSCONFIG_SET_FD, "source", ...) takes ownership of param->file
into sbi->dif0.file without validating it, deferring the
CONFIG_EROFS_FS_BACKED_BY_FILE and S_ISREG() checks until
erofs_fc_get_tree(). If userspace passes the fs_context descriptor itself
(or forms a cycle across multiple descriptors) and closes it without
calling FSCONFIG_CMD_CREATE, the file pins itself via file->private_data
(struct fs_context) -> s_fs_info (struct erofs_sb_info) -> dif0.file.
Because __fput() and erofs_fc_free() never run, kmemleak reports
unreferenced struct fs_context, struct erofs_sb_info, struct
erofs_dev_context, struct fc_log, struct file, and LSM file security
objects.

Add an erofs_is_valid_backing_file() helper that checks S_ISREG(),
FMODE_CAN_READ (which is only set together with FMODE_READ), and a non-NULL
f_op->read_iter, matching the preconditions of vfs_iocb_iter_read(). This
rejects non-regular files such as anon_inodefs [fscontext] descriptors that
can form reference cycles, as well as files opened with O_PATH or O_WRONLY
via fget_raw() or lacking read_iter support. It also prevents
superblock_share mounts from matching an existing superblock by inode
pointer without checking that the new descriptor is readable.

Check CONFIG_EROFS_FS_BACKED_BY_FILE and erofs_is_valid_backing_file() in
erofs_fc_parse_source() before allocating fc->source or stealing
param->file, leaving invalid descriptors intact for __do_sys_fsconfig() to
drop with fput(). Simplify the resulting redundant checks in
erofs_fc_get_tree() to erofs_is_fileio_mode(sbi). Also validate files with
erofs_is_valid_backing_file() in erofs_fc_get_tree()'s path-based -ENOTBLK
fallback before assigning sbi->dif0.file (calling fput() on failure), and
in erofs_init_device() for extra file-backed devices so all backing-file
assignment sites enforce the same requirement.

Fixes: 058884d23488 ("erofs: accept source file descriptor via fsconfig")

Fixes: 058884d23488 ("erofs: accept source file descriptor via fsconfig")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+fecdc990fcc39238fb0d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fecdc990fcc39238fb0d
Link: https://syzkaller.appspot.com/ai_job?id=f5ee4cc2-b720-437d-a7ca-116d7a5e844a
To: "Chao Yu" <chao@kernel.org>
To: <linux-erofs@lists.ozlabs.org>
To: "Gao Xiang" <xiang@kernel.org>
To: "Giuseppe Scrivano" <gscrivan@redhat.com>
Cc: "Sandeep Dhavale" <dhavale@google.com>
Cc: "Chunhai Guo" <guochunhai@vivo.com>
Cc: "Hongbo Li" <hongbohbli@tencent.com>
Cc: "Jingbo Xu" <jefflexu@163.com>
Cc: "Yue Hu" <zbestahu@gmail.com>

---
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bc..8b6ca0a1c 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -122,6 +122,12 @@ void *erofs_read_metadata(struct super_block *sb, struct erofs_buf *buf,
 	return buffer;
 }
 
+static bool erofs_is_valid_backing_file(struct file *file)
+{
+	return S_ISREG(file_inode(file)->i_mode) &&
+	       (file->f_mode & FMODE_CAN_READ) && file->f_op->read_iter;
+}
+
 /* see the comment in erofs_fc_fill_super() */
 static bool erofs_is_stacked_file(struct file *file)
 {
@@ -169,7 +175,7 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		if (!erofs_is_fileio_mode(sbi)) {
 			dif->dax_dev = fs_dax_get_by_bdev(file_bdev(file),
 					&dif->dax_part_off, NULL, NULL);
-		} else if (!S_ISREG(file_inode(file)->i_mode)) {
+		} else if (!erofs_is_valid_backing_file(file)) {
 			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
@@ -473,9 +479,15 @@ static int erofs_fc_parse_source(struct fs_context *fc,
 		param->string = NULL;
 		return 0;
 	case fs_value_is_file: {
-		char *buf __free(kfree) = kmalloc(PATH_MAX, GFP_KERNEL);
+		char *buf __free(kfree) = NULL;
 		char *p;
 
+		if (!IS_ENABLED(CONFIG_EROFS_FS_BACKED_BY_FILE))
+			return invalfc(fc, "source fd option not supported");
+		if (!erofs_is_valid_backing_file(param->file))
+			return invalfc(fc, "source is unsupported");
+
+		buf = kmalloc(PATH_MAX, GFP_KERNEL);
 		if (!buf)
 			return -ENOMEM;
 		p = file_path(param->file, buf, PATH_MAX);
@@ -866,17 +878,8 @@ static int erofs_fc_get_tree(struct fs_context *fc)
 	struct erofs_sb_info *sbi = fc->s_fs_info;
 	int ret;
 
-	if (sbi->dif0.file) {
-		if (!IS_ENABLED(CONFIG_EROFS_FS_BACKED_BY_FILE)) {
-			errorfc(fc, "source fd option not supported");
-			return -EINVAL;
-		}
-		if (!S_ISREG(file_inode(sbi->dif0.file)->i_mode)) {
-			errorfc(fc, "source is unsupported");
-			return -EINVAL;
-		}
+	if (erofs_is_fileio_mode(sbi))
 		return erofs_file_get_tree(fc);
-	}
 
 	ret = get_tree_bdev_flags(fc, erofs_fc_fill_super,
 		IS_ENABLED(CONFIG_EROFS_FS_BACKED_BY_FILE) ?
@@ -889,10 +892,12 @@ static int erofs_fc_get_tree(struct fs_context *fc)
 		file = filp_open(fc->source, O_RDONLY | O_LARGEFILE, 0);
 		if (IS_ERR(file))
 			return PTR_ERR(file);
+		if (!erofs_is_valid_backing_file(file)) {
+			fput(file);
+			return ret;
+		}
 		sbi->dif0.file = file;
-
-		if (S_ISREG(file_inode(sbi->dif0.file)->i_mode))
-			return erofs_file_get_tree(fc);
+		return erofs_file_get_tree(fc);
 	}
 	return ret;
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
