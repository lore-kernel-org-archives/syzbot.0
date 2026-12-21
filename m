Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864922;
	b=eqROSamjLvypd6bcgmc6AwxdEzP25RLXVQ+XrXp0XDnQFo7Y/1RGXlrs8hGMJdBwduLi
	 USIQm9tup0yuP1Jd5lD0yCiq6KK8YT3bx4DXK9sU9/sbxX9TqcnxJVHCsbMVafyR86+rR
	 J2CJ8ttlKTEzrC8RGAMiITsL6BVMLVo8YBmECXTzXwM7MCVwjNFT8vl/izDqDluvJSExT
	 PeAIqCfFAcyG/7tmx939iJvUUXwYrNhhVugVsKMvDcujz1Z8AGhbDSNVIVrUZCZyh+6ho
	 zqQ5ZuBzOK9znQTo3ydapFUti8XhrqH0zHOoek6nlgWI2DlNxwG8eqNQRXu2tbsMblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
	b=OFqifcCDfizmpNXqn0gg7tZRJuAY4tetFqM0hbPImqVDT6rjrZyp5u5on93qeflmBo1u
	 GWdgm4j57kEivICkgrIN/m1tT8l81xeJuC0+MEKaqE5Qs/TNWC62vKLUqtX2tekPlxM+W
	 olBvHAf09iI4TioNjx5DpUYqsCh00b+5cm6GwkbgUOTiohK5MTSp+bABLcWTVqLnqzjEj
	 O0ADKchM2+totPgrKMD4x1+cAOvgBmNBK92hcA0iXQyMyGt2bgQMXVF88+plUSn7pa5nz
	 1uV20aSus4f5pXXKrUqEcno0vYCDnMux5XD1c7wle85MDCGCI2Tk3WkwChC9U0t1bZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dufQYaOE;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C16606A335
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 14:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C16606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dufQYaOE
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so5576479a12.0
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864921; x=1798469721; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=dufQYaOEYDCO+ra5Cfh8ensDLtzR3rDqOAN/8PPzhkBIltANPvqPS6XShx5u4lG4Wm
         t2i6PQoRB9+XqSUsz6KpholT5tHIOUnK9Ivfmn9sK6FjGM5cnNPOqw8oddjXhW0FgNoJ
         EXy0m4yUdW1p3INZDrLLU0zeZaG/O1Yl02M1wRugovOvvZeKEgVDtkGnthmYBYjjG8QJ
         TRRv1Mrr03PQcCG0EreL8A3mILnJ2NsfnVgMi/qasxzU2Fb0RTxonZgC/WKxsIjBn4ma
         xDOO1mENzUzI0N53UXMi11Sp53K1GT8Q10vGOcFefwKhfEYi8DK4pEzaW7dBIC5lYvAw
         xJ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864921; x=1798469721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=C64QA4VVzLyzqaB/muDSCkmBdtOatnDt4QZIrdjra7jN+NwqpC4nVjHgNN1DMZMWG/
         tUJfHE2NNrRSKhglNzzOOuN/9A+1TNv3SGVODwoI41lKSFk7UH4CFqDekGLFMTwX19MV
         Mm08RGoQ9CB2qL1gJ17zU+ZniKlogRhSOsC/gijIK/GGDQKRY6xGcNlDaoz6lbVcIhMY
         F1wRbI9aWLpLKHFXbYncceju9dlkGzYbbwoXLtquOkbhf8X/uL6H1pv5wZsx4WOHrmBP
         RFCq8YoygB0afo4OrmhyZkaCTt5fnof2M1C9U3F9CpD9jpOLfemXGbNR3zA+0g3JQ9U1
         7scQ==
X-Forwarded-Encrypted: i=1; AL+hErF3M1VWeZljK6Ifuk3df4A9DvojymH/xX9qhaSuy5BUpowx32FQMS633HKaZ9Uelkbo1l99ujE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPlxuEi0LPolRiJeL6FNGw405RJffwrEmnhT4nhxgbpIbclRRa
	qPrjnKq33/4K/Z3YpZ4vzK6TL1myQ6ok1Ac57OlYnHaTIGnMxdgVtRAL
X-Gm-Gg: AZFdTZfX6hhzOzzYwm742z4OH6q5EXY/n9IVe7O0Nh4K3ubd2/zIzeiMHNjWMkioFR5
	1PakznlvdqA6D0+25Glp5dAz7lp5OyqVkFY8yuHjnoWWlEVl94s51temNlbo8zZ5K9uK2iarl5p
	RtV83r7Am1G6QWWTY26Im1vhjXm921LvizDK8NOHrZjU5kaWdHsGm+Kiqf0u05OoxW9AgbgiuYG
	KTZZMjW9JjntjvnRCCj1UcnnW1j/tK0BeS2j9x4P7LpwEH2eQY4PEEYoD0qwiD+PJWvzkIQDmwv
	g85u322kZBNGubzFBWDoqp9yW+y2WfJcj1ScoQFM+jAETGXcHuvGG7OvOmtd0REgmkw4eYGxomy
	aq9MffeN5hfHHl6pRtfJYjh3VrQepGLGNGyAHZ+MC5Diw7TaF4C1S/1m1p1W4usiMGbtRt0VCeq
	ZT7QSBjuXYgRJLqtVdyu184Ct0nCckDmUYz5gxjq6jO8G5HMmIajFMvXAbCIVCchsQA70IpXaHW
	QRbuo6HAWbgsLWQDGDsmBUnx2BWnK+g5Q2P80HSUnp9r6U+ohGPdt8XyDKVZgzV6X4AWfENRpXk
	J7bDjE39ZTqjlNw2+Q9XG3lMBRklSIRPjdYp9fBgBm3i2Tmruzig1/A8obkeNuDU+77ikUONyBE
	vGaMAHffiB/jDxF7rKur5zj3YWkaGC1DtDKL5ZXfGbJX3YFKKEkjzV0h86JJ8FdeMym+CAzIa44
	MJLuWoDZJmRm7g5hlrZNdS8Sditnpy3BXJQS0L2Dt9FvPI5RTYRY1ZFSABylyEkKNKXJUuh6pjN
	CnCVIBQANkPTzZN+freQFXR
X-Received: by 2002:a05:6402:c710:10b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6ce6439d2d2mr2513984a12.39.1797864920590;
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm1972654a12.24.2026.12.21.06.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Mon, 21 Dec 2026 15:55:14 +0100
Message-ID: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
file_open_root() instead of filp_open() and released with path_put(). The
type check of the opened file is kept as before.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4251108e5109 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 	struct file			*filp = NULL;
 	int				rc = -EINVAL;
 	struct inode			*inode = NULL;
+	struct path			path;
 	loff_t				size;
 	loff_t				num_sectors;
 	loff_t				min_sectors;
 	unsigned int			blkbits;
 	unsigned int			blksize;
+	int				err;
+
+	err = kern_path(filename, LOOKUP_FOLLOW, &path);
+	if (err) {
+		LINFO(curlun, "unable to open backing file: %s\n", filename);
+		return err;
+	}
+
+	inode = d_backing_inode(path.dentry);
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
+		LINFO(curlun, "invalid file type: %s\n", filename);
+		path_put(&path);
+		return -EINVAL;
+	}
 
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

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.53.0

