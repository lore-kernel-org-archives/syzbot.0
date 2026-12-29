Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556534;
	b=CV5snnPiL06a0FneuqU39h2SKP2JmINxlqhVOzAwPPZMw0kOA+FJzLVgUnR1sGFpE2Ht
	 /Fa9RF1+S2Cm+7B05cF4uhxaxmBkjavmnKd/mab9zGwfcB7GfVnjXk/2v/CMYnoFPJUBl
	 E2TwvzqefTmYEQDX+2tCmseLGqMigMR5S8cucHV+arW5jI20Sb5Fa3l9nI77UyS5mayQa
	 IJU5PVsXzsCDbUoM5IK59H1C2o3kqqfrgDOycLQrUJzg8g5ibiK9dQu8+BuUyIBQRwyLp
	 JNxI79P1DfEJDF/m5khoWSlXi++DmfAvkz9ZXxe1nFZ38EH/O/VeODloIo+otTPxG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=3IJ5EAuDmOkWfiaQDSl1EYJjq0a0C3S2Gnd4TUlY7ao=;
	b=akokbrbascB23XI0KfA7174xAjIY26lt8M4UMCRLnlktvEvgwYLXUKC9MdRqChhZLi69
	 QcKQNLBvhxPguic8fbfbKdknq3p6NpeJIN06Lm2Kly31RyWqGxX1pd7og04Jl22bNN/p9
	 efXkBWhd/yWoXKqbVYxMd8LpAr24T/rLo6wLXeBbziUsbyljFN7co3kHNkbMvAEglsCCd
	 6od7v72UQorSqqZNLUvNjl1MAnwNm4r4kymlznMxDTHzJ1RMFTHONPsMbYmvbzieguTZM
	 HCekpdLqBOZSU9LV6t8yW9ILM3SZZEIyTJ9edI1i9PnTiO/LJ+zORE/i/kiFu9FzlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4YNyCCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 017BE606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 15:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4YNyCCe
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8A6FD1F000D9;
	Tue, 29 Dec 2026 15:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556533;
	bh=3IJ5EAuDmOkWfiaQDSl1EYJjq0a0C3S2Gnd4TUlY7ao=;
	h=From:To:Cc:Subject:Date;
	b=c4YNyCCedK+NBnh097Pvt1hUJPkSmsKzK61QdIRtASKDH5ttdU1fHYUKgNSkIp/TL
	 SVVaXJQaVLVKAen2dyEDzo+rFtnlHqSSH7AULkfysUFkok6P3uymefjR79Gygrfv3N
	 xhMzxHHLhEOMcit4cAnkzGj50PZw1xxGYUlcJwMndbXOr73nDgX4+HEYWWAhNi1yc5
	 ee5Skwx6K2lXzn9Fg8rjERRttQGAuyKLYggk2bRhVNNKYm4WyDrXX2o24+reDxyaLc
	 LMvgPrxBArhAl0ecfGkF6OS53TBbeXwaW5KfkJnvUomns+5zRwmIfQDccMrnK76YNV
	 OXshDSj4toGMw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] erofs: validate backing file before taking ownership
Message-ID: <7c033822-bcd7-4e8b-8c98-03f5e33fb588@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 15:02:13 +0000 (UTC)

erofs_fc_parse_source() accepts a file descriptor for the "source"
parameter via FSCONFIG_SET_FD and unconditionally takes ownership of
param->file into sbi->dif0.file without validating it, deferring the
CONFIG_EROFS_FS_BACKED_BY_FILE and S_ISREG() checks to erofs_fc_get_tree().
Because sys_fsconfig() retrieves the descriptor with fget_raw(), userspace
can pass an anon_inode:[fscontext] descriptor (including the same fscontext
fd or mutually referencing fscontext fds), an O_PATH or write-only
descriptor, or a file lacking positioned iterable reads. For an fscontext
descriptor, this creates a reference cycle through file->private_data,
fc->s_fs_info, and sbi->dif0.file: fscontext_release() cannot run until
file->f_ref drops to zero, while erofs_sb_free() only calls
fput(sbi->dif0.file) when put_fs_context() runs. Closing the userspace fd
leaves the cycle pinned even when CONFIG_EROFS_FS_BACKED_BY_FILE is
disabled, causing kmemleak to report unreferenced struct fs_context, struct
erofs_sb_info, struct fc_log, struct file, and LSM file security blob
allocations.

