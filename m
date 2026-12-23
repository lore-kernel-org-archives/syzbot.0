Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038453;
	b=tXEw+80gIootTr6ZjsvPkNLFmuqBe0HneYAk5XUcKJPX28J81GS7thQr8EZhx70fzTuo
	 ytdKZ7v2J2bPq0HBuTWhBvDuwKyjUvFaxPXomzGROfFG+IgcPOW4Tkfc2cNcgn9bi4hL7
	 HEs222ropyRwZT6zybrOC82H9Wwy2He+D5AJdIJmMLv8Uc8zirnR3yD46qVsL+cv/6XHM
	 A/wN1rptrH1Yc6CFQsE3lG1LD5amXHACjF9UIdatb7yBMtRFB0B3QajqRemMA598flcYM
	 MRKitp9/wnGDDFZLemqFSlKE0vB6O+a2mCmCNEbz8PmkOUX13KDcbpHtXX7xlIFmdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
	b=L12nX/P11r6PDS5WuSYC1G3udEJBH+cRj+pzA7lcArUphiLL/eCQEcnNoc7aCp5U6rMB
	 77Ct1kexUIozVLZXJUww6ssV+TAM9vp6bzwyLWo5Zdwo5hFi0ijvx5sZOFsJt6teOGJae
	 dm8kDkZ6rTU8xCtnbWEvjJ3MvPCzLrZIihA9ysRdCf50VjDnGl9BdbS7vhfRstsYtdtap
	 /L6kYBt2LQvCdDh2/vfgNTfqGF+xaHTiwTlIVIqXzNsABIZP6SXdVM27p3jWT+6AE+zbZ
	 bdlqRkdkHpVA5XRq4ATAGR0iTPncuEdm4FyWGY0PbdUB6fVBYbSlZ8J1LZuhbbQtyGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXqy6W+k;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E803606A33C
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E803606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXqy6W+k
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599178442fso299945366b.2
        for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038451; x=1798643251; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=zXqy6W+ksttRtQCOTmAO/pnPXnFC3BUZbGEEPM3RdG7iKhlXkrSAFLjOWHUh5CVOM6
         IOy2x1BqcK3h+fWaGcjfXSADNONxXK7Ky8HbCtQ98DRTvRp8jsekknD9reGjbGD37hFd
         OJiyf2MczqYISlhr9nuVnE5eb/cou0K6fn/qowJ23GcDS109NwJGVqEzJaWdnoi5pvJe
         c6HxgDYUH9SCm4a2EEdnVShDfH2hjA/JEM1TacR+ni6j48psX6qtRDHcvNvOdXIOveNj
         gaZhg7ueRZoBZBQnTS4rFYxNEUSvSsRNtzqRNmGe0IJh2pJlt7aUwmOafq52DLBrvrZh
         FOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038451; x=1798643251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=gdKN3+sDhi8B9JLv8XI/6Y0Ucn+2PV5E/K3ooUfZhNxz09UvidHFeu/ScmkCr2d3qA
         nRbON4G7kmpDebdBcJltk5cfaOgWWx5lKE0FavxJTiBcqtT9p8FJoQDo9uNJ/u2H5R3u
         vgBhOe4k39fGUIX0NG4mIsJmWK/KfvK88E3irFr6pEzou/JnJWN9yFTnxgs25jfxZFYa
         66rTpftMX89mnsCGz5F7AnJjAKoMWpFyJaLhNcKs05Idv2UnfpMtqu1fRLTmrI1YLB5d
         spilL0voX60cBC/P/8fn76+WWmoui9Ky5xHPIUFtf/+8d979Tg8wNE+TH9ku3GwmS95k
         Xt0w==
X-Forwarded-Encrypted: i=1; AL+hErFMshPLCNx1Yd1G+c5/jsYphYpPMg1B6OUp7O/StQi3va5OqpYNJdTob+t0n/DSmQ2kTW5SbNs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYwtxjtXKArFhw7N3Tu1KOZ0bNPYuJjlx41STNcsXD2g7w21Vf
	g2SBZPm08xPiJA7mDWKrS+ytwmTAQINZxuW+R9POBcrAbG5wj+IsSL0n
