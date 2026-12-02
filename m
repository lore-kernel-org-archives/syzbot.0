Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208253;
	b=KaE2PvhA5NbXZeaefur0SOLTIUnnMEgtnPMY+GdXkhtS5LA3BP2IcyN69Smf1H0NqCcr
	 pog1uuRzaldCdLCmb6qC9D3wvUFSjFX8fCcUGxl7rjZfDfPP3nqlPQXM1RbT+14bd8AVS
	 xavu10SOSAR/lSdOKMMbs87GCO7S69GuWl8JFjXRbc+9LYqs8fwDnIrpcJee6GcBcyfoy
	 BV2P8US0LmbJrcI+CNgDUnel0LfUkGYJYB0SoDy4MKw3vH97Wu65bokJMizSP37Owyt30
	 Y5Zh3pzkKCpZqF23ImcKdI+b6WjFCFeLtO6iqo8Jx+3lcY3HbJ5d82MwNs8hcErc6cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
	b=o+9YMtW0Oi/VWsAskmUDVmWG2JUwb1Csl015pwiG/Xy/VVt1LbESfsvORrMxBHWJZpqb
	 VNQljRRlc8587bsPDsTomCX4mxl5lVnOrCDb+RSS4trCmkaP3B3HaCAhP/BhFTbPxbx6R
	 asWs02zkdPTZHR7Dhu5eVXDoz8pC0iBd0HkLL31k33QbuJwFMAHe1e2ntJCYKIhvCniNz
	 4llUXN6KlOH9jiMrjXRfE8PvHgauaCl/x03q9JFtfBT5D4H03b3zUAZT4kyD5O2035qiM
	 PrTpHhM+vlWe4+/2A5B7rp2lTR6nKlYu6uJ29xkxKppU6cf34ZT8iY6HzaoaNivyyXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQleAxhJ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C37606A6B1
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C37606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQleAxhJ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so19434380a12.1
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 02:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208248; x=1796813048; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
        b=VQleAxhJxz9GnO5YirZQnkHIbAm8PrpEOVqvt2yU7iXxkElEbcAsHaXLMxPkOppj49
         FMepWLiXPAqO69Z7Qgy6Aer+p+wpNWe9SQ6r0IJQD6KywXXhYeNZndKp6CBNBj0P8iG8
         uSb5+JIgjpAFEpfkgYDcnglWGL3qjPtIv9AKyJn2G5u09ZxlBCHgy1+S2+oVXyUl0GWq
         ndZ7g5OiPl1v2kKBt2bHb/LfFLgwMJ0goRWaGsxKrkoza97Ac5IqOhNpCrWom/wcFsrh
         f64wwM03b/GcnsSOmhWD0/uG6iU73rPtJ+Gj10kc6P95NYMzZJqfnp6VnYKRh0pEYkqp
         Inzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208248; x=1796813048;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
        b=sqSwaMOPRiRF442ruI/th3tjzZWMx0zwbCy6G7ADTuID8HT8kTnOABpz1cJrUVCVgB
         sdVoY6l97muwGsT1tbtyRJKvTRkVjKQVWMSPI+KOkfh4MEB1WXfd/67feLvehlHp2L7j
         LrR0RE03/MZCCW0WZiuG/V0Epg0JFk2gHSyy54iUIR2SH6eyphrhgmfSsYLwdck2uggT
         BXSbTlI6qpReGO4ZLVLcTbPdrPPKWugai5S2xCzsVNaVHE6VctUtj29mxpx06pdkuXIm
         8BZ8s5mpRaD72NtvjMMSf9ARUNshEkqKCW6IIZjOkzBnK/tY2+cbGgiw235XTy6BMm9o
         3RbA==
