Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498311;
	b=d4rykJIQKbNJm3Qrt3fbuOzUwqtcZ9J61SPC7d77lO0DFLB48qz3T9wJKMIoxqv10XtA
	 d5IwtwcI0HlDcKCYqPfuFmJj8A8Uq0s880ADFh3FcpANzg2ZRxOSetT+zRXAg4AErJjZr
	 yizQSDx3XWt42G7q3YKzsY7QyuDtHMZTi4bYvHS28GY3UEzUCYrCbvOJnNNXSY6v3NEjW
	 bGGvPhhX4HSHVBYFRiP8zyw4KF3ZYF/mb9KY3HzftplCaBA3DcxD7hHxFuNDSum106dYY
	 lzx1cK3KJ8iqXmcDL3oQxABhPVNavRT7Q4qwEGIGnD4uvZpgUhMyzpwKQrrSvlRGIzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Ka69Up4AzJSvLX5vd1BQemIHUJfFsEPjHtysrSoHtGY=;
	b=YMJTrgcLWS7WfeOn+fVTVjqDeNoZx9dvNq0AbXTkJrxhobS25zOGpoDJ7i41Kg9EMlsp
	 VKHkoQ9BlmjIz2DehbGD1Gf99Z2tK8ZBtHpeS+TeIEmnQO6cQ765aKChd7uAMWEJsazaf
	 683taYQd34NGQtL5qZygoFHt63LA9paRyRqS5D1xK0pmO8veDq/uVdDzN9zemowt2OUls
	 m5TGOQwryz5A7EHDZZNwHCkqkYtjsIZxY84l/HiJmTc9wV8vubUvq5mpY44Tv1ZNsuFpL
	 aCM7KYFB1d9LQbYdVbQdsH4Tnj1XA6hUqxLyVmq8hKd81HuNOW+C8KO6Foi5tGmgmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3PDdiiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AACE9606A329;
	Thu, 17 Dec 2026 09:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3PDdiiE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E82CD1F00936;
	Thu, 17 Dec 2026 09:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498311;
	bh=Ka69Up4AzJSvLX5vd1BQemIHUJfFsEPjHtysrSoHtGY=;
	h=From:To:Cc:Subject:Date;
	b=k3PDdiiEwFaG8b+V/IZUa3JKrUA/SGanzXl7ODmXZxt+lc+U+FVg0i6ZSuAcM++2A
	 STbjKE6eq7IbuhOqGwCzilTrkvcyItSo7AbxJg//4g7nR416p4Dp4CVsfyJJSxhGxe
	 9LtBrB3sU8GFgOq1GNX/uCu2O3tQe4rPRxMbg8jqYOnLizqJ/GZbtc2ybuvNj6Zv2k
	 Y7YXtUFO+SXPumluH9xfBHHzZOwIqrSXkFbfDvpJAqfsZQdZLkgdiTghWZ6m7Lr4Lf
	 tq2SXbsv2zOD85qJQcNxG5RAiNhSNZack1kCThjkyr5lbhO3tnWik+OHZKici0ux8b
	 hTnj1zhGwintQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Krystian Kaniewski <krystianmkaniewski@gmail.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, <linux-usb@vger.kernel.org>, "Andrzej Pietrasiewicz" <andrzej.p@samsung.com>
Cc: linux-kernel@vger.kernel.org, syzbot@lists.linux.dev
Subject: [PATCH] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Message-ID: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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
Date: Thu, 17 Dec 2026 09:05:10 +0000 (UTC)

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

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
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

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
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
