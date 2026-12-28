Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488435;
	b=E/qa8aiyTQeRbbrKrDrweMgjL7WCk22w/Q98DCvoIbDLF1YV64OA5pdR/6qnygMZTUJH
	 jsF3HADnef6dHKe7YzIseklt4TYEgMXC0LTF5WLqFwD5+SpdV23izxgLKLCsLvevGzuqE
	 WqAV3NZSRapSHNWUYRKFSYAXMkSZc+paQI/UnVC1vu3CMChhxQOtoh/3PsX63ii24VMkg
	 +vACyOyqr+wZn3sF9cwRV4OMibjpWwYJQ3pTT3vGNt+TUDX9abEOhCuTtRvbPIQJ+MYrM
	 wk161Ughq7OvapZQE+Nrlnachrf53HMzuif/e4YeP1SXl8TjnL4XP929qszVcJ8NB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
	b=EAIIUHJ4+VChkyQQcr1pEJJzAqxootlCGaonBNb33LxWG86hq+ZctNTtOVJlq+8k5yS5
	 z5jlGUxv8aRE7trmYoaGbu1oXjAOs/VNXkdso5WJXpS/1/0sgD+AarZW2gHinfhvfosXi
	 dnKwniYUvsYI9p1coCbXIP/RYrHv1h9QhW/65W3NbrhX2ZF0PR7rDXcIJBIfN9Sjxc6kA
	 UA+1YpX9NxG+8Ikh6TbgZw0OnfT7sthZNFnIdE+Wse85+Gc8RtSxhW3PM8QOSaomlZE1+
	 0FE83pcHXnpRbutOkYWqRsS7zrsa2J19o3XkLu59qg7tEDVUVv5BT7YIA7mzBxwkXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEIyLbti;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536A5606A335
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 20:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEIyLbti
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1904661a91.1
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 12:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488434; x=1799093234; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
        b=PEIyLbtir2TVFwXmkNQOE0ZuMKeMNC7tNLNo17ZnDjMaWDfQf6cZ6RLNTUusUPofFJ
         583tkXW4ZnfrN9gDx5ivIiculFddKJDJ8Rv3hHLkJO2H79GXdjZaDsWjGv5KUqqCSPMR
         MsND/oJqmVIxJI8uvDjV1a/jPxGFyRpPaE03bEtwumo5xtXgUnxMEoxkN+td2a3ZXSmX
         X/QeVaSqXtCAQNRKOhV/b1db/26rCtK4uY+at0w3tgUJgknU4VkNO4h+G/8XslmKMk9B
         cchbnsrSXE7O0IvH2SLQ/Q/aFTxrav3rNTHUAz5bsjLbSCibfQppXOPcnauP+fBNsHWt
         mLvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488434; x=1799093234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
        b=FCMIFbO0axFLo4S2EvGajCqUDu2xbejusbQ8Hasq26fq8Q6gvPklna0OTUnVY+aqW1
         holvG6s4wk0nMa5J1qtTqzSarwRX1viA4DW4/nWTe83AJBufKqKLfWIL0uuAK+PkaVki
         00PtV2SLx6NF8tm4RxGGvrWb3PYEb8AsK3AcSVR7Sov/FvJic7IV5sb9W0iRyf56utDT
         BP5gocMjPL2HlYaSzBsPj3Wgh+Bd5XtjhOKzF0S5U6IhUteRWD2kIIXLILvEJ/si+t/m
         ugbv+3LG3W8Yr6M52dNE2RAWeNNO3Ds7QD0ZsiNL/6gWnImQOKNMss+PwKtRK15MhfpI
         mMRg==
X-Forwarded-Encrypted: i=1; AL+hErHy5ks6y5ff5uQCvK4qlx9oqdFT2SZoCJVgh4SUvS+nUkmgaVdwC8YO+S3QsuIXMECwJJeX5z8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEm670CdDUY1xnVWRSD4ZAYJKPOStN5oJFUd5wyeSfunC42IliX
	sDborchQZ8LAPcUGLhUN6mxJfSSefQtv8AwkLk2/fE/34UpEuzrYUNMU
