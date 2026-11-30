Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082594;
	b=wd8e+NWXjCOXNjCp6mGKyv1TDnvxMyYEQozwt+wFLzZS7ViYrnAOeIzvSQ63RU8Zkniu
	 rtn3YmBhX0h79jtSnIPnEWPSknfLJORhzEBFR+M94A8T7OT9gmjlDX6t9Iq4zOXwwhUTP
	 2B1pRT3QU8EMg9JQkAoXmJ/KEZGL3M9olJdP5Cf4KeXo8o7o8OEMPiA7CuDINFCu/Pf7r
	 2hxu9hywb+E+YcX5EbK+I6xYNSAZRohHrxpgX9Nhn7mKKruPo+HpnL9g9o0X/O0UqM2/L
	 nj0c43DW/AibltaFdX37FP/0cR66CWaKC9+UTlHG6y7H4/XARbewGWRpX88eozr9lYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082594;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UTABHLnFVszrUnl2OqWY1jJB6ejJqOfIX0lKyhDJigM=;
	b=IeYu1QOVKLFuee5KoGt9IRc2FZ3z/TwktTsZW8eLpVlDy6lrb3Jc6ovI8zurNAr2lpDU
	 EXF3+3A8KbZYynbSCJ96S4PF8NKzfXijLMFcoEgfKPeFcE59GSajAYYSBXut+fdIvBum1
	 XPakfx3R6875cs2lyDax0yPwJL9wZQjF6/AvoBbIzpxm21audS5aOMhrSfNoUQKWdWgKw
	 BF98Nu0b1w7U2sO+Njg/2Xyd1SwnBu5cvL04i0JGMwB50z+eEM2PHrM+lsEbWz/AkG46+
	 SJSibfMh8c7l30wN9kEFMKsXfY587nICLeWfJsVjJDd9GLbMNTEytoFNaUUHYZEqxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823B6606A320
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 23:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dab94dc3e7so22064729b6e.0
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 15:49:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082592; x=1796687392;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTABHLnFVszrUnl2OqWY1jJB6ejJqOfIX0lKyhDJigM=;
        b=FN59hh7tvUw3PZ27Ii3mHflJ2VXj4YPZRmznFPTLtHl+DwpymY5g5v0Hdaa8XIILNI
         N9cB4UWu0envi/1MOo4eLQbbr4HWq8e1WSU0rXhnE2Q4Ru7uPwxxSd2NDLIH8XANx1t6
         nT5N65tjh2IP24tzQMl3XWqloeFX5v5CESk8qXl3jiN8hVCuEmIffWYKgSunYvzg8jQh
         CCRNhkE6A3wQ89HOh22q3O/v4kYW2fNP87mWEI4atUTKwB4LlteddtsHGJJ+tnZlGEf2
         8WWJTcdSiTR9d23qc06o5TNKZ79ghdkywoOcemSNm04n4cvCtWGe82cc9a7XU6xedqqQ
         Hj7g==
X-Gm-Message-State: APuU4Z/zRPID+SGChQ4td8bNYwnqH3aPvNRKCE5TBPe1Z42ojR09suNU
	hDttLlYRt5ilo4FIZ0akSjqXA4c5LSmEOo7OMxZlIV/F/IIXWbqMj9XbreAqPZHzmVQ0a8cDSkE
	NR8iqJBMKhwosceyPounODtclOyvn8tVlRtPo0EbzbHoxiU5HM67kQ4QMxK0=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3189:b0:573:8745:a99c with SMTP id
 5614622812f47-57a0d0ee78amr37318008b6e.62.1796082592578; Mon, 30 Nov 2026
 15:49:52 -0800 (PST)
Date: Mon, 30 Nov 2026 15:49:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0e0ba0.8e3793c5.1bab8b.1354.GAE@google.com>
Subject: [moderation/CI] Re: ext4: protect quota acquisition against
 filesystem freezing
From: syzbot ci <syzbot+ci55fdd7e2623f1d4b@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] ext4: protect quota acquisition against filesystem freezing
https://lore.kernel.org/all/20261125111055.3672233-1-yebin@huaweicloud.com
* [PATCH v2 1/2] quota: Forbid Q_XGETQUOTA and Q_XGETNEXTQUOTA for frozen filesystem
* [PATCH v2 2/2] ext4: protect ext4_acquire_dquot against freezing

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/1d41e92f-1db8-4195-8531-28777aba75a2

***

kernel build error

tree:      torvalds
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
base:      fe6ff8d5d675c01793b9f051d16055dd4aa75244
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/111bd37b-dc10-43db-97a6-fac0bcce7135/config

fs/ext4/super.c:7165:6: error: use of undeclared identifier 'freeze_protected'; did you mean 'freeze_processes'?

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[adilger.kernel@dilger.ca jack@suse.cz linux-ext4@vger.kernel.org tytso@mit.edu yebin@huaweicloud.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