Introduce erofs_is_valid_backing_file() to check that a file is a regular
file with FMODE_READ, FMODE_CAN_READ, and FMODE_PREAD set and provides
f_op->read_iter, matching the requirements of file-backed reads through
vfs_iocb_iter_read(). Call it in erofs_fc_parse_source() before allocating
the path buffer or calling no_free_ptr(param->file), along with upfront
checks rejecting file-descriptor sources when
CONFIG_EROFS_FS_BACKED_BY_FILE is disabled (-EINVAL) and descriptors
missing FMODE_READ (-EBADF). Leaving param->file intact on error allows
sys_fsconfig() to drop its reference with fput(), preventing the reference
cycle.

With validation enforced at parse time, simplify erofs_fc_get_tree() to
call erofs_file_get_tree() directly when erofs_is_fileio_mode(sbi) is true.
Also validate the filp_open() result with erofs_is_valid_backing_file() in
the -ENOTBLK fallback path before assigning sbi->dif0.file (calling fput()
and returning -ENOTBLK on failure), and reuse erofs_is_valid_backing_file()
for extra file-backed devices in erofs_init_device().

Fixes: 058884d23488 ("erofs: accept source file descriptor via fsconfig")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+2dfc4df1c115e487fb87@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2dfc4df1c115e487fb87
Link: https://syzkaller.appspot.com/ai_job?id=915e65ff-fbbc-4fe2-b4b2-79df9ac5b96d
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
index e550d00bc..6cd0b227c 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -133,6 +133,14 @@ static bool erofs_is_stacked_file(struct file *file)
 		inode->i_fop == &erofs_ishare_fops);
 }
 
+static bool erofs_is_valid_backing_file(struct file *file)
+{
+	return S_ISREG(file_inode(file)->i_mode) &&
+	       (file->f_mode & (FMODE_READ | FMODE_CAN_READ | FMODE_PREAD)) ==
+	       (FMODE_READ | FMODE_CAN_READ | FMODE_PREAD) &&
+	       file->f_op->read_iter;
+}
+
 static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			     struct erofs_device_info *dif, erofs_off_t *pos)
 {
@@ -169,7 +177,7 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		if (!erofs_is_fileio_mode(sbi)) {
 			dif->dax_dev = fs_dax_get_by_bdev(file_bdev(file),
 					&dif->dax_part_off, NULL, NULL);
-		} else if (!S_ISREG(file_inode(file)->i_mode)) {
+		} else if (!erofs_is_valid_backing_file(file)) {
 			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
@@ -473,9 +481,19 @@ static int erofs_fc_parse_source(struct fs_context *fc,
 		param->string = NULL;
 		return 0;
 	case fs_value_is_file: {
-		char *buf __free(kfree) = kmalloc(PATH_MAX, GFP_KERNEL);
+		char *buf __free(kfree) = NULL;
 		char *p;
 
+		if (!IS_ENABLED(CONFIG_EROFS_FS_BACKED_BY_FILE))
+			return invalfc(fc, "source fd option not supported");
+		if (!(param->file->f_mode & FMODE_READ)) {
+			errorfc(fc, "source fd is not readable");
+			return -EBADF;
+		}
+		if (!erofs_is_valid_backing_file(param->file))
+			return invalfc(fc, "source is unsupported");
+
+		buf = kmalloc(PATH_MAX, GFP_KERNEL);
 		if (!buf)
 			return -ENOMEM;
 		p = file_path(param->file, buf, PATH_MAX);
@@ -866,17 +884,8 @@ static int erofs_fc_get_tree(struct fs_context *fc)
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
@@ -889,10 +898,12 @@ static int erofs_fc_get_tree(struct fs_context *fc)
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
