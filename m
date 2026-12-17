Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502114;
	b=23X/EjJ0YRW28TRymShI6x+LbWm/xtPptoL8psVkgovdog9OF/J+jon7vQO1wUlkbDD4
	 2fXg2bOXZHgYNH//u9Jq3dhtiQ7eaoQs7kLsN0wr6PFSGTTjrN1lcJp9Dgva4Eq54Tg7P
	 bSlNNckqRA3Ua+Inlzkx7ownH5sjRCJbi6cfldqZnJvrNqQCecr4DQL1udNf+0F0Eosry
	 i/JH4AWO/quGqk6/k5pMpMQB08Bj/kgx3oRwD2zuLw5DEzDLgeJshMXKLUYxhURpgUKvF
	 fJcbTjy7Skl4f3Ta5/g6kVe/z6GzV+JUWksQyZ0iQMCrgDpJBbPeBLZxV+p6uZb3ecw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
	b=VUSXkFrSiBKNXZ9J85vKx0PDBg2kjIxqWYKodNtk5IAKRYDuiA4Pkmap/Wf+SWBPuf1d
	 7r+XmS6PHvlk6UDbyzLtkXBtswYXCN3HcpJc1oCk6wxmLaupFEjTvSpw3LmgEAoPmuWr5
	 qCuIwMXYzub0D2CbrjpZ7UJv3OmfjUKYYgnYwQ1az5BIuJB01v8nZ4ypjXrAbeL/72jCx
	 wFBsE+qORNr+TOYEQYOJVa3AGJqpo5Mk/x3iOLgg+g044uEvgYIjFLJ0l31gOISlnn1y+
	 oXhVAeaQEfSKVtexoUF63Gd07DIdQuocdVsSp2smEGtB5kMiFW3zGyI3zNJ4rFVUsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMkd4ZTC;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE64606A32D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 10:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMkd4ZTC
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ee895fc8so92238066b.0
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 02:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502112; x=1798106912; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=hMkd4ZTCAhQ7aVVuM4Cu++CWQ2SJtIbkUyyTCTxh6QrtAjfKR+gMahIq+/WbBZwNRh
         8BuIUOtAVPEP5t/V/Npi2lPAp360lQnpmMVtCQtX8alpHpJtcd+T/acLEH1enz4Kfr6N
         z+qLvoSC2x8HCJ4ejyfQAqfowMJIZwE5cSYvjj9HgkKjm2HEKZ6CWnFcc7M5RVD97lmk
         z6WE7zRZKoC6Y5O4Wv0q6PfD/5HkJNbv6Ph6bN3YzD7dQdy9p4xxITCIbeStfFMQ/s17
         gToqPgVTYuFXGaHCS5SPZoht7vjlB3QZHUUYCT21iWT3CR+R4pg9w0718fcAb6UMuxdv
         5JIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502112; x=1798106912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=VfQvhbmlDnxUJBP56CrxCvubjFFKFC3iF0R2dIC0+BZcS1/XSRflJhALHgXFforUVn
         ieDg0EUGgbOeraaw73ov5AQ+wwQKzwXsSrWP6Pu/syeKWiD2Ato1SIQlHyQCj+hzcIFv
         POMta8Fv/THMCmWTqaFIHH3407/3XD7VbO973oduF3mFuHNIR5s5Yu7rsRqvoaLw9/pP
         Vof/On8pUYd0I2TY3fCPtMWWdvAxx/x//tCgLcAjTKBlPASMo7K5ecLluWsp2GyzSnpD
         ijdUYlRQnvWFuKKj8mF9jmjfa7Z/ZYjuFZPufOjjLcREkgEN5qH9bFl80VHnYxWEk52b
         nRmw==
X-Forwarded-Encrypted: i=1; AL+hErGSoxWvAy7tzi+DRUkHc6PT9VLJ5j2pgeErCNvfTIEG8NROL+hKRnljAnoUp2tNlbdXfnT69xs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYkHyfQ/BVdCmtDfcvV+v2UUSmfMJjMdfJmGFhJ23+epzMR0bN
	Pxwf6t+pPYyUw55jWH3Ia809lt8F1mG+iFZY8a8vflQEL4ZX9ZdDFnmRim9MzSrKgUgKUA==