X-Forwarded-Encrypted: i=1; AL+hErH3shTm7TOYG60pQRevyIhr4ZaTAuS1st1N8MEl2wPDS5oCFhY1MeCUOryPtC2dNxfzMpa6oZA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+fK/42Fv1Dlu/f5JvfaJZCXXnCKNrrRYvU6VhCVvBGlEu+cegP
	Zj66ZGKCPA6ON6yHvPzLHwED9PskasTqB0zd4ug0HUjcjf/AGgMWkxgp
X-Gm-Gg: AZFdTZdMRJqmXid483q/u+OTk3NWpGZqCjLIsnFN9mIdNHWgNyW6XrN3euN88hunx0p
	9qIhzhtKzvff03EF43wIcsSkERpQ162jcxHn7ViIKGJmF7UMBRgwDwcGWboM6drgXn1dnEXMSEE
	P8Q8I1TTcmosa0UW/F2KDFyR8qYA1ZiXEapzKyGDSkoBvc29BoiYER/O9VPjb8lxC+lAfyUApRJ
	iCSHGNWqAvShVJSi5b9uLz4hFFkcfK520XWWnWdSW6sFcjnpF9sPN434GngqhaThtR708VY4eIZ
	kZ9n3R0YUF8h+sOtTBWHWS9kYpZrSI5TmS2EpzaV+b2vIdER3XJhRAUMYtZPXquIaddhiEFngB0
	5WFYCV4bG/g/nDOGlz6norwdtO73N0yxu/aa7J3oaaaPAfqKlSIdQiCxiBdqu4HWSkQkN4l2pQK
	ZU2P2mZ3qkmhm5cA+b5xu3Z3i8OPAyG9WrCPC57sdnv11fBya8QO7qpkNH1sFInTc2tKeMpiH9e
	9fzBMIVFEBlTOMZMli2kWW2Ke4rXquYrR2Mnz69KE5CKpdV4jFPVPDZT1fnWgTweg5fbSFj0YKy
	HrE3Rh8VuWnU9b0p6fIRsYRAiTgPgzPaMLwHiZu4zf5m/Qcz
X-Received: by 2002:aa7:d58b:0:b0:6aa:e44a:ae9e with SMTP id 4fb4d7f45d1cf-6ba1f76f20bmr22403535a12.1.1796208247382;
        Wed, 02 Dec 2026 02:44:07 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15664857a12.32.2026.12.02.02.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:44:07 -0800 (PST)
Date: Wed, 2 Dec 2026 11:44:01 +0100
From: Bartosz Chronowski <immersa.bartosz.chronowski@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, kees@kernel.org, yun.zhou@windriver.com, 
	syzkaller-bugs@googlegroups.com, syzbot@lists.linux.dev
Subject: [PATCH v2] jfs: reject inconsistent aggregate metadata
Message-ID: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Mounting a crafted JFS image can trigger a kernel BUG in txLock(),
causing a denial of service. Two images for this report contain
different inconsistent aggregate metadata that passes existing checks.

In one image, the first dmap page records dp->start as 1792 although
its logical dmap boundary is 0. dbAllocNear() and dbAllocDmapLev()
use dp->start to form block numbers from free dmap leaves. dbAllocBits()
then sets a bit indexed by that block number. With the shifted start,
the bit can differ from the free leaf used to select the block, and an
already allocated block can be returned.

In the other image, aggregate inode-table entries for BMAP_I and
FILESYSTEM_I record filesets 2 and 16 instead of AGGREGATE_I.
diReadSpecial() accepts those values. diWrite() later passes the
fileset-map inode to txLock(), whose waitLock path invokes BUG() on a
lock collision when that inode's fileset is not AGGREGATE_I.

Check dp->start against the selected dmap boundary before allocation
and return -EIO on a mismatch. Also reject an aggregate special inode
whose fileset is not AGGREGATE_I before mount can use it. The dmap
checks were adapted from syzbot AI patch v7.

Reported-by: syzbot+a843f6ae2130a987d63b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a843f6ae2130a987d63b
Link: https://syzkaller.appspot.com/ai_job?id=922ceb61-4be2-4af9-b2fe-9977a2549134
Signed-off-by: Bartosz Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes in v2:
- Rebased onto mainline 9437ee8b6cf6.
- Reject invalid fileset values in aggregate special inodes at mount;
  the existing dmap start guard alone missed a second txLock path.