X-Gm-Gg: AZFdTZdn4h3tITkFPmrM2N06QgQprEoj1yDrIsxxehfs5YZ7O8UhaEDwCHh5in1dOB8
	BsbNDyoEprhUfhDIoQyny6UQruEAlWBh0Bks8wO8rLT22QIOBIy2vZUptgvjyYJNgUPBwawAm9H
	9h5jOsiSc8L798F6RYdPan/PnSJFk59xay7e2RLyZeK+gMw5pZGiPVcr8irUXz9dd1OMsl3mW0L
	6mfghAm3SegkSantro2isSEcGfMqfzC8RDEteTMuC52y4K7P90nnPj8j24fPPziFKBfgajtYNzf
	iY4KdJzyEAEr6zdUYUkqvWcERTVWscKTPqbcOz5xEDhTUgwIKdtU6vs4paOm7d6TFPm6Tjd6W9x
	zcKxcevZxi85Qbc5bcj0OBPSohfij5GeLGQMPQDgn0trHFoeIjdTWV255rE/KB2u9Ymm2ixd04o
	BSPeaJLjiYSlyqfZGgYKtcF60/KaCCcLwcugjMZkvQ4t9WX9YgUjXeFyCb0NIF6F1oXYD4RRAFC
	BC9b7PhqXq4PRsSAeIRgINV6ESiXCu7zRnf9qT6zpzk1kqMerUCIWNsUuKpFQkFCiQrhfZfVVDQ
	riUYD2ylDncWdsQar5BN2ChauXJzxGA6bMmbI3bRJWD8p/hup8wDibkVsYwgYNaWrOPdkRDVzDL
	+UJyCzI/6noyhELEkBLqzuUMG+PPBRqFSJdzgwNl18S2WteWZTB2V70RqWd+Snfo/ZbSp2pC6bx
	cIpNe7r7fQy4P+YKziEMAA9+NYXwr7SDB/DQ/UvdEUlsQj/vCANsCm4iO3Js5L/WOAMx37tKI1z
	sU4
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr427011066b.19.1798038450478;
        Wed, 23 Dec 2026 07:07:30 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm337232666b.28.2026.12.23.07.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:07:29 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Wed, 23 Dec 2026 16:07:24 +0100
Message-ID: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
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

When a user writes a file path to a configfs attribute such as
lun.0/file and the path resolves to the same configfs filesystem,
lockdep reports a recursive acquisition of the sb_writers lock on the
same superblock. Configfs attributes are regular files, so vfs_write()
acquires sb_writers through file_start_write() before invoking the store
handler. The path through configfs_write_iter(), fsg_store_file(),
fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
sb_writers again. Configfs and sysfs cannot be frozen, so this is a
lockdep violation rather than an actual hang.

The extra write access comes from the last-component lookup done by
filp_open(). For an O_RDWR open with an uncached final component, the
slow lookup calls mnt_want_write(). This recurses into sb_writers when
the backing file is on the same configfs superblock as the attribute
being written.

Resolve the whole path first with kern_path(). Then pass the resolved
path to file_open_root() with an empty name. The empty name opens the
resolved dentry without another last-component lookup, so the
mnt_want_write() path is not entered. Permission checks and the actual
file open still run.

Validate that the resolved inode is a regular file or block device
before opening it. Keep the existing check of the opened file and
release the resolved path after the open attempt.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu
Tested-by: syzbot@syzkaller.appspotmail.com
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v3:
- Explain why separating path lookup from open avoids recursive
  sb_writers locking.
- Add a comment describing the same-configfs locking constraint.

Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v2: https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com/
v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 25 ++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4beabb10b44d 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,41 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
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
+	/*
+	 * Split lookup and open to avoid recursive sb_writers locking for
+	 * a backing file on the same configfs filesystem as this attribute.
+	 */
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