X-Gm-Gg: AZFdTZe/xmqSOzmRhrSzny9F7WtaqWNe10Vy0Ghnq7WjxNv84+IqaI6UFz4DPF1NkyE
	ef17b4JB2RZe3Foym0+8FTbndrCCAOFX4YhURIRjNm14sHoAse3LjPySBPzVynyPzfyuEir7FOM
	RLmVQRQkdqTrMrsexTAm4W/AfJWJRUvVBy1PQED+cSfOiGjUWdJMhPmbOaxjK2fs9hMKSJHhFBd
	7OQkw3pMhHKV8tudSEzGnvXLdRvjciY0En0nLmsJ1SnmBBS/7kk4WVuK7931bmRpV3gzIzh+oU+
	KXCy4i0+5Ms8Asef2JaqdgB5f+GSI8F2ZieI4kC4EHqkNPdVquS8cnEYSGmZ6K+B3aHaF9gD5ZK
	23Td1n2xh8m2ItSHir5/MraLldeBKE2p1UZXpzvHiqbr4cZpuzOYtd+AvG2gMT284zBi5hLi7RB
	vV7XUWiIU17loy4UL1YThqrOR02kzeGRj/a+QXjLhPo980v8zAheI8b6e6onIBTgGXeTSwCy8US
	ZPkEWUVzhffWYw5co6rfXDcVMEZw3NRg/fTNBhcG0Q6h/vAhUkzwTYEOGoQFfKpY16ZxZZe1CpI
	gFlkUg9p/guwRwUzxoDCCMVzSfGhhUp8Y4mFtlWi19WCkHUtU+GlFJhlAu2+I7lBDUw0bz9vS6p
	f2sDeL+2S+n6D35YpT8Hwvjl7Dpk6hH9FU3QfYYko3JRSkjVSLrwATMUcJ9KFFlw/OlCsvH/Jto
	Cu5nzWQ8baV1oKvAdgt0hPk2yKOLUqN5V2tbyhf2O1DyF40rtYOqsbBkkcb3xq8bh91GhySwv5X
	xwgYkvcvFFzaCvfk0SzM5ga
X-Received: by 2002:a17:907:d16:b0:c56:8a24:7b8e with SMTP id a640c23a62f3a-c56a379e580mr90604466b.49.1797502111899;
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada2esm159715766b.1.2026.12.17.02.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	syzbot <syzbot@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Thu, 17 Dec 2026 11:08:28 +0100
Message-ID: <20261217100828.64336-1-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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

Hi,

I reviewed and tested this version. Adding Neill, who maintains the
gadget code now, and Christian and linux-fsdevel for the VFS side.

The fix looks right to me, and the syzbot reproducer no longer gives
the lockdep report with it. Opening a resolved path with
file_open_root(&path, "", ...) is what open_by_handle_at() and nsfs
already do, and Runyu Xiao's nvmet series [1] uses the same kern_path()
and file_open_root() sequence against the same configfs recursion.
Xue Lei's earlier attempt [2] stalled after Alan Stern asked for VFS
input.

Two things to know before applying it.

It conflicts with 897b6ce67386 ("usb: gadget: f_mass_storage: refuse
files on pseudo filesystems") in vfs.all and linux-next. The merge has
to keep an error value in rc for the file_check_backing() failure, for
example:

	rc = file_check_backing(filp, FMODE_READ, S_IFBLK);
	if (rc) {
		LINFO(curlun, "invalid backing file: %s\n", filename);
		goto out;
	}

Taking the vfs side of the hunk alone leaves rc at 0 from kern_path(),
so a refused file would be reported as success.

Sashiko's review [4] says that a configfs or sysfs attribute given as
the backing file is still opened synchronously, so the configfs
frag_sem or the kernfs active reference is taken a second time. That
is right, but the base kernel does the same, because filp_open() opens
the name before any type check runs. This patch neither adds nor
removes it. With 897b6ce67386 such files are refused only after the
open. vfs.all marks configfs and kernfs with SB_I_PSEUDO, and ecryptfs
and overlayfs already test that flag on a resolved path. The same test
right after kern_path() would refuse these names before the open,
either in the merge or as a follow-up. Its remark about the empty name
is answered above: open_by_handle_at() and nsfs rely on the same
behavior.

A store of a name that is not in the dcache no longer waits for a
frozen backing filesystem. The wait came from the write access that
path_openat() takes for lookup_open() and drops before ->open(). An
open by an empty name never reaches lookup_open(). Neither does an
open of a cached name, which is why a cached name never waited.

On ext4 with quota this exposes an existing ext4 problem in one more
case. A writable open of a file whose user or group dquot is not
active starts a journal handle in ext4_acquire_dquot() even on a
frozen filesystem and hits the WARN_ON in ext4_journal_check_start().
In a QEMU test with such a file on a frozen ext4, the base kernel
blocked the store of an uncached name until the thaw. With the patch
the store returns at once and ext4 warns, once for each quota type.
With panic_on_warn=1 the first warning panics. A writable open(2) of
a cached name gives the same warnings on the base kernel.

Ye Bin's ext4 series [3] makes quota acquisition wait for the thaw. A
deadlock reported against v3 is still open, and there is no newer
version yet.

[1] https://lore.kernel.org/all/20260927082011.638723-1-runyu.xiao@seu.edu.cn/
[2] https://lore.kernel.org/all/20260729103245.3744500-1-Xue.Lei@windriver.com/
[3] https://lore.kernel.org/all/20261126123611.2517017-1-yebin@huaweicloud.com/
[4] https://lore.kernel.org/all/sashiko-outbox-274879@kernel.org/

Thanks,
Krystian