- Clarify the two distinct malformed metadata paths.

Testing:
- On unpatched mainline, two syzbot C reproducers triggered the
  txLock BUG in 4/4 and 1/4 VMs, respectively.
- With this patch, neither triggered the target BUG in 4/4 VMs;
  each syz-crush run had an effective 270-second C-repro cap.
- Direct guest runs showed the aggregate inode image rejected at
  mount with -EIO and the other image rejected by the dmap check.

v1: https://lore.kernel.org/all/b63dd8ae-464b-40d7-bbb8-031cfdc90909@mail.kernel.org/
 fs/jfs/jfs_dmap.c | 25 ++++++++++++++++++++++++-
 fs/jfs/jfs_imap.c |  5 +++--
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21da7d..9bdbc55d8f90 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -98,6 +98,9 @@ static int blkstol2(s64 nb);
 static int cntlz(u32 value);
 static int cnttz(u32 word);
 
+static bool db_validate_dmap(struct super_block *sb, const struct dmap *dp,
+			     s64 expected_start);
+
 static int dbAllocDmapBU(struct bmap * bmp, struct dmap * dp, s64 blkno,
 			 int nblocks);
 static int dbInitDmap(struct dmap * dp, s64 blkno, int nblocks);
@@ -886,6 +889,12 @@ int dbAlloc(struct inode *ip, s64 hint, s64 nblocks, s64 * results)
 
 		dp = (struct dmap *) mp->data;
 
+		if (!db_validate_dmap(ip->i_sb, dp,
+				      blkno & ~(s64)(BPERDMAP - 1))) {
+			release_metapage(mp);
+			goto read_unlock;
+		}
+
 		/* first, try to satisfy the allocation request with the
 		 * blocks beginning at the hint.
 		 */
@@ -1902,7 +1911,9 @@ dbAllocCtl(struct bmap * bmp, s64 nblocks, int l2nb, s64 blkno, s64 * results)
 			return -EIO;
 		dp = (struct dmap *) mp->data;
 
-		if (dp->tree.budmin < 0) {
+		if (dp->tree.budmin < 0 ||
+		    !db_validate_dmap(bmp->db_ipbmap->i_sb, dp,
+				      blkno & ~(s64)(BPERDMAP - 1))) {
 			release_metapage(mp);
 			return -EIO;
 		}
@@ -2134,6 +2145,18 @@ static int dbAllocDmap(struct bmap * bmp, struct dmap * dp, s64 blkno,
 	return (rc);
 }
 
+static bool db_validate_dmap(struct super_block *sb, const struct dmap *dp,
+			     s64 expected_start)
+{
+	if (le64_to_cpu(dp->start) != expected_start) {
+		jfs_error(sb, "corrupt dmap page: start %lld expected %lld\n",
+			  (long long)le64_to_cpu(dp->start),
+			  (long long)expected_start);
+		return false;
+	}
+
+	return true;
+}
 
 /*
  * NAME:	dbFreeDmap()
diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..033f3352a114 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -456,8 +456,9 @@ struct inode *diReadSpecial(struct super_block *sb, ino_t inum, int secondary)
 	dp += inum % 8;		/* 8 inodes per 4K page */
 
 	/* copy on-disk inode to in-memory inode */
-	if ((copy_from_dinode(dp, ip) != 0) || (ip->i_nlink == 0)) {
-		/* handle bad return by returning NULL for ip */
+	if ((copy_from_dinode(dp, ip) != 0) ||
+	    JFS_IP(ip)->fileset != AGGREGATE_I || (ip->i_nlink == 0)) {
+		/* reject an invalid special inode */
 		set_nlink(ip, 1);	/* Don't want iput() deleting it */
 		iput(ip);
 		/* release the page */

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.43.0

