Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251095;
	b=PHhInCxRLTqff5BRSR2+iyql/MLoHRq26KiCN1b0JZY4ZwRIy23YBNUKdx6RdoblHFk7
	 MlrjzJADz91wb52rVzj1y/opZILhKs1P6QjQg0L9pSMOeLZoUy2FNLZYDTcjcO+PVc0fv
	 bufCSTwGS0qxMHW843yNCf24PpdkHC5qWmeqU6zZPKijGYTEVoOUluensLfcQIVBTDYRw
	 ObFBE01E4ZCa4sV2S92dT7iuzQSyZz7j99RkWQeDwnhzUkAJR5LM7P43cUV05HwBpSWAY
	 BEEFonRTt501elLxEfVBHYZRUUe7orJmg5TEwisIWMvDRbZxXR9rKE86rdpk+S/1SbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=c53iHRWej7ROVNnsk8DdcVNAO507eFsLZH78UPUNVAA=;
	b=5eKj2HdekvnG6FDnvUkgymq6mAw1j7jPjxsMasxcXomFL5VgvtaKxnlgHGy/6xfO4MKX
	 00OrmvWAuwU+H7vu1bAwj6vXARRBV/mscUCsnSwW2FuUEkvQhgI4SiRN/zP0sHJgJDF5O
	 pU0ISDUy1LsZq//77azUavrUwNqptIwWlth8vJRlMGDXr4DW86FB2F6xxxdsWrqIkKFbu
	 jZq1u+f4sAsyWHg1+cIA/5V6axX9prb/PmP+BWc2XrAs546q4DqlKqMb1CPMPhah4Z2i2
	 5oURNhhQuUq9Dc5uqCzkXJlNKJLW2Lcy77FrJm/y4Mp+dkis06rt1uh4OEi+4XFQwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0ceCl3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 54471606A31D
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0ceCl3B
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1408B1F00936;
	Mon, 14 Dec 2026 12:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251095;
	bh=c53iHRWej7ROVNnsk8DdcVNAO507eFsLZH78UPUNVAA=;
	h=From:To:Cc:Subject:Date;
	b=O0ceCl3BJxXFGDfr+IQ1pibUSQF+Omi07YaFe/TgrjQqhQkSeQ015nlt9ch0jTO3p
	 Hw2cQ83F4/g8k5+Ed7/B26s7cEJuJQKhfe5ipoeUJwNCCz+fXW1hzHAdyX6j12Ws/L
	 KCRwle/EX3SKRH5amCzcoVYpgwmtE1ck7FclvRJJM39+PG9ub4eOvmEM/QV7gW0uWK
	 +7bwOhVGAAksQLCXiksCEjfU71SeezxIcwYpkxbks1JMSHVQcHNGMQ7bHcctf6K+rH
	 pADM7vB47GQWD8zfi0shw/g4pJOng67dsEJxUMnv/En9ZodsERNb3qGSHqLwLdlvww
	 5LHrc2uaFskwQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: krystianmkaniewski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Message-ID: <739141f9-f14b-4211-81c0-908887726ba1@mail.kernel.org>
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
Date: Mon, 14 Dec 2026 12:24:55 +0000 (UTC)

When a user writes a file path to a configfs attribute (such as the
lun.0/file attribute of the USB mass storage gadget) and the path resolves
to the same configfs filesystem, lockdep reports a recursive acquisition of
the sb_writers lock on the same superblock. Because configfs attributes are
regular files, vfs_write() acquires sb_writers via file_start_write() for
the configfs superblock before invoking the store handler. The call chain
vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
on the same superblock. Because configfs and sysfs cannot be frozen, this
report is a lockdep violation rather than an actual hang.

Fix this in fsg_lun_open() by resolving the filename up front with
kern_path() and validating that the target inode is a regular file or block
device before opening it. The resolved path is then opened with
file_open_root() instead of filp_open() and released with path_put(), and
rc is explicitly set to -EINVAL if the opened file is not readable.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: <linux-usb@vger.kernel.org>
To: "Andrzej Pietrasiewicz" <andrzej.p@samsung.com>
Cc: <linux-kernel@vger.kernel.org>

---
v2:
- Replaced workqueue deferral in fsg_store_file() with kern_path() lookup,
early S_ISREG/S_ISBLK validation, and file_open_root() in fsg_lun_open().
- Set rc to -EINVAL in the !FMODE_CAN_READ error path in fsg_lun_open().
- Updated commit subject prefix and description to describe the recursive
sb_writers acquisition, key call chain, and updated fix.

v1:
https://lore.kernel.org/all/dba5bf38-fc4a-4f36-9069-397e269115ce@mail.kernel.org/T/
---
diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index 75831f2c7..aa0b70f7f 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 {
 	int				ro;
 	struct file			*filp = NULL;
-	int				rc = -EINVAL;
+	int				rc;
 	struct inode			*inode = NULL;
+	struct path			path;
 	loff_t				size;
 	loff_t				num_sectors;
 	loff_t				min_sectors;
 	unsigned int			blkbits;
 	unsigned int			blksize;
 
+	rc = kern_path(filename, LOOKUP_FOLLOW, &path);
+	if (rc) {
+		LINFO(curlun, "unable to open backing file: %s\n", filename);
+		return rc;
+	}
+
+	inode = d_backing_inode(path.dentry);
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
+		LINFO(curlun, "invalid file type: %s\n", filename);
+		path_put(&path);
+		return -EINVAL;
+	}
+
 	/* R/W if we can, R/O if we must */
 	ro = curlun->initially_ro;
 	if (!ro) {
-		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
 		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
 			ro = 1;
 	}
 	if (ro)
-		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
+	path_put(&path);
 	if (IS_ERR(filp)) {
 		LINFO(curlun, "unable to open backing file: %s\n", filename);
 		return PTR_ERR(filp);
@@ -206,10 +222,6 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 		ro = 1;
 
 	inode = filp->f_mapping->host;
-	if ((!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))) {
-		LINFO(curlun, "invalid file type: %s\n", filename);
-		goto out;
-	}
 
 	/*
 	 * If we can't read the file, it's no good.
@@ -217,6 +229,7 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 	 */
 	if (!(filp->f_mode & FMODE_CAN_READ)) {
 		LINFO(curlun, "file not readable: %s\n", filename);
+		rc = -EINVAL;
 		goto out;
 	}
 	if (!(filp->f_mode & FMODE_CAN_WRITE))


base-commit: 075b74841bd0065a3bda3440873c747938e69b68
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