X-Gm-Gg: AZFdTZeYAEWcYkrv/1pRrTIxYgGTYlVxR5vjD871o13ImN//iGINQ6B3nYgFrrO+jyp
	Sp2SFNkwPZwQAiysySopO6T75r4mgMvtABXycV9Hb/f/iIUM79bvjwUVvMOXqMGMeLPYGBsPM7C
	HZGkkZYz4sKx2KBHvLtSwPnC/0XkiPVDsfv+KyZQEJYV/oAZAKg52yMv+Qryr2rVBJw3t1fSfCi
	gn2Fq2iR6jN48oq0s48aH2i4njdCwiJ3/BGc/4uRXIweoKreXOm3bhtMB/n/gnUcj6Hlo7woECW
	GEzDQTZyLNj2aiUz90AcnMyXmwQy19Zvtflg7jbZVj3QwdVtNXbArMtVvYBApMWkC59WyArVdBa
	Bh8BGTkaEv2c927emFpmb+nFluCltO431KxGq2E/anEXdgPA7XS4urKPG4nA9vBNdwp2toyyQgo
	2qqgUA5K7B5OaBX55VDfxXHhvduI7lNAmzzqM0YQOE7PUvUndauunjyauc4XG8emHYiDkrS1HxN
	fEbde2D4LKX7g58/xWmQsy1n6f3ZthP4WUUQRbREINtbqnLeJVoco3NA0MnNdtrb63XtngVHnvy
	QknVddWDkdJ2D6YY5ux0Lbzm3+XyR6c9ZonnXIGIqUXw0mNhG8ztOgFXeaGLPSYjJ6g1SEvwOze
	MKWmY5g==
X-Received: by 2002:a17:90a:2c9:b0:3bb:f357:ce6a with SMTP id 98e67ed59e1d1-3bbf357e690mr9632008a91.28.1798488434468;
        Mon, 28 Dec 2026 12:07:14 -0800 (PST)
Received: from ms7d25.tail50fddd.ts.net ([2401:4900:88d2:c523:dabb:c1ff:fe8f:48ae])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm23060643a91.2.2026.12.28.12.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:07:13 -0800 (PST)
From: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	Dave Chinner <dchinner@redhat.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	syzbot@lists.linux.dev,
	Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>,
	syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Subject: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Date: Tue, 29 Dec 2026 01:37:03 +0530
Message-ID: <20261228200703.666939-1-ayaanmirzabaig85@gmail.com>
X-Mailer: git-send-email 2.55.0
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

__xfs_btree_init_block() initializes all fields of a CRC-enabled struct
xfs_btree_block header except bb_crc, leaving 4 bytes uninitialized.
For xfs_buf-backed on-disk btree blocks this is masked because buffers
are zeroed or checksummed by write verifiers before I/O. However,
in-core inode fork btree root buffers (ifp->if_broot) are allocated
without __GFP_ZERO in xfs_broot_alloc() and xfs_broot_realloc() and
never pass through a buffer write verifier.

When an inode fork is logged via xfs_inode_item_format_attr_fork() or
xfs_inode_item_format_data_fork(), xlog_format_copy() copies the entire
if_broot buffer into the log, writing those 4 uninitialized heap bytes
to the underlying block device and leaking them when userspace reads
the device, triggering a KMSAN kernel-infoleak.

Zero-initialize bb_crc in both the long-pointer and short-pointer CRC
branches of __xfs_btree_init_block(), matching how bb_pad and bb_lsn
are initialized. Neither struct xfs_btree_block_lhdr nor struct
xfs_btree_block_shdr contains implicit padding holes.

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2fdbe744a0798c3d3a14
Signed-off-by: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>
---
 fs/xfs/libxfs/xfs_btree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index e03b83b1d9b2..78292d3475e3 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -1254,6 +1254,7 @@ __xfs_btree_init_block(
 			buf->bb_u.l.bb_blkno = cpu_to_be64(blkno);
 			buf->bb_u.l.bb_owner = cpu_to_be64(owner);
 			uuid_copy(&buf->bb_u.l.bb_uuid, &mp->m_sb.sb_meta_uuid);
+			buf->bb_u.l.bb_crc = 0;
 			buf->bb_u.l.bb_pad = 0;
 			buf->bb_u.l.bb_lsn = 0;
 		}
@@ -1265,6 +1266,7 @@ __xfs_btree_init_block(
 			/* owner is a 32 bit value on short blocks */
 			buf->bb_u.s.bb_owner = cpu_to_be32((__u32)owner);
 			uuid_copy(&buf->bb_u.s.bb_uuid, &mp->m_sb.sb_meta_uuid);
+			buf->bb_u.s.bb_crc = 0;
 			buf->bb_u.s.bb_lsn = 0;
 		}
 	}
-- 
2.55.0

